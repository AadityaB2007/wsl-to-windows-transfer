# WSL to Windows File Transfer

A lightweight Bash utility for WSL (Windows Subsystem for Linux) that transfers files and directories directly to any Windows folder—without needing to manually translate paths to `/mnt/...`.

## Features
- Accepts standard Windows paths (e.g., `C:\Users\Name\Desktop` or `D:/Projects`) using `wslpath`.
- Works seamlessly with both individual files and entire directories.
- Automatically creates the destination directory if it does not exist.
- Installs as a global command (`sendwin` by default, or any custom name you prefer via `install.sh`), or can be run directly as `transfer.sh`.
- Built-in `-h` / `--help` manual that dynamically displays whichever command name you choose.

## Prerequisites
- Windows Subsystem for Linux (WSL) with `wslpath` (included by default in modern WSL/WSL2 distributions).

## Installation

First, clone this repository and move into the project folder:
```bash
git clone [https://github.com/AadityaB2007/wsl-to-windows-transfer.git](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git)
cd YOUR_REPO_NAME
```

### Option 1: Install as a global command (Recommended)
This copies `transfer.sh` into `~/.local/bin` and adds that directory to your `PATH` (if it isn't already there), letting you run the command from anywhere in WSL. The default command name is **`sendwin`**.

**1. (Optional) Change the command name:**
If you'd like to use a different command name instead of `sendwin`, open `install.sh` using `nano`:
```bash
nano install.sh
```
Find the line:
```bash
INSTALL_NAME="sendwin"
```
Change `sendwin` to whatever command name you prefer (e.g., `towin`, `wcp`, etc.). Then press **`Ctrl + O`**, **`Enter`** to save, and **`Ctrl + X`** to exit `nano`.

**2. Run the installer:**
```bash
chmod +x install.sh
./install.sh
```

**3. Reload your shell configuration:**
```bash
source ~/.bashrc
```
*(Alternatively, simply close and reopen your WSL terminal.)*

### Option 2: Use `transfer.sh` directly (No installation)
If you prefer not to modify `~/.local/bin` or your `PATH`, make `transfer.sh` executable and run it directly from the repository folder:

```bash
chmod +x transfer.sh
./transfer.sh <file_or_directory> <windows_destination_folder>
```

## Usage

If you installed it globally (Option 1):
```text
sendwin [OPTION] <file_or_directory> <windows_destination_folder>
```
*(Replace `sendwin` with your custom `INSTALL_NAME` if you changed it.)*

If you are running it directly (Option 2):
```text
./transfer.sh [OPTION] <file_or_directory> <windows_destination_folder>
```

> **Note:** Always wrap Windows paths in double quotes (`"..."`) if they contain spaces or backslashes (`\`).

### Examples & Output

**Transfer a single file:**
```bash
$ sendwin main.c "C:\Users\<YourName>\Desktop\Files"
Copying 'main.c' to '/mnt/c/Users/<YourName>/Desktop/Files'...
```

**Transfer an entire folder (forward slashes also work):**
```bash
$ sendwin my_project_folder/ "D:/Backups/Projects"
Copying 'my_project_folder/' to '/mnt/d/Backups/Projects'...
```

**View the help menu:**
```bash
$ sendwin --help
Usage: sendwin [OPTION] <file_or_directory> <windows_destination_folder>
Transfers a file or folder from WSL to a Windows folder.

Options:
  -h, --help    Show this help message and exit

Examples:
  sendwin main.c "C:\Users\YourName\Desktop\Files"
  sendwin my_project_folder/ "D:/Backups/Projects"
```

## Uninstalling
If you used Option 1 and want to remove the global command later:
```bash
rm ~/.local/bin/sendwin
```
*(Replace `sendwin` with your custom command name if you changed it.)*

## License
This project is licensed under the [GNU General Public License v3.0](LICENSE).
