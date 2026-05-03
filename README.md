# python-uv-template

A Python project template following modern packaging standards and utilizing [uv](https://github.com/astral-sh/uv) for fast dependency management.

## Project Scaffolding Skill

This repository includes a `create-uv-project.sh` script to quickly scaffold new Python projects with the optimal directory structure and UV configurations.

### Global Installation

To use this script globally:

**Option 1: Symlink (Recommended)**
```bash
ln -s $(pwd)/create-uv-project.sh /usr/local/bin/create-uv-project
```

**Option 2: Zsh Alias**
```bash
echo "alias create-uv-project='$(pwd)/create-uv-project.sh'" >> ~/.zshrc
source ~/.zshrc
```

### Usage

```bash
create-uv-project my_awesome_app
```

---

## Template Usage (Manual Setup)

If you're using this directory directly as a template:

### Setup

```bash
# Create a virtual environment and install dependencies
uv venv
uv pip install -e .
```

### Running

```python
from python_uv_template.main import main
main()
```

### Development

Run tests with `pytest`:

```bash
uv run pytest tests/
```
