# AGENTS.md

## Project
This project scans PDFs for executable content and copies clean files or rewrites flagged files with Ghostscript. It also includes helpers to inspect PDF content and rename output files.
Stack: POSIX shell scripts and Python 3.

## Commands
- Setup: `make install` downloads `pdfid.py` and `pdf-parser.py` into `lib/`.
- Convert PDFs: `make convert` processes `~/Downloads`; use `make convert DIR=/path/to/pdfs` for another directory.
- Validation: `make check` checks shell and Python syntax.

## Validation
- Run `make check` after changes to validate shell and Python syntax. The repository has no automated test, type check, or lint commands.
- For conversion changes, inspect `bin/service/convert.sh` and verify behavior with a disposable PDF directory.

## Hard constraints
- Conversion deletes each input PDF after successfully copying or sanitizing it. Use a disposable input directory when checking conversion behavior.
- Ghostscript and Python 3 must be available to run conversion and PDF inspection scripts.
