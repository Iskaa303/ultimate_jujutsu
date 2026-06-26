### Step 1: Create a Prism Launcher Instance
1. Open **Prism Launcher** and click **Add Instance**.
2. Name it **`Ultimate Jujutsu Dev`**.
3. Select Minecraft version **`1.20.1`**.
4. Select Mod Loader **`Forge`** and version **`47.4.10`**.
5. Click **OK** to create the instance.

### Step 2: Locate the Instance Folder
1. Right-click your new instance in Prism Launcher and select **Folder**.
2. Navigate into the **`minecraft`** directory. (e.g. `~/.local/share/prismlauncher/instances/Ultimate Jujutsu Dev/minecraft/`).
3. Keep this directory open; we will refer to it as the **Prism minecraft folder**.

### Step 3: Clone the Git Repository
Clone the repository to your preferred projects directory (e.g., `~/Projects/ultimate_jujutsu`):
```bash
git clone https://github.com/Iskaa303/ultimate_jujutsu ultimate_jujutsu
```
We will refer to this as your **git directory**.

### Step 4: Setup Symbolic Links (Symlinks)
To edit modpack configurations (like `config`, etc.) in your git directory and have them automatically load in Minecraft, you must create symbolic links.

Run the following commands in your terminal (replace paths with your actual folders):

```bash
# Variables for easy copy-paste
GIT_DIR="~/Projects/ultimate_jujutsu"
PRISM_DIR="$HOME/.local/share/prismlauncher/instances/Ultimate Jujutsu Dev/minecraft"

# Remove any default empty folders in Prism
rm -rf "$PRISM_DIR/config"
rm -rf "$PRISM_DIR/defaultconfigs"

# Link git directories directly to the Prism instance
ln -s "$GIT_DIR/config" "$PRISM_DIR/config"
ln -s "$GIT_DIR/defaultconfigs" "$PRISM_DIR/defaultconfigs"
```

> [!NOTE]
> For **Windows** users using CMD, symlinks can be created using `mklink /d`:
> `mklink /d "C:\Path\To\Prism\minecraft\config" "C:\Path\To\Git\config"`

### Step 5: Synchronize Mod Dependencies
Pakku manages the mod list. Instead of checking large jar files into Git, we define them in `pakku.toml`, and Pakku downloads them.

1. Open your terminal in the **git directory**.
2. Start the dev shell:
   ```bash
   devenv shell
   ```
3. Change directory to your **Prism minecraft folder**:
   ```bash
   cd "$HOME/.local/share/prismlauncher/instances/Ultimate Jujutsu Dev/minecraft"
   ```
4. Run `pakku fetch` to download all mods:
   ```bash
   pakku fetch
   ```

Pakku will download all the mods defined in `pakku.toml` directly into your Prism instance's `mods` folder.

---

## 🔄 3. Development & Git Workflow (Single Branch)

Since we are keeping the workflow simple and direct:
1. Make your changes (e.g. edit settings in `config/`, or add a mod via `pakku add`).
2. Test your changes by launching the game via Prism Launcher.
3. Once verified, run `git status` in your **git directory** to see what you modified.
4. Commit your changes directly to the `main` branch:
   ```bash
   git add .
   git commit -m "feat: added new jujutsucraft quests and updated config"
   git push origin main
   ```

### Working with Pakku Commands:
- **Add a Mod:** `pakku add curseforge:mod-slug`
- **Remove a Mod:** `pakku rm mod-slug`
- **Inspect Status:** `pakku status`
- **Sync/Fetch:** `pakku fetch` (downloads updated mods to your instance)
