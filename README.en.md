# 🌐 Territorial Index of Digital Friction (TIDF) | Dashboard

[![Acess the Dashboard](https://img.shields.io/badge/Acesso_ao_Dashboard-ShinyApps.io-blue?style=for-the-badge)](https://ipassos.shinyapps.io/itfd-dashboard/)

[ 🇧🇷 Versão em Português ](README.pt.md)

---

## 🇺🇸 English version

🚧 Status: in progress (Phase 1: EDA)

### About the project
Welcome to the interactive mapping dashboard of sociotechnical inequalities in Porto Alegre, Brazil. This open-source application is the product of a Bachelor's Thesis in Statistics at the Federal University of Rio Grande do Sul (UFRGS), supervised by Prof. Cristiano Lima Hackmann.

The **Territorial Index of Digital Friction (TIDF)** proposes that digital exclusion is not merely about smartphone ownership, but an accumulation of material and bureaucratic frictions imposed by the territory in platform capitalism. 

The dashboard currently provides the cartographic mapping of the foundational variables that structure this inequality, divided into four pillars:

* **State friction:** physical distance and bureaucratic saturation of public health and social assistance facilities.
* **Technological & environmental friction:** mapping of connectivity deserts (cell towers/BTS) and overlapping climate risk areas.
* **Mobility friction:** accessibility to public transportation, understood as the essential hardware for urban circulation.
* **Educational friction:** indicators of precarious school digital infrastructure and dropout rates.

*Note: the definitive composite indicator is currently undergoing mathematical modeling using Principal Component Analysis (PCA) and will be integrated soon.*

### 🛠️ TechsStack &aArchitecture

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

### 🚀 How to run locally

This project uses `renv` for dependency management to ensure full reproducibility.

1. Clone this repository:
   ```bash
   git clone https://codeberg.org/ipassos/itfd-dashboard.git
   ```
   
2. Open the project in RStudio (open the `.Rproj` file if available).

3. `renv`should automatically bootstrap itself. If it doesn't, run: 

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

### 💻 About the Author

*Iara Cunha Passos*

Data Engineer/Scientist & Sociologist. Passionate about data sovereignty, open-source technology, and mapping algorithmic vulnerabilities.

Community organizer at R-Ladies Porto Alegre and AI Inclusive.

