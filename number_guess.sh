#!/bin/bash
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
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
echo "Guess the secret number between 1 and 1000:"
while true
do
  read -r GUESS || exit 0
  NUMBER_OF_GUESSES=$((NUMBER_OF_GUESSES + 1))

  if [[ ! "$GUESS" =~ ^-?[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  elif [[ "$GUESS" -gt "$SECRET_NUMBER" ]]
  then
    echo "It's lower than that, guess again:"
  elif [[ "$GUESS" -lt "$SECRET_NUMBER" ]]
  then
    echo "It's higher than that, guess again:"
    else
      break
    fi
  done

  echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
  psql -U freecodecamp -d number_guess -q -c "INSERT INTO games(user_id, guesses) VALUES ($USER_ID, $NUMBER_OF_GUESSES);"