# Data README: Floral Visitation

Videos were taken in March - September 2024.

## Entity-Relational Diagram

``` mermaid
erDiagram
    direction LR

    INFLORESCENCE {
        int id PK
        date date
    }

    FLOWER {
        int id PK
        int inflorescence FK
        int flower_num
        int visible_holes
        string notes
    }

    VIDEO {
        int id PK
        int framerate
        string resolution
        int duration
        date date
        time time
        string file_id
        string gopro_id
        string notes
    }

    VISITOR {
        int id PK
        int video FK
        string species
        string sex
        int perching
        int perching_bt_visits
        int has_pollen
        string notes
    }

    VISIT {
        int id PK
        int video FK
        int flower FK
        int visitor FK
        int visit_num
        int full_visit_captured
        int visit_obscured
        int perching
        int hovering
        int drink_from_bract
        int drink_from_flower
        int robbing
        int thieving
        int chirp_b4_visit
        int cp_bill
        int cp_forehead
        int cp_head_side
        int side_entrance
        int front_entrance
        int enter_first_try
        int down_pressure
        int licking_count
        int mites_to_flower
        int mites_to_bird
        int mite_count
        int pollen_spray
        int anther_sprawl
        int anther_contact
        int contact_wt_stigma
        int first_contact
        int stigma_contact
        int end_stigma_contact
        int end_contact
        string notes
    }

    INFLORESCENCE ||--o{ FLOWER : contains
    FLOWER ||--o{ VISIT : receives
    VIDEO ||--o{ VISIT : contains
    VIDEO ||--o{ VISITOR : records
    VISITOR ||--o{ VISIT : makes
```

**Data Columns:** Most data column names are (hopefully) pretty self-explanatory. Except for CP, which stands for "carrying pollen".

**Data file name:** floral_visitation.sqlite
