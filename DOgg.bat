#!/bin/sh

print_banner() {
  cat <<'EOF'
   _______  __  __          __                __                __    __            __
 |        \|  \|  \        |  \              |  \              |  \  |  \          |  \
  \$$$$$$$$ \$$| $$   __  _| $$_     ______  | $$   __         | $$  | $$ _______  | $$____    ______   _______   _______    ______    ______
    | $$   |  \| $$  /  \|   $$ \   /      \ | $$  /  \ ______ | $$  | $$|       \ | $$    \  |      \ |       \ |       \  /      \  /      \
    | $$   | $$| $$_/  $$ \$$$$$$  |  $$$$$$\| $$_/  $$|      \| $$  | $$| $$$$$$$\| $$$$$$$\  \$$$$$$\| $$$$$$$\| $$$$$$$\|  $$$$$$\|  $$$$$$\
    | $$   | $$| $$   $$   | $$ __ | $$  | $$| $$   $$  \$$$$$$| $$  | $$| $$  | $$| $$  | $$ /      $$| $$  | $$| $$  | $$| $$    $$| $$   \$$
    | $$   | $$| $$$$$$\   | $$|  \| $$__/ $$| $$$$$$\         | $$__/ $$| $$  | $$| $$__/ $$|  $$$$$$$| $$  | $$| $$  | $$| $$$$$$$$| $$
    | $$   | $$| $$  \$$\   \$$  $$ \$$    $$| $$  \$$\         \$$    $$| $$  | $$| $$    $$ \$$    $$| $$  | $$| $$  | $$ \$$     \| $$
     \$$    \$$ \$$   \$$    \$$$$   \$$$$$$  \$$   \$$          \$$$$$$  \$$   \$$ \$$$$$$$   \$$$$$$$ \$$   \$$ \$$   \$$  \$$$$$$$ \$$
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Scripted by LytexWZ (@PBKZZ)                          -v1.1-                               If you encounter any issues feel free to DM!  //
// [01] Account Stoled          [02] Account Suspended          [03] Account Banned          [04] Account Terminated          [05] Exit     //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
EOF
}

pause_key() {
  printf '%s' "Press Enter to continue..."
  read -r _
}

while true; do
  clear
  print_banner
  printf '%s' " -  Please select an option : "
  read -r userInput

  case "$userInput" in
    01|1)
      echo "You chose Account Stolen, loading script."
      sleep 5
      clear
      print_banner
      echo "This function is currently disabled due to recent malicious activity AKA account stealing."
      pause_key
      exit 0
      ;;
    02|2|03|3|04|4)
      echo "Loading..."
      sleep 3
      clear
      print_banner
      printf '%s' " -  Please enter your account username without capital letters: "
      read -r username
      if [ "$username" = "pbkzz" ]; then
        echo "Access denied"
        sleep 3
        exit 1
      fi
      echo "Account found!"
      sleep 1
      echo "Connecting to TikTok servers..."
      sleep 5
      echo "Done"
      sleep 1
      echo "Accessing as administrator..."
      sleep 3
      echo "Done"
      sleep 1
      echo "Send a request to review your account and press Enter to continue..."
      pause_key
      echo "Searching for your request (mock delay)..."
      sleep 80
      if [ "$userInput" = "04" ] || [ "$userInput" = "4" ]; then
        echo "Your account was banned a long time ago!"
        echo "Error code 261"
      else
        echo "All done, wait 1-3 days for the unban (mock output only)."
      fi
      pause_key
      exit 0
      ;;
    05|5)
      echo "Thanks for using TikTok-Unbanner! Closing the program..."
      sleep 6
      exit 0
      ;;
    *)
      echo "Invalid choice. Wait 5 seconds and try again."
      sleep 5
      ;;
  esac
done
