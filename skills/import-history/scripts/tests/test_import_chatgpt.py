import contextlib
import importlib.util
import io
import tempfile
import unittest
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("import_chatgpt", HERE.parent / "import_chatgpt.py")
ic = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ic)
FIXTURE = HERE / "fixtures" / "conversations.json"


def run(args):
    out, err = io.StringIO(), io.StringIO()
    with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
        code = ic.main([str(a) for a in args])
    return code, out.getvalue(), err.getvalue()


class ImportTests(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.tmp = Path(self._tmp.name)
        self.out = self.tmp / "brain"
        self.folder = self.out / "imported" / "chatgpt"

    def tearDown(self):
        self._tmp.cleanup()

    def files(self):
        return sorted(p.name for p in self.folder.glob("*.md") if p.name != "_index.md")

    def read(self, name):
        return (self.folder / name).read_text(encoding="utf-8")

    def test_active_branch(self):
        run([FIXTURE, "--out", self.out])
        text = self.read("2025-03-12_rewrite-my-resume-summary.md")
        self.assertIn("Make it shorter and keep a plain tone", text)
        self.assertNotIn("WRONG BRANCH", text)
        self.assertNotIn("browser tool output", text)
        self.assertIn("- Messages: 4", text)
        self.assertIn("Data analyst, 6 years.", text)  # code content_type text

    def test_default_filter(self):
        code, stdout, _ = run([FIXTURE, "--out", self.out])
        self.assertEqual(code, 0)
        self.assertEqual(len(self.files()), 5)
        self.assertFalse(any("printer" in f for f in self.files()))
        idx = (self.folder / "_index.md").read_text(encoding="utf-8")
        self.assertIn("5 conversations kept, 1 skipped as unrelated", idx)
        self.assertIn("Raw ZIP left untouched", stdout)

    def test_keep_all(self):
        run([FIXTURE, "--out", self.out, "--keep-all"])
        self.assertEqual(len(self.files()), 6)
        self.assertIn("all (filter off)", self.read("2025-01-05_printer-driver-keeps-crashing.md"))

    def test_extra_keywords(self):
        kw = self.tmp / "kw.txt"
        kw.write_text("# comment\n\nsprocket\n", encoding="utf-8")
        run([FIXTURE, "--out", self.out, "--keywords", kw])
        self.assertEqual(len(self.files()), 6)

    def test_accent_insensitive(self):
        run([FIXTURE, "--out", self.out])
        text = self.read("2025-06-02_preparer-mon-entretien-chez-acme.md")
        matched = [l for l in text.splitlines() if l.startswith("- Matched:")][0]
        self.assertIn("carrière", matched)
        self.assertTrue(ic.matches("ma carriere", "carrière"))
        self.assertFalse(ic.matches("scareer", "career"))
        self.assertTrue(ic.matches("A big Job offer here", "job offer"))

    def test_file_naming(self):
        run([FIXTURE, "--out", self.out])
        names = self.files()
        self.assertTrue(any(n.startswith("2024-11-30_untitled") for n in names))
        self.assertIn("2025-03-12_rewrite-my-resume-summary.md", names)
        self.assertIn("2025-03-13_rewrite-my-resume-summary.md", names)
        used = set()
        first = ic.unique_name("2025-03-12", "Rewrite my resume summary", used)
        second = ic.unique_name("2025-03-12", "Rewrite my resume summary", used)
        third = ic.unique_name("2025-03-12", "Rewrite my resume summary", used)
        self.assertEqual(first, "2025-03-12_rewrite-my-resume-summary.md")
        self.assertEqual(second, "2025-03-12_rewrite-my-resume-summary-2.md")
        self.assertEqual(third, "2025-03-12_rewrite-my-resume-summary-3.md")

    def test_zip_input(self):
        z = self.tmp / "export.zip"
        with zipfile.ZipFile(z, "w") as zf:
            zf.write(FIXTURE, "export/conversations.json")
        code, _, _ = run([z, "--out", self.out])
        self.assertEqual(code, 0)
        self.assertEqual(len(self.files()), 5)

    def test_no_overwrite_without_force(self):
        run([FIXTURE, "--out", self.out])
        target = self.folder / "2025-03-12_rewrite-my-resume-summary.md"
        target.write_text("EDITED", encoding="utf-8")
        _, stdout, _ = run([FIXTURE, "--out", self.out])
        self.assertIn("5 already present", stdout)
        self.assertEqual(target.read_text(encoding="utf-8"), "EDITED")
        _, stdout, _ = run([FIXTURE, "--out", self.out, "--force"])
        self.assertIn("0 already present", stdout)
        self.assertIn("# Rewrite my resume summary", target.read_text(encoding="utf-8"))

    def test_header_format(self):
        run([FIXTURE, "--out", self.out])
        lines = self.read("2025-03-12_rewrite-my-resume-summary.md").splitlines()
        self.assertEqual(lines[0], "# Rewrite my resume summary")
        self.assertEqual(lines[1], "")
        self.assertEqual(lines[2], '- Source: ChatGPT export, conversation "Rewrite my resume summary"')
        self.assertRegex(lines[3], r"^- Date: 2025-03-12 · last message 2025-03-12$")
        self.assertEqual(lines[4], "- Messages: 4")
        self.assertTrue(lines[5].startswith("- Matched: "))
        self.assertEqual(lines[6], "- Status: raw import. Nothing in this file is a verified fact.")
        self.assertEqual(lines[7], "")
        self.assertEqual(lines[8], "---")
        self.assertEqual(lines[9], "")
        self.assertRegex(lines[10], r"^\*\*You · 2025-03-12 \d\d:\d\d\*\*$")

    def test_image_part_skipped(self):
        run([FIXTURE, "--out", self.out])
        text = self.read("2025-09-20_proposta-de-emprego-aceitar.md")
        self.assertIn("- Messages: 3", text)
        self.assertNotIn("asset_pointer", text)

    def test_errors(self):
        code, _, err = run([self.tmp / "missing.json", "--out", self.out])
        self.assertEqual(code, 1)
        self.assertIn("error", err)
        z = self.tmp / "empty.zip"
        with zipfile.ZipFile(z, "w") as zf:
            zf.writestr("other.txt", "x")
        code, _, err = run([z, "--out", self.out])
        self.assertEqual(code, 1)
        self.assertIn("conversations.json", err)
        bad = self.tmp / "bad.json"
        bad.write_text("{not json", encoding="utf-8")
        self.assertEqual(run([bad, "--out", self.out])[0], 1)


if __name__ == "__main__":
    unittest.main()
