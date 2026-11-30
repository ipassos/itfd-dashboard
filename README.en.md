# Territorial Index of Digital Friction (TIDF) | Dashboard

[![Access the Dashboard](https://img.shields.io/badge/Acesso_ao_Dashboard-ShinyApps.io-blue?style=for-the-badge)](https://iaracpassos-itfd-dashboard.share.connect.posit.cloud/)

[ 🇧🇷 Versão em Português ](README.pt.md)

---

This repository contains the research and code for my B.S. Thesis in Statistics at UFRGS: the development of the **Territorial Index of Digital Friction (TIDF) in Porto Alegre**. 

**Core deliverables:**
* **Live interactive dashboard:** a bilingual spatial analysis dashboard is deployed and operational. *(Explore the live app [here](https://ipassos.shinyapps.io/itfd-dashboard/))*
* **Statistical modeling (PCA):** the mathematical model for the vulnerability index has been fully integrated.

**Soon:**
* **Automated data ingestion:** scripts for cleaning, structuring, and geocoding raw municipal datasets.

### About the project

Welcome to the interactive mapping dashboard of sociotechnical inequalities in Porto Alegre, Brazil. This open-source application is the product of a Bachelor's Thesis in Statistics at the Federal University of Rio Grande do Sul (UFRGS), supervised by Prof. Cristiano Lima Hackmann.

![Interface do Dashboard](prints/itdf-en-1.png)

The **Territorial Index of Digital Friction (TIDF)** proposes that digital exclusion is not merely about smartphone ownership, but an accumulation of material and bureaucratic frictions imposed by the territory in platform capitalism. 

Currently, the dashboard provides the mapping of both raw variables and the definitive composite index, derived from a Principal Component Analysis (PCA) that reduced the territory into four foundational pillars:

* **State friction:** physical distance and bureaucratic saturation of public health and social assistance facilities.
* **Technological & environmental friction:** mapping of connectivity deserts (cell towers/BTS) and overlapping climate risk areas.
* **Mobility friction:** accessibility to public transportation, understood as the essential hardware for urban circulation.
* **Educational friction:** indicators of precarious school digital infrastructure and dropout rates.

* **Dimension 1 (Rights Desert):** The main axis of exclusion, highlighting the simultaneous absence of paving, sanitation, and social assistance (Synchronized Poverty).
* **Dimension 2 (Health Isolation):** Captures the distance from the Primary Care network, showing territories with a severe deficit in primary healthcare access.
* **Dimension 3 (Digital School Blackout):** Isolates school technological exclusion, mapping pockets lacking internet, laboratories, and digital literacy in surrounding schools.
* **Dimension 4 (Mobility Isolation):** Demonstrates the variation in public transport density linked to school dropout rates.

*Note: The **General TIDF (Score 0-100)** is the weighted sum of these components, synthesizing the spatial exclusion of Porto Alegre's platform capitalism.*

### Tech stack & architecture

This dashboard was built entirely with open-source tools:

* **R & Shiny:** core framework for data processing and reactive web application.
* **sf & leaflet:** spatial data manipulation and interactive web mapping.
* **bslib & DT:** UI styling (bootswatch) and interactive data tables.
* **i18n:** custom dynamic dictionary for real-time PT/EN translation.

**Folder structure:**

The application follows a modular architecture for separation of concerns:
- `global.R`: loads libraries, spatial datasets (`.rds`), and the translation dictionary.
- `ui.R`: defines the static HTML skeleton, UI layout, and dark mode toggles.
- `server.R`: handles reactive logic, spatial joins, and interactive components.

### How to run locally

This project uses `renv` for dependency management to ensure full reproducibility.

1. Clone this repository:
   ```bash
   git clone https://codeberg.org/ipassos/itfd-dashboard.git
   ```
   
2. Open the project in RStudio (open the `.Rproj` file if available).

3. Install renv if it doesn't bootstrap automatically: 

```r
install.packages("renv")
```

4. Restore the exact package environment:

```r
renv::restore()
```

5. Run the application: 

```r
shiny::runApp()
```

### About the Author

*Iara Cunha Passos*

Data Engineer/Scientist & Sociologist. Passionate about data sovereignty, open-source technology, and mapping algorithmic vulnerabilities.

Community organizer at R-Ladies Porto Alegre and AI Inclusive.

