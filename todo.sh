#!/bin/bash

FILE="tasks.txt"

while true; do
  echo "----- Simple To-Do List -----"
  echo "1) View tasks"
  echo "2) Add task"
  echo "3) Delete task"
  echo "4) Exit"
  read -p "Choose [1-4]: " opt

  case $opt in
    1)
      echo "--- Your Tasks ---"
      if [ -s "$FILE" ]; then
        nl -ba "$FILE"
      else
        echo "No tasks found."
      fi
      ;;
    2)
      read -p "Enter new task: " task
      if [ -n "$task" ]; then
        echo "$task" >> "$FILE"
        echo "Task added!"
      else
        echo "Empty task not saved."
      fi
      ;;
    3)
      if [ -s "$FILE" ]; then
        nl -ba "$FILE"
        read -p "Enter line number to delete: " n
        if [[ $n =~ ^[0-9]+$ ]]; then
          sed -i "${n}d" "$FILE" && echo "Task deleted!" || echo "Delete failed."
        else
          echo "Invalid line number."
        fi
      else
        echo "No tasks to delete."
      fi
      ;;
    4)
      echo "Goodbye!"
      exit 0
      ;;
    *)
      echo "Invalid choice. Enter 1-4."
      ;;
  esac

  echo
done

