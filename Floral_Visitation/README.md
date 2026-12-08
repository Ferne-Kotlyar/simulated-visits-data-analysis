# Floral Visitation Videos README

Videos were taken in March - September 2024.

### Field Methods

Data extracted from slow-motion (mostly at 240 fps), high-resolution videos taken using a GoPro Hero10 Black camera with a 135 mm macro lens. Camera was placed \~1-2 m away from *Heliconia tortuosa* inflorescences, where it was triggered by Bluetooth connection to a cellphone when we heard or saw a hummingbird nearby. We analyzed the visitation behaviour of hummingbirds that visited flowers. Videofootage was stored on GoPro's servers and viewed in the Quik app.

Videos were taken in the field at the Las Cruces Biological Station in Costa Rica. Most videos were filmed at the Kress Patch (large patch of inflorescences on the station grounds), while we were working on other pollination experiments, as the camera required monitoring. Sometimes, we were just sitting and waiting for birds to come. All analyzed videos were taken in 2024, though there are some that are unanalyzed videos taken in 2025 and 2026.

### Data Description

After the videos were taken in the field, they were downloaded and analyzed frame by frame using Davinci Resolve. Data was recorded in an SQL database with 5 different tables: video, visitor (video and visitor were 1:1, where each video had one visitor and what made a visitor unique was that it was in a single video), visit (a visitor could visit multiple times or multiple flowers), inflorescence (an inflorescence could have multiple flowers; an inflorescence could appear in multiple videos, but a video could only have one inflorescence), and flower.

![SQL Relationship Diagram](sql_relationship_diagram.png)

**Data Columns:** Most data column names are (hopefully) pretty self-explanatory. Except for CP, which stands for "carrying pollen".

**Data file name:** floral_visitation.sqlite

### Scripts

- sqlite_db.R: SQL data that can be opened in an SQL database or imported directly into R and queried, as done here.

### Notebooks

- FV_Manuscript_Stats.Rmd: Manuscript stats. Analyzed the likelihood of reproductive success for each visit based on 1) contact with reproductive structures; and 2) likelihood that nectar lands on the stigma.

- Stigma_Interactions.Rmd: Manuscript figures.

- Individual_Floral_Visits.Rmd: Analysis of side variables; counted and graphed consecutive visits to the same flower. Connects to the HETO_Camera_Data analysis.

- Floral_Visitation.Rmd: Analysis of side variables such as contact duration, mite count, licking rate, etc.

- Misc_Calculations.Rmd: Analysis of side variables; calculated the amount of swallows/licks in a visit.

- Behaviour_Analysis.Rmd: Failed attempt at running a PCA on the data.
