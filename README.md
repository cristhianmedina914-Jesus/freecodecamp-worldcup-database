# World Cup Database

AI-assisted learning project for the freeCodeCamp Relational Databases certification.

The PostgreSQL database models teams and matches from the supplied games.csv.
The Bash importer obtains team IDs from the database, caches them by name,
and imports the match records without hard-coded IDs. queries.sh computes the
requested totals, averages, winners, and team lists.

Validation: CodeRoad displayed Tutorial Complete and the final congratulations
panel. Import exited successfully. diff -u expected_output.txt actual_output.txt
reported no differences. The official certification submission is tracked in the
course and is separate from these implementation checks.

## Files and use

worldcup.sql is the required pg_dump export. It includes DROP DATABASE worldcup
and CREATE DATABASE worldcup; restore it only in an appropriate practice instance.
insert_data.sh empties the project tables before reimporting games.csv.
queries.sh reads the imported database. games.csv and expected_output.txt are
starter materials supplied by freeCodeCamp.

To use the shell files after downloading through GitHub's web interface, run:

    chmod +x insert_data.sh queries.sh
    ./insert_data.sh
    ./queries.sh

Use the configured freecodecamp database role in the official environment.
The original connection-selection code supplied by the course is preserved.
The scripts set PSQLRC=/dev/null below the protected starter section to avoid
mixing user formatting notices with machine-readable query results.
