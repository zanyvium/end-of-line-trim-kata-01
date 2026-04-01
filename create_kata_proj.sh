 #!/bin/bash
 
 # Set the target directory (default: current directory)
 TARGET_DIR="${1:-.}"
 
 # Check if the directory exists, create if not
 if [ ! -d "$TARGET_DIR" ]; then
     echo "Directory does not exist. Creating: $TARGET_DIR"
     mkdir -p "$TARGET_DIR"
 fi
 
 # Change to the target directory
 cd "$TARGET_DIR" || { echo "Failed to change directory to $TARGET_DIR"; exit 1; }
 
 uv init
 uv run
 
 mkdir src
 mkdir src/kata
 touch src/kata/code.py
 
 mkdir tests
 touch tests/test_code.py
 
 touch conftest.py
 touch scratch.py
 
 echo '' >> pyproject.toml
 echo '[tool.pytest.ini_options]' >> pyproject.toml
 echo 'pythonpath = ["."]' >> pyproject.toml
 echo 'addopts = "--import-mode=importlib"' >> pyproject.toml
 
 uv add --dev pytest
 uv sync
 
 cat > .gitattributes << 'EOF'
 * text=auto eol=lf
 *.{cmd,[cC][mM][dD]} text eol=crlf
 *.{bat,[bB][aA][tT]} text eol=crlf
 EOF
 
 echo "Project setup complete in: $TARGET_DIR"
