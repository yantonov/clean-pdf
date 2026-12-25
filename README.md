# clean-pdf

Scan PDFs for executable content, copy files with no detected content, and rewrite flagged files with Ghostscript. The conversion commands remove each input PDF after a successful copy or rewrite.

## Requirements

- Python 3
- Ghostscript (`gs` on macOS and Linux, or `gswin64c.exe` / `gswin32c.exe` on Windows)
- `curl` for installing the PDF inspection scripts

## Commands

- `make install` downloads `pdfid.py` and `pdf-parser.py` into `lib/`.
- `make convert` processes PDFs in `~/Downloads` and writes results to `~/Downloads/output`.
- `make convert INPUT_DIR=/path/to/pdfs OUTPUT_DIR=/path/to/clean-pdfs` processes PDFs in a chosen directory.
- `make rename` normalizes PDF and EPUB filenames in `~/Downloads/output`. Set `RENAME_DIR=/path/to/files` to choose another directory.
- `make check` checks shell and Python syntax.

To inspect a PDF directly, use `bin/service/stats.sh /path/to/file.pdf`. The `bin/service/show-aa.sh` and `bin/service/show-js.sh` scripts display `/AA` and `/JS` entries with `pdf-parser.py`.
