# nic-info-script

A simple Python script that shows all Windows network settings.

---

## Step-by-Step Guide

### Step 1: Open PowerShell as Administrator

1. Press the **Windows key** on your keyboard (or click the **Start** button at the bottom of the screen).
2. Type **`PowerShell`** *(press Enter)*.

*(A dark blue or black window will open—this is where you paste the commands below. Right-clicking inside the window pastes copied text.)*

---

### Step 2: Make Sure Python Is Installed (First Time Only)

Copy and paste this command, then press **Enter**:

```powershell
python --version
```

- If you see something like `Python 3.12.x`, you are ready—skip to **Step 3**.
- If it says Python is not found (or opens the Microsoft Store), close the Store and run this command in the PowerShell window:

```powershell
winget install -e --id Python.Python.3.12 --accept-source-agreements --accept-package-agreements
```

Wait until it says **Successfully installed**, then **close** the PowerShell window and open it again using **Step 1**.

---

### Step 3: Move to Your User Folder and Download the Script

Switch to your personal user folder:

```powershell
cd ~
```

Now copy and paste this line to download the script and press **Enter**:

```powershell
curl.exe -L https://raw.githubusercontent.com/Baltazaras-dev/nic-info-script/main/nic-info-script.py -o nic-info-script.py
```

---

### Step 4: Run the Script

Type this and press **Enter**:

```powershell
python nic-info-script.py
```

You see all the network information.