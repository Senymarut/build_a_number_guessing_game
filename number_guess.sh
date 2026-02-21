#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
RANDOM_NUMBER=$((RANDOM%1000+1))

echo "Enter your username:"
read USER_NAME

USER_ID=$($PSQL "SELECT user_id FROM users WHERE name='$USER_NAME'")
if [[ -z $USER_ID ]]
then
  echo "Welcome, $USER_NAME! It looks like this is your first time here."
  USER_ADD=$($PSQL "INSERT INTO users(name) VALUES('$USER_NAME')")
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE name='$USER_NAME'")
else
  USER_INFO=$($PSQL "SELECT COUNT(*), MIN(num_guesses) FROM users JOIN games USING(user_id) WHERE name='$USER_NAME' GROUP BY user_id")
  IFS="|" read NUMBER_OF_GAMES BEST_GAME <<< $USER_INFO
  echo "Welcome back, $USER_NAME! You have played $NUMBER_OF_GAMES games, and your best game took $BEST_GAME guesses."
fi
GUESS_ATTEMPT=0
DONE_INDICATOR=0
echo "Guess the secret number between 1 and 1000:"
while [[ $DONE_INDICATOR -eq 0 ]]
do
  read NUM_GUESSED
  if [[ ! $NUM_GUESSED =~ ^[0-9]+$ ]]
    then 
      echo "That is not an integer, guess again:"
    else
      GUESS_ATTEMPT=$((GUESS_ATTEMPT+1))
      if [[ $NUM_GUESSED -gt $RANDOM_NUMBER ]]
      then 
        echo "It's lower than that, guess again:"
      elif [[ $NUM_GUESSED -lt $RANDOM_NUMBER ]]
      then
        echo "It's higher than that, guess again:"
      else 
        echo "You guessed it in $GUESS_ATTEMPT tries. The secret number was $RANDOM_NUMBER. Nice job!"
        INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(user_id, num_guesses) VALUES($USER_ID, $GUESS_ATTEMPT)")
        DONE_INDICATOR=1
      fi
  fi
done

