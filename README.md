# nic-info-script

A simple Powershell script that shows all Windows network settings.

---

## Step-by-Step Guide

### Step 1: Open PowerShell

1. Press the **Windows key** on your keyboard (or click the **Start** button at the bottom of the screen).
2. Type **`PowerShell`** *(press Enter)*.

*(A dark blue or black window will open—this is where you paste the commands below. Right-clicking inside the window pastes copied text.)*

---

### Step 2: Make Sure you have rights to run it

Copy and paste this command, then press **Enter**:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```
Press [Y]

---

### Step 3: Move to Your User Folder and Download the Script

Switch to your personal user folder:

```powershell
cd ~
```

Now copy and paste this line to download the script and press **Enter**:

```powershell
curl.exe -L https://raw.githubusercontent.com/Baltazaras-dev/nic-info-script/main/nic-info-script.ps1 -o nic-info-script.ps1
```

---

### Step 4: Run the Script

Type this and press **Enter**:

```powershell
nic-info-script.ps1
```

You see all the network information.
