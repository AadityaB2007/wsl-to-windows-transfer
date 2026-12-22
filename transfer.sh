#!/bin/bash

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
	cat << EOF
Usage: $(basename "$0") [OPTION] <file_or_directory>
Transfers a file or folder from WSL to Windows Desktop folder

Options:
  -h, --help	Show this help message and exit

Examples:
  $(basename "$0") main.c "<target_folder>" 
  $(basename "$0") my_project_folder/ "<target_folder>"
EOF
	exit 0
fi

if [ -z "$1" ] || [ -z "$2" ]; then
	echo "Error: Please specify both a source file/folder and a target folder to transfer."
	echo "Pass -h or --help for manual."
	exit 1
fi

INPUT_DIR="$1"
TARGET="$2"

if [[ "$TARGET" != /* ]];
then
	TARGET_DIR="$(wslpath -u "$TARGET")"
else
	TARGET_DIR="$TARGET"
fi

mkdir -p "$TARGET_DIR"

echo "Copying $INPUT_DIR to $TARGET_DIR..."
cp -r "$INPUT_DIR" "$TARGET_DIR"
