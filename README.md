# MidiFixer

A collection of PowerShell scripts designed to diagnose, repair, and restore Windows MIDI services. Often, system optimization tools or specific game anti cheats can inadvertently disable crucial MIDI background services; this tool provides a one click fix.

## Features

- Scans Windows services related to MIDI functionality
- Automatically re enables and starts disabled audio/MIDI services
- Sets appropriate services to launch automatically on system startup
- Simple execution via PowerShell

## Tech Stack

- PowerShell (Windows scripting)

## Prerequisites

- Windows Operating System
- Administrator privileges (required to modify service states)

## Usage

1. Clone or download this repository:
```bash
git clone https://github.com/Naguroka/MidiFixer.git
cd MidiFixer
```

2. Right click the target `.ps1` script and select **Run with PowerShell**.
   - Note: If your system restricts running unsigned scripts, you may need to bypass the execution policy temporarily:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\fix_midi.ps1
   ```

3. The script will output which services were modified and confirm when MIDI is restored.

## Project Structure
```
MidiFixer/
  fix_midi.ps1      # Main diagnostic and repair script
```
