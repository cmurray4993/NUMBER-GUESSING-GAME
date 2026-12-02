#!/bin/bash
SECRET_NUMBER=$(shuf -i 1-1000 -n 1)
NUMBER_OF_GUESSES=0
echo "Enter your username:"
read -r USERNAME
USER_ID=$(psql -U freecodecamp -d number_guess -tA -v username="$USERNAME" <<'SQL'
SELECT user_id FROM users WHERE username = :'username';
SQL
)

if [[ -z "$USER_ID" ]]
then
  USER_ID=$(psql -U freecodecamp -d number_guess -tAq -v username="$USERNAME" <<'SQL'
  INSERT INTO users(username)
  VALUES (:'username')
  returning user_id;
SQL
  )
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  STATS=$(psql -U freecodecamp -d number_guess -tA -c "SELECT COUNT(*), MIN(guesses) FROM games WHERE user_id = $USER_ID;")
  IFS='|' read -r GAMES_PLAYED BEST_GAME <<< "$STATS"
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took ${BEST_GAME:-0} guesses."
fi
