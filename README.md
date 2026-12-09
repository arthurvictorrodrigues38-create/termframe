# TermFrame

A customizable terminal information frame powered by Fastfetch and Rich.

## Overview

TermFrame displays system information from Fastfetch inside a styled Rich panel.

## Features

- Fastfetch integration
- Cyan Rich panel
- Alpine Linux logo
- Python virtual environment
- Shell integration through `ff`
- Zsh and Bash integration (Ash planned)
- Linux, Alpine and Termux environments

## Requirements

- Python 3
- Fastfetch
- pip
- A supported shell

## Installation

Clone the repository:

```sh
git clone https://github.com/arthurvictorrodrigues38-create/termframe.git
cd termframe
```

Run the installer:

```sh
chmod +x install.sh
./install.sh
```

Restart your shell or source its configuration file.

## Usage

Run TermFrame directly:

```sh
.venv/bin/python -m termframe
```

After shell integration:

```sh
ff
```

## Development

Install dependencies:

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

## Tested distributions

- Alpine Linux 3.24
- Debian 13
- Ubuntu 26.04
- Ubuntu 24.04

## Status

Early development. APIs and features may change.

## License

MIT
