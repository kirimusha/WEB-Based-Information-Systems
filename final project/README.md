# Lexicon

An English–Russian dictionary I built while reading scientific papers. I can look up a term in either language, filter by topic or paper, and compare passages where different authors use the same term.

Built with PHP, MySQL and jQuery AJAX. [Read the project report](report.pdf).

![Dictionary and selected term](screenshots/dictionary.png)

![Filtering terms by category and source](screenshots/filters.png)

## Architecture

![Browser, PHP API and MySQL database](screenshots/lexicon.png)

## Database schema

![Relationships between terms, categories, papers and occurrences](screenshots/lexicon-er.png)

## Run locally

Import [lexicon.sql](database/lexicon.sql) into an empty MySQL database named `lexicon`. Check the connection settings in [db.php](backend/db.php) and set `LEXICON_DB_PASSWORD` in the PHP server environment. Serve this folder with PHP 8.3 and MySQLi, then open `frontend/`.
