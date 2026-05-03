my_project/
├── pyproject.toml       # Centralized build/dependency config (modern standard)
├── README.md            # Project overview and instructions
├── LICENSE              # Legal terms for code use
├── .gitignore           # Files to exclude from Git (e.g., __pycache__, .env)
├── src/                 # All importable source code
│   └── my_package/      # Your main package (use underscores for naming)
│       ├── __init__.py  # Marks the directory as a package
│       ├── main.py      # Main entry point for the application
│       ├── core/        # Domain logic and business rules
│       └── utils/       # Small helper functions
├── tests/               # Test suite mirroring src/ structure
│   ├── __init__.py
│   └── test_main.py
├── docs/                # Project documentation (Sphinx, MkDocs, etc.)
└── data/                # Local data files, JSON, or CSVs (optional)
