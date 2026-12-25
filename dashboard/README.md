# Publish the interactive dashboard

The dashboard is a static website in `dashboard/index.html`. It reads the synthetic CSV files directly from this public repository and calculates its charts in the browser.

## Enable GitHub Pages (one-time setup)

1. Open the repository on GitHub.
2. Select **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**.
4. Select branch **main** and folder **/ (root)**, then select **Save**.
5. After GitHub Pages finishes publishing, the dashboard URL will be:

   https://yadavsoham73.github.io/supply-chain-inventory-analytics/dashboard/

## Automated Python validation

The GitHub Actions workflow runs the Python analysis whenever a commit is pushed to main, and can also be started manually from **Actions → Validate and run analytics → Run workflow**. Its cleaned datasets and KPI outputs are saved as a downloadable workflow artifact.

## Notes

- This is a browser-based portfolio dashboard, not a Power BI `.pbix` file.
- The dashboard uses synthetic data and third-party open-source CDN libraries (Papa Parse and Chart.js).
- The dashboard requires an internet connection to load the repository CSV files and libraries.
