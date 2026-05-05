---
name: pdf-skill
description: Read and convert PDF files. Use when the user asks to extract text from a PDF, summarize a PDF, or convert PDF pages to images.
---

# pdf-skill

On-demand skill loaded when the user works with PDF documents.

## When to use
- Extracting text or tables from a PDF.
- Splitting or merging PDF documents.
- Rendering PDF pages to PNG/JPEG.

## How to use
1. Identify the PDF path from the user's request.
2. Run `scripts/extract.sh <path>` to dump text.
3. For images, run `scripts/render.sh <path> <out-dir>`.

## Reference scripts
- `scripts/extract.sh` — text extraction via `pdftotext`.
- `scripts/render.sh` — page-to-image via `pdftoppm`.

## Templates
- `templates/summary.md` — boilerplate for PDF summary reports.
