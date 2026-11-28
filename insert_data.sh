#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
export PSQLRC=/dev/null

# AI-assisted implementation; preserve the supplied connection selection above.
set -e
$PSQL 'TRUNCATE TABLE games, teams RESTART IDENTITY;' > /dev/null
declare -A TEAM_IDS
while IFS=, read -r YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  [[ $YEAR == year ]] && continue
  for TEAM in "$WINNER" "$OPPONENT"
  do
    if [[ -z ${TEAM_IDS[$TEAM]+present} ]]
    then
      SQL_TEAM=$(printf '%s' "$TEAM" | sed "s/'/''/g")
      TEAM_IDS["$TEAM"]=$($PSQL "WITH inserted AS (INSERT INTO teams(name) VALUES('$SQL_TEAM') RETURNING team_id) SELECT team_id FROM inserted;")
    fi
  done
  SQL_ROUND=$(printf '%s' "$ROUND" | sed "s/'/''/g")
  $PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR,'$SQL_ROUND',${TEAM_IDS[$WINNER]},${TEAM_IDS[$OPPONENT]},$WINNER_GOALS,$OPPONENT_GOALS);" > /dev/null
done < games.csv
