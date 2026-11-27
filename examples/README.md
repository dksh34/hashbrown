# 🥔 Hashbrown

An English-to-Bash transpiler, compiler, and interactive shell built in pure Bash for Linux. Write terminal automation, text pipelines, system checks, loops, and conditionals in plain English—and either run them directly or compile them into standalone `.sh` scripts.

## Installation (Linux / Fedora)
```bash
git clone https://github.com
cd hashbrown
./install.sh
```

## Usage
- **Run a script:** `hashbrown examples/fedora_health`
- **Compile to standalone Bash:** `hashbrown compile examples/fedora_health health.sh`
- **Interactive English REPL:** `hashbrown`

## Language Reference

### Variables, Input & Output
- `say "<message>"` — Prints text (`{var}` interpolates variables)
- `set <var> to <value>` — Assigns a variable
- `set <var> to output of "<cmd>"` — Captures command output
- `ask <var> for "<prompt>"` — Reads user input
- `export <var> as <value>` — Exports an environment variable

### Navigation & Files
- `where am i` — Prints current directory (`pwd`)
- `go to <dir>` — Changes directory (`cd`)
- `list files` — Lists directory contents (`ls -la`)
- `make folder <dir>` / `make file <file>` — Creates directories or files
- `copy <src> to <dst>` / `move <src> to <dst>` / `delete <target>`

### Text Processing & Pipe Chains (`then`)
Chain any commands together with `then` (compiles to native `|` pipes):
- `write "<text>" into <file>` / `append "<text>" to <file>`
- `read <file>` / `read top <N> lines of <file>` / `read bottom <N> lines of <file>`
- `find "<pattern>" in <file>` — Searches text (`grep`)
- `filter "<pattern>"` / `exclude "<pattern>"` — Stream filters for pipelines
- `sort <file>` / `sort unique` / `count lines`
- `replace "<old>" with "<new>" in <file>` — In-place find & replace (`sed`)

### System, Fedora & Networking
- `check memory` / `check disk` / `show processes` / `find process <name>` / `stop process <name>`
- `install package <pkg>` / `remove package <pkg>` / `update system` (`dnf`)
- `start service <svc>` / `stop service <svc>` / `restart service <svc>` (`systemctl`)
- `download <url> as <file>` / `fetch <url>` / `ping <host>` / `show open ports`
- `pack <dir> into <archive.tar.gz>` / `unpack <archive.tar.gz>`

### Math, Conditionals & Loops
- `add <num> to <var>` / `subtract <num> from <var>` / `multiply <var> by <num>`
- `if file <path> exists then ... otherwise ... end`
- `if folder <path> exists then ... otherwise ... end`
- `if command <cmd> is installed then ... end`
- `if <var> equals <val> then ... end` / `if <var> is greater than <num> then ... end`
- `repeat <N> times ... done` / `for each file in <dir> do ... done`
