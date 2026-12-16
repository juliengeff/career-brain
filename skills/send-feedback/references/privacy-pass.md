# The privacy pass: category words

The pass is described step by step in the skill. This file holds the words that replace what it
finds. Use the English column when the line is in English, and the French column when the user's
own words are in French. A line in another language takes the English word.

| What was found | English | French |
|---|---|---|
| A company, an employer, a client, an agency, a start-up | a company | une entreprise |
| A recruiter, an interviewer or any hiring contact | a recruiter | un recruteur ou une recruteuse |
| A boss or a manager | a manager | un responsable |
| Any other person: a colleague, a report, a mentor, a friend, and the user's own name | a person | une personne |
| A job title, a function, a level | a role | un poste |
| A city, a region, a district, a country | a city | une ville |
| A school, a university, a course, a programme | a school | une école |
| A product, a tool, a project or a team name from the user's work | a product | un produit |
| A currency amount of any kind: pay, a budget, revenue, a price, in any currency | an amount | un montant |
| Any other figure from the user's career: a team size, a percentage, a count, a number of years | a figure | un chiffre |
| An exact date: a day, a month with a year, a year tied to an event | a date | une date |
| An email, a phone number, an address, a link, a handle | a contact detail | une coordonnée |

## What stays

The name Career Brain, the names of its skills (the skills used line), the assistant and its app
(the platform line), the plugin version and the number of minutes in the session. These are
facts about the plugin and the session. Everything else of the kinds above is replaced.

## How to match

- Take every form of a name: the full name, the first name alone, a short form, an abbreviation,
  a possessive, a plural, a spelling with or without accents, and the name in the other language.
- An email, a link or a handle is replaced whole, before any name inside it is looked at. A
  name inside a longer word counts.
- Replace each occurrence with the same word. Two different companies in one line both become
  "a company".
- Change only the words the sentence needs to read properly, such as an article or a
  preposition. When the replacement leaves a clause that tells the makers nothing, cut the
  clause.
- Replace a word only where it names the thing. A company called Target is replaced; the word
  in "your target" stays.
- When you are unsure whether a word is a name, replace it.

## An example, with made-up details

Before: "The letter for Northwind took three rounds; Dana wanted the 4 million figure from March
2025 in it."

After the replacements: "The letter for a company took three rounds; a person wanted an amount
from a date in it." The clause after the semicolon now tells the makers nothing, so it is cut:
"The letter for a company took three rounds."

In French: « La lettre pour Northwind a pris trois tours ; Dana voulait le chiffre de 4 millions
de mars 2025. » becomes « La lettre pour une entreprise a pris trois tours. »
