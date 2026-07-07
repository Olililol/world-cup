#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
ADD_TEAM() {
  TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$1'")
  if [[ -z $TEAM_ID ]]
  then
    $PSQL "INSERT INTO teams(name) VALUES('$1')"
  fi
}

ADD_GAME() {
  WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$1'")
  OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$2'")
  $PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($3,'$4',$WINNER_ID,$OPPONENT_ID,$5,$6)"
}

tail -n +2 games.csv | while IFS=',' read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  ADD_TEAM "$WINNER"
  ADD_TEAM "$OPPONENT"
  ADD_GAME "$WINNER" "$OPPONENT" "$YEAR" "$ROUND" "$WINNER_GOALS" "$OPPONENT_GOALS"
done