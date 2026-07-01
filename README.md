# Facebook Page Extractor

A desktop tool for scraping public Facebook page posts, downloading media, and generating Excel and PDF performance reports. Built with Python and [Apify](https://apify.com/) (`apify/facebook-posts-scraper`), with a Tkinter GUI for Windows-friendly use.

## Features

- **Post scraping** — Fetch posts from any public Facebook page URL via Apify
- **Media downloads** — Save images and videos locally, organized by post
- **Excel export** — Spreadsheet with post text, engagement metrics, reactions, and media paths
- **PDF report** — Branded performance report with page analytics and post previews
- **Cost estimates** — Shows estimated Apify cost before you run an extraction
- **Logging** — Detailed run logs saved to `logs/` for troubleshooting

## Requirements

- **Python 3.10+** (with Tkinter — included in standard Windows Python installs)
- **Apify account** with an API token and sufficient credits  
  Get your token at [Apify Console → Integrations](https://console.apify.com/account/integrations)

## Quick Start (Windows)

1. Clone or download this repository.
2. Copy `.env.example` to `.env` and add your Apify API token:

   ```env
   APIFY_API_TOKEN=apify_api_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
   ```

3. Double-click **`run_facebook_extractor.bat`** — it installs dependencies and launches the GUI.

Alternatively, from a terminal:

```bash
pip install -r requirements.txt
python main.py
```

## Usage

### GUI

1. Enter your **Apify API token** (or rely on the value in `.env`).
2. Paste a **public Facebook page URL** (e.g. `https://www.facebook.com/PageName`).
3. Choose an **output folder** (default: `downloads/`).
4. Set a **post limit** (default: 1000).
5. Click **Start Extraction** and confirm the estimated cost.

When finished, you'll find an Excel file, a PDF report, and per-post media folders under the output directory.

### Generate Report Only

If you already have an extraction folder (Excel + downloaded images), click **Generate Report** and select that folder to rebuild the PDF without re-scraping.

## Output Structure

For a page named `ExamplePage`, output looks like:

```
downloads/
└── ExamplePage/
    ├── ExamplePage.xlsx
    ├── ExamplePage_Performance_Report_YYYYMMDD_HHMMSS.pdf
    ├── 1234567890123456/
    │   ├── image_001.jpg
    │   └── video_001.mp4
    └── 9876543210987654/
        └── image_001.jpg
```

### Excel columns

Post ID, URL, page name, published time, text, likes, comments, shares, views, reaction breakdowns, and local media file paths.

## Project Structure

```
FBP/
├── main.py                      # Entry point
├── run_facebook_extractor.bat   # Windows launcher
├── requirements.txt
├── .env.example
├── wowbly-logo.png              # Logo used in PDF reports
├── fbp_extractor/
│   ├── app.py                   # Tkinter GUI
│   ├── pipeline.py              # Extraction orchestration
│   ├── apify_runner.py          # Apify actor integration
│   ├── media_downloader.py      # Image/video downloads
│   ├── excel_exporter.py        # Excel report builder
│   ├── pdf_report.py            # PDF performance report
│   ├── page_analytics.py        # Analytics for PDF
│   └── run_logger.py            # File + GUI logging
├── downloads/                   # Default output (gitignored)
└── logs/                        # Run logs (gitignored)
```

## Configuration

| Variable | Description |
|----------|-------------|
| `APIFY_API_TOKEN` | Your Apify API token (`.env` or GUI field) |

Default post limit is **1000** (`fbp_extractor/constants.py`). Estimated cost is roughly **$0.005 per post** (Apify pricing varies by plan; see [actor pricing](https://apify.com/apify/facebook-posts-scraper)).

## Dependencies

| Package | Purpose |
|---------|---------|
| `apify-client` | Run the Facebook posts scraper actor |
| `openpyxl` | Excel export |
| `requests` | HTTP media downloads |
| `yt-dlp` | Video download fallback |
| `reportlab` | PDF report generation |
| `Pillow` | Image handling for PDF |
| `python-dotenv` | Load `.env` configuration |

## Troubleshooting

- **Apify connection failed** — Check your token in `.env` or the GUI; confirm your account has credits.
- **No posts returned** — Verify the page URL is public and correct.
- **Missing media** — Some posts may have no downloadable media; check the activity log for per-post warnings.
- **Need help?** — Open **Logs Folder** in the app and share `logs/latest_run.log`.

## Notes

- Scraping is subject to Facebook's terms and Apify actor limits; use only on pages you are permitted to analyze.
- Do not commit `.env` — it is listed in `.gitignore`.
- PDF reports use the Wowbly Technologies branding (`wowbly-logo.png`).
