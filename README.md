# 🎂 happybday-linux-system

A simple bash script that shows an animated ASCII birthday cake when you open your terminal on your Linux system's installation anniversary.

## What it does

Every year, on the exact date your system was installed, you'll see a little cake with animated candles when you open a new terminal. That's it. Nothing fancy, just a fun reminder of how long your system has been running.

## Installation

```bash
git clone https://github.com/privatefound/happybday-linux-system.git
cd happybday-linux-system
./install.sh
```

Works with both bash and zsh.

## Uninstall

```bash
./uninstall.sh
```

## Test it

If you don't want to wait for your actual system birthday:

```bash
source ./happybday.sh
happybday_show_cake 3
```

## How it works

The script checks the creation date of your root filesystem and compares it with today's date. If they match (same month and day) and your system is at least 1 year old, it shows the cake.

On some systems `stat /` doesn't return the real install date, so it falls back to checking `/etc/machine-id` or `/lost+found`.

## License

MIT
