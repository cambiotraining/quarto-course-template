# Notes on `data_prep`

This directory contains the scripts and other configuration files needed to produce the course data.
Ideally, this goes from raw data (e.g. sequencing files downloaded from a repository) all the way to the final files used in class by the participants.

These are recommendations rather than hard rules, so you can adapt them to your course.

## How the data flows

The directory `course_files/` contains a copy of the final course data that participants see.

These data are ultimately hosted on our Dropbox, and the direction of flow depends on the stage of development.

**Creating or updating `course_files/`** (course developers):

```
data_prep/raw  →  data_prep/intermediate  ──┐
materials/  →  utils/purl_materials.sh  ────┼──>  course_files/  ──>  Dropbox
participant_scripts/  →  (copy)  ───────────┘
```

- **Data** is produced by the scripts in this directory (`data_prep/`).
- **Generated scripts** may sometimes be extracted from the materials by `utils/purl_materials.sh`.
- **Hand-written scripts** are kept in `participant_scripts/` and copied into `course_files/`.

**Getting `course_files/`** (everyone else, e.g. after a fresh clone):

```
utils/download_course_files.sh:
  Dropbox  →  course_files/
```

A few notes worth keeping in mind:

- **Git only tracks code/config files, data goes on Dropbox**: `course_files/` is not tracked in git.
- **Avoid editing files in `course_files` by hand**: change the source (`data_prep/`, `materials/` or `participant_scripts/`).

See [`../course_files/README.md`](../course_files/README.md) for what the final data contains and how to upload an update.

## Suggested directories

Here is a starting point, with a suitable `.gitignore`:

```bash
cd data_prep
mkdir scripts raw intermediate logs
touch raw/.gitkeep intermediate/.gitkeep logs/.gitkeep

cat << 'EOF' > .gitignore
raw/*
intermediate/*
logs/*
!.gitkeep
EOF
```

- `scripts/` contains numbered steps of the data prep process, e.g. `01_fetch_raw.sh`, `02_process.sh`, etc.
- `raw/` contains the raw data, e.g. FASTQ files, reference genomes, annotations, etc.
- `intermediate/` contains files produced by the scripts, e.g. filtered FASTQ, BAM, count matrices, etc.
- `logs/` contains log files from the scripts (e.g. from Slurm), e.g. `01_fetch_raw.log`.

The intermediate files may be processed further (e.g. subsampled, precomputed) to produce the final data that is saved in `../course_files/` (and then uploaded to Dropbox).

## Dataset provenance

Make sure raw data can be traced back to its source.
This can be done through the scripts themselves (e.g. `scripts/01_fetch_raw.sh` downloading from a specific accession) and/or a `sources.csv` file recording, for each dataset, where it came from, which version, and when it was retrieved.
Include reference genomes and annotations, and the versions of tools that are not installed through Pixi (e.g. Space Ranger).

## Participant scripts

In some courses we give participants scripts to use during the live session.
These are either:

- **generated** from the materials with `utils/purl_materials.sh`, which writes them to `course_files/scripts/`.
  They are not tracked in git, because they can be regenerated; or
- **written by hand**.
  Keep these in a tracked folder `participant_scripts/` and make sure to make a copy to `course_files/` when you update them.

## Conventions

- **Number your scripts** so it is clear in which order they should be run.
- **Use relative paths** in your scripts for portability (using `data_prep` as your working directory).
- **Set seeds** where relevant, so the course data is reproducible.
- **Set `course_files/` as the working directory for executable markdowns**: when using qmd/Rmd, the working directory should be set to `course_files` so paths are relative to it (mirroring the structure the participants will see during the course).

## Software environment

We recommend using the Pixi package manager early on in the process, to facilitate development by yourself and others.
This will also facilitate setting up training computers for the workshops.

Data prep may need more tools than the course itself, in which case you can keep it in a separate pixi environment in the same `pixi.toml`/lockfile.
