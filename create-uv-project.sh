#!/usr/bin/env bash

# Exit on error
set -e

if [ -z "$1" ]; then
    echo "Usage: create-uv-project <project_name>"
    echo "Example: create-uv-project my_awesome_project"
    exit 1
fi

PROJECT_NAME=$1
# Convert project name to a valid python package name (replace hyphens with underscores)
PACKAGE_NAME=$(echo "$PROJECT_NAME" | tr '-' '_')

echo "Creating Python project '$PROJECT_NAME' with package '$PACKAGE_NAME'..."

# Create directory structure
mkdir -p "$PROJECT_NAME/src/$PACKAGE_NAME/core"
mkdir -p "$PROJECT_NAME/src/$PACKAGE_NAME/utils"
mkdir -p "$PROJECT_NAME/tests"
mkdir -p "$PROJECT_NAME/docs"
mkdir -p "$PROJECT_NAME/data"

cd "$PROJECT_NAME"

# Create standard python files
touch "src/$PACKAGE_NAME/__init__.py"
touch "src/$PACKAGE_NAME/core/__init__.py"
touch "src/$PACKAGE_NAME/utils/__init__.py"
touch "tests/__init__.py"

# Create src/main.py
cat > "src/$PACKAGE_NAME/main.py" << EOF
def main():
    print("Hello from $PACKAGE_NAME!")

if __name__ == "__main__":
    main()
EOF

# Create tests/test_main.py
cat > "tests/test_main.py" << EOF
from $PACKAGE_NAME.main import main

def test_main():
    # A simple placeholder test
    assert True
EOF

# Create .gitignore
cat > ".gitignore" << EOF
# Byte-compiled / optimized / DLL files
__pycache__/
*.py[cod]
*$py.class

# C extensions
*.so

# Distribution / packaging
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
share/python-wheels/
*.egg-info/
.installed.cfg
*.egg
MANIFEST

# Environment
.env
.venv
env/
venv/
ENV/
env.bak/
venv.bak/

# UV specifics
.uv

# pytest
.pytest_cache/

# Coverage reports
.coverage
.coverage.*
coverage.xml
*.cover
*.py,cover
.tox/

# VS Code / IDE
.vscode/
.idea/
*.swp
*.swo

# macOS
.DS_Store

# Data files
data/*
!data/.gitkeep
EOF

# Add a keep file for data directory so it gets committed empty
touch "data/.gitkeep"

# Create a basic pyproject.toml assuming UV
cat > "pyproject.toml" << EOF
[project]
name = "$PROJECT_NAME"
version = "0.1.0"
description = "Add your description here"
readme = "README.md"
requires-python = ">=3.10"
dependencies = []

[project.scripts]
$PROJECT_NAME = "$PACKAGE_NAME.main:main"

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[tool.hatch.build.targets.wheel]
packages = ["src/$PACKAGE_NAME"]

[tool.pytest.ini_options]
testpaths = ["tests"]
pythonpath = ["src"]
EOF

# Create README.md
cat > "README.md" << EOF
# $PROJECT_NAME

## Setup

This project uses [uv](https://github.com/astral-sh/uv) for dependency management.

\`\`\`bash
# Create a virtual environment and install dependencies
uv venv
uv pip install -e .

# Alternatively, if you add dev dependencies later:
# uv pip install -e ".[dev]"
\`\`\`

## Running

\`\`\`bash
$PROJECT_NAME
# or
python -m $PACKAGE_NAME.main
\`\`\`

## Testing

\`\`\`bash
uv run pytest
\`\`\`
EOF

# Create a basic MIT LICENSE (placeholder)
cat > "LICENSE" << EOF
MIT License

Copyright (c) $(date +%Y)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

# Initialize git repository
git init > /dev/null 2>&1
git add . > /dev/null 2>&1

echo "✨ Project $PROJECT_NAME successfully created!"
echo "Next steps:"
echo "  cd $PROJECT_NAME"
echo "  uv venv"
echo "  source .venv/bin/activate"
echo "  uv pip install -e ."
