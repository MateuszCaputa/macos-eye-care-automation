#!/bin/bash

while true; do
  sleep 1200

  USER_SKIPPED=false

  # Interactive countdown loop
  for i in 20 15 10 5; do
    RESPONSE=$(osascript -e "display dialog \"Look away! ⏰ \n\nTime remaining: $i seconds\" with title \"20-20-20 Rule\" buttons {\"Dismiss\"} default button \"Dismiss\" giving up after 5 with icon stop")
    
    if [[ "$RESPONSE" == *"button returned:Dismiss"* ]]; then
      USER_SKIPPED=true
      break
    fi
  done

  # Only notify if the break was completed
  if [ "$USER_SKIPPED" = false ]; then
    osascript -e 'display dialog "✅ Break over! You can look back now." with title "Eye Care" buttons {"Ok"} default button "Ok" giving up after 10'
  fi
done