# Data README: Floral Visitation

Videos were taken in March - September 2024.

### Data Description

After the videos were taken in the field, they were downloaded and analyzed frame by frame using Davinci Resolve. Data was recorded in an SQL database with 5 different tables: video, visitor (video and visitor were 1:1, where each video had one visitor and what made a visitor unique was that it was in a single video), visit (a visitor could visit multiple times or multiple flowers), inflorescence (an inflorescence could have multiple flowers; an inflorescence could appear in multiple videos, but a video could only have one inflorescence), and flower.

![SQL Relationship Diagram](sql_relationship_diagram.png)

**Data Columns:** Most data column names are (hopefully) pretty self-explanatory. Except for CP, which stands for "carrying pollen".

**Data file name:** floral_visitation.sqlite
