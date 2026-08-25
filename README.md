# 🎂 HappyBday System

**Celebrate your Linux system's birthday with an animated ASCII cake!**

Every year, on the anniversary of your system installation, an animated cake with flickering candles will appear when you open your terminal.

![Shell](https://img.shields.io/badge/Shell-Bash%20%7C%20Zsh-green)
![License](https://img.shields.io/badge/License-MIT-blue)

## ✨ Features

- 🎂 Animated ASCII cake with flickering candles
- 📅 Automatically detects system installation date
- 🔢 Shows how many years your system has been running
- 🐚 Supports Bash and Zsh
- ⚡ Lightweight, no external dependencies
- 🎨 ANSI colors for a festive effect

## 📦 Installation

### Quick (one-liner)

```bash
git clone https://github.com/privatefound/happybday-linux-system.git && cd happybday-linux-system && ./install.sh
```

### Manual

1. Clone the repository:
```bash
git clone https://github.com/privatefound/happybday-linux-system.git
cd happybday-linux-system
```

2. Run the installer:
```bash
./install.sh
```

3. Restart your shell or run:
```bash
source ~/.bashrc   # for Bash
source ~/.zshrc    # for Zsh
```

## 🗑️ Uninstall

```bash
./uninstall.sh
```

## 🧪 Testing

To test the animation without waiting for the birthday:

```bash
# Load the functions
source ./happybday.sh

# Show cake for 5 years (or any number)
happybday_show_cake 5
```

## 📋 How It Works

The script:

1. Reads the creation date of the root filesystem (`/`)
2. If that fails, tries `/etc/machine-id` or `/etc/passwd`
3. Compares the date (MM-DD) with today
4. If it matches and the system is at least 1 year old → 🎂 CAKE!

## 🎨 Preview

```
        )  (  )  (  )
        |  |  |  |  |
    .~~~~~~~~~~~~~~~~~~~.
    |~~~~~~~~~~~~~~~~~~~|
    |  🎂 Happy Birthday  |
    |    Linux System!    |
    |-------------------|
    |   Running for  3    |
    |    year(s) now!     |
    '~~~~~~~~~~~~~~~~~~~'
```

## 📁 Project Structure

```
happybday-system/
├── README.md          # This file
├── happybday.sh       # Main script
├── install.sh         # Installer for bash/zsh
└── uninstall.sh       # Uninstaller
```

## ⚙️ Configuration

The script runs automatically every time you open a terminal.
If it's not the birthday, nothing is displayed.

### Customization

Edit `happybday.sh` to:
- Change colors (variables `yellow`, `cyan`, etc.)
- Modify the number of frames (`frames=12`)
- Change animation speed (`delay=0.2`)
- Customize the cake message

## 🐛 Troubleshooting

### "Date not detected"

On some systems, `stat /` might not return the installation date.
The script automatically tries alternative methods.

To check manually:
```bash
stat -c %y /
stat -c %y /etc/machine-id
stat -c %y /etc/passwd
```

### "I want to test it today"

You can force the display:
```bash
source happybday.sh
happybday_show_cake $(( $(date +%Y) - 2020 ))  # Simulate age from 2020
```

## 📄 License

MIT License - Use, modify, share freely!

## 🙏 Credits

Inspired by a conversation with Gemini AI.

---

**Happy birthday to your system! 🎉🐧**
