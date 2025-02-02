#!/bin/bash

# Create directory structure for a Python project

# Main directories
mkdir -p src/utilities/file_utilities
mkdir -p src/utilities/string_utilities
mkdir -p src/utilities/image_utilities
mkdir -p src/utilities/api_utilities
mkdir -p src/prototypes/image_prototypes
mkdir -p src/prototypes/text_prototypes
mkdir -p src/prototypes/api_prototypes
mkdir -p tests
mkdir -p docs

# Create utility package files
for util in file_utilities string_utilities image_utilities api_utilities; do
    touch src/utilities/"$util"/__init__.py
    touch src/utilities/"$util"/"${util}.py"
    touch src/utilities/"$util"/requirements.txt
done

# Create prototype package files
for proto in image_prototypes text_prototypes api_prototypes; do
    touch src/prototypes/"$proto"/__init__.py
    touch src/prototypes/"$proto"/"${proto}.py"
    touch src/prototypes/"$proto"/requirements.txt
done

# Create root files
touch .gitignore
touch README.md
touch pyproject.toml
touch requirements.txt
touch requirements_dev.txt
touch .env
touch LICENSE
touch python-util.code-workspace

echo "Structure created successfully!"