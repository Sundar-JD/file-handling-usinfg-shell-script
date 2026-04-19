#!/bin/bash

while true
do
    echo "=============================="
    echo "      FILE MANAGER PRO"
    echo "=============================="
    echo "1. Create File"
    echo "2. Delete File"
    echo "3. Rename File"
    echo "4. View File"
    echo "5. Exit"
    echo "6. Find File Path"
    echo "7. List Files in Directory"
    echo "8. File Information"
    echo "9. Search Text in File"
    echo "10. Append Text to File"
    echo "11. Create Directory"
    echo "12. Clear Screen"
    echo "Enter your choice:"
    read choice

    case $choice in
        1)
            echo "Enter file name to create:"
            read file
            touch "$file"
            echo "File created successfully."
            ;;

        2)
            echo "Enter file name to delete:"
            read file
            if [ -f "$file" ]; then
                rm "$file"
                echo "File deleted."
            else
                echo "File does not exist."
            fi
            ;;

        3)
            echo "Enter old file name:"
            read old
            echo "Enter new file name:"
            read new
            if [ -f "$old" ]; then
                mv "$old" "$new"
                echo "File renamed."
            else
                echo "File not found."
            fi
            ;;

        4)
            echo "Enter file name to view:"
            read file
            if [ -f "$file" ]; then
                cat "$file"
            else
                echo "File not found."
            fi
            ;;

        5)
            echo "Exiting program..."
            break
            ;;

        6)
            echo "Enter file to find path:"
            read file
            find . -name "$file"
            ;;

        7)
            echo "Enter directory (leave empty for current):"
            read dir
            dir=${dir:-.}
            ls -lh "$dir"
            ;;

        8)
            echo "Enter file name:"
            read file
            if [ -f "$file" ]; then
                echo "File Info:"
                ls -lh "$file"
                stat "$file"
            else
                echo "File not found."
            fi
            ;;

        9)
            echo "Enter file name:"
            read file
            echo "Enter text to search:"
            read text
            if [ -f "$file" ]; then
                grep "$text" "$file"
            else
                echo "File not found."
            fi
            ;;

        10)
            echo "Enter file name:"
            read file
            echo "Enter text to append:"
            read text
            echo "$text" >> "$file"
            echo "Text added."
            ;;

        11)
            echo "Enter directory name:"
            read dir
            mkdir -p "$dir"
            echo "Directory created."
            ;;

        12)
            clear
            ;;

        *)
            echo "Invalid choice. Try again."
            ;;
    esac
done