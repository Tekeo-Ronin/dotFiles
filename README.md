# dotFiles

Personal macOS configuration files managed with Git and GNU Stow.

Configuration files are stored in `~/dotFiles/configs/` and linked to their original locations using symbolic links (symlinks).

## 1. Installation

### Prerequisites

Install Xcode Command Line Tools:

```bash
xcode-select --install
```

Install [MacPorts](https://www.macports.org/install.php) and GNU Stow:

```bash
sudo port install stow
```

### Restore configurations

```bash
git clone https://github.com/Tekeo-Ronin/dotFiles.git ~/dotFiles
cd ~/dotFiles
./scripts/install.sh
```

Required applications and their dependencies must be installed separately. Some applications may also require additional setup to load their configuration files.

If Stow reports conflicts, back up the existing files, move them away from their original locations, and run the installation script again.

### GitHub authentication

[Configure SSH authentication](https://docs.github.com/en/authentication/connecting-to-github-with-ssh) to push changes to GitHub.

```bash
cd ~/dotFiles
git remote set-url origin git@github.com:Tekeo-Ronin/dotFiles.git
ssh -T git@github.com
```

## 2. Editing configurations

Open the repository in Finder:

```bash
open ~/dotFiles
```

Or in VS Code:

```bash
code ~/dotFiles
```

Edit configuration files directly inside the repository. Existing symlinks allow applications to access the updated files without running Stow again.

**Example: editing the Neovim configuration**

```bash
open -e ~/dotFiles/configs/nvim/.config/nvim/init.lua
```

Restart or reload the application if necessary.

### Save changes

```bash
cd ~/dotFiles

git status
git diff
git add configs/nvim/
git diff --cached
git commit -m "Update Neovim configuration"
git push
```

To stage all changes instead of a specific package:

```bash
git add -A
```

## 3. Adding a new configuration

Each directory inside `configs/` is a separate Stow package. Its contents must mirror the directory structure relative to the user's home directory.

### Path examples

| Original location            | Repository location                      |
| ---------------------------- | ---------------------------------------- |
| `~/.vimrc`                   | `configs/vim/.vimrc`                     |
| `~/.tmux.conf`               | `configs/tmux/.tmux.conf`                |
| `~/.config/nvim/init.lua`    | `configs/nvim/.config/nvim/init.lua`     |
| `~/.config/kitty/kitty.conf` | `configs/kitty/.config/kitty/kitty.conf` |

### Example: adding Neovim

This example assumes that Neovim is installed and `~/.config/nvim/init.lua` already exists as a regular file. Close the application and check the configuration for sensitive data before proceeding.

**1. Create a package:**

```bash
cd ~/dotFiles
mkdir -p configs/nvim/.config/nvim
```

**2. Copy the configuration:**

```bash
cp -L ~/.config/nvim/init.lua \
    configs/nvim/.config/nvim/
```

**3. Back up the original file:**

```bash
backup=$(mktemp -d "$HOME/nvim-backup.XXXXXX")
cp -p ~/.config/nvim/init.lua "$backup/"
```

**4. Check for conflicts:**

```bash
stow -d configs -t "$HOME" \
    --no-folding --adopt -nv nvim
```

**5. Link the configuration:**

If the backup and simulation completed successfully:

```bash
stow -d configs -t "$HOME" \
    --no-folding --adopt nvim
```

The `--adopt` option moves existing local files into the repository, replacing their repository counterparts, and creates symbolic links.

**6. Verify the symbolic link:**

```bash
ls -l ~/.config/nvim/init.lua
```

**7. Update installation scripts:**

Add `nvim` to the package list in both:

- `scripts/install.sh`
- `scripts/uninstall.sh`

**8. Save changes:**

```bash
git add configs/nvim/ scripts/
git diff --cached
git commit -m "Add Neovim configuration"
git push
```

When adding a file to an existing package, there is no need to update the installation scripts.

## 4. Synchronization

### Download changes

Check that there are no uncommitted local changes, then pull:

```bash
cd ~/dotFiles
git status
git pull --ff-only
```

Existing symlinks will point to the updated configuration files.

If new packages or files have been added, run:

```bash
./scripts/install.sh
```

New packages must be included in the installation script.

### Upload changes

```bash
cd ~/dotFiles
git status
git diff
git add -A
git diff --cached
git commit -m "Update configurations"
git push
```

## 5. Removing a configuration

**Example: removing Neovim**

First, unlink the package:

```bash
cd ~/dotFiles

stow -d configs -t "$HOME" \
    --no-folding -D nvim
```

Remove the package from the repository:

```bash
git rm -r configs/nvim/
```

Remove `nvim` from the package lists in `install.sh` and `uninstall.sh`.

Save changes:

```bash
git add scripts/
git commit -m "Remove Neovim configuration"
git push
```

## 6. Git cheat sheet

| Command                          | Description                   |
| -------------------------------- | ----------------------------- |
| `cd ~/dotFiles`                  | Open the repository directory |
| `open ~/dotFiles`                | Open in Finder                |
| `code ~/dotFiles`                | Open in VS Code               |
| `git status`                     | Check repository status       |
| `git diff`                       | Review unstaged changes       |
| `git add configs/nvim/`          | Stage a specific package      |
| `git add -A`                     | Stage all changes             |
| `git diff --cached`              | Review staged changes         |
| `git commit -m "Update configs"` | Create a commit               |
| `git push`                       | Upload changes                |
| `git pull --ff-only`             | Download changes              |
| `git log --oneline`              | View commit history           |
| `git remote -v`                  | View remote repositories      |

## 7. GNU Stow cheat sheet

Run all commands from `~/dotFiles`.

### Manage all packages

Install configurations:

```bash
./scripts/install.sh
```

Uninstall configurations:

```bash
./scripts/uninstall.sh
```

### Manage individual packages

Simulate installation:

```bash
stow -d configs -t "$HOME" --no-folding -nv nvim
```

Install a package:

```bash
stow -d configs -t "$HOME" --no-folding nvim
```

Uninstall a package:

```bash
stow -d configs -t "$HOME" --no-folding -D nvim
```

Reinstall a package:

```bash
stow -d configs -t "$HOME" --no-folding -R nvim
```

Adopt an existing local configuration:

```bash
stow -d configs -t "$HOME" --no-folding --adopt nvim
```

Verify a symbolic link:

```bash
ls -l ~/.config/nvim/init.lua
```

### Stow options

| Option             | Description                                   |
| ------------------ | --------------------------------------------- |
| `-d`, `--dir`      | Package directory                             |
| `-t`, `--target`   | Target directory                              |
| `-n`, `--simulate` | Preview without making changes                |
| `-v`, `--verbose`  | Display detailed output                       |
| `-D`, `--delete`   | Remove symbolic links                         |
| `-R`, `--restow`   | Recreate symbolic links                       |
| `--adopt`          | Move existing local files into the repository |
| `--no-folding`     | Prevent directory folding                     |

## 8. Important notes

- Edit configuration files directly inside the repository.
- Do not move or delete the repository while its symlinks are active.
- Back up existing configuration files before adopting them.
- Always simulate Stow operations when migrating existing files.
- Do not use `--adopt` when restoring configurations from GitHub.
- Unlink packages before removing or renaming them.
- Never commit passwords, tokens, private SSH keys, or other sensitive information.
- Review changes before committing and pushing.

The uninstall script removes symbolic links without deleting the configuration files stored in the repository. It does not restore previous local configurations.

This repository manages configuration files, not application installations or complete macOS backups.
