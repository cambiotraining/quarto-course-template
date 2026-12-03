# Course Rendering

::: {.callout-tip}
## Learning Objectives

- Setup the required software to work on the materials.
- Render and preview the course website locally.
- Understand file/directory organisation for course materials and course files.
- Remember how the navigation bar for materials is configured.
:::

## Introduction

In the sections below, we detail how files/directories are organised and how you can build the course website locally.
**Please only edit the files indicated in the instructions below.** If you need help with the site configuration, please get in touch with us so we can revise our template.

If you just need a reminder, here is a TLDR-summary:

- Clone the repository `git clone <repo>` (or run `git pull` to update your local clone).
- Write materials in the markdown/notebook files in the `materials/` directory.
- Edit `materials/_chapters.yml` to adjust the chapter layout.
- Scripts to prepare the course data are in `data_prep/` and hand-written participant scripts are in `participant_scripts/`.
- Data files and/or scripts for the participants are in `course_files/`.
  - **Note:** `course_files/` is not tracked in git.
    It is a local copy of our *Dropbox* folder.
    Download it with `bash utils/download_course_files.sh`.
    Do not edit it by hand: change the sources instead and re-upload to Dropbox.
    See `course_files/README.md` and `data_prep/README.md` for details.
- Build the site locally with `quarto render`.
  Open the file `_site/index.html` to view your changes.
- Add, commit and push changes to the repository.
  If using executable documents (`.Rmd`/`.qmd`), make sure to also push the `_freeze` directory.

Make sure to also read our [**content development guidelines**](02-content_guidelines.md).

## Setup

- Download and install [Quarto](https://quarto.org/docs/get-started/).
  - If you are developing materials using executable `.qmd` documents, it is recommended that you also install the extensions for your favourite IDE.
- If you are developing materials using **JupyterLab** or **Jupyter Notebooks**, please install [Jupytext](https://jupytext.readthedocs.io/en/latest/install.html).
  - Use the [paired notebook](https://jupytext.readthedocs.io/en/latest/paired-notebooks.html) feature to have synchronised `.ipynb`/`.qmd` files.
    Only `.qmd` files should be pushed to the repository (`.ipynb` files have been added to `.gitignore`).
- Clone the course repository with `git clone`.

You're now ready to start editing the course content.
If you use either *VS Code* or *RStudio*, we've included `*.code-workspace` and `*.Rproj` files that you can use to open your project in those programs, respectively.

## Build the Site

After a fresh clone, you may want to render the website locally first, to check that Quarto is setup correctly.
You can also follow this workflow thereafter, every time you edit the materials.

- Run `quarto render` to build the site.
- The local copy of the site will be saved in the `_site` folder - open the `index.html` file to open the local copy of your site.
  - Note that the `_site` folder is local and not pushed to GitHub (it's been added to `.gitignore`).
    The public site is built automatically by GitHub Actions every time a new push is made.

The website you are reading right now gives an example of how the course website will look like.

## File Organisation

There are three things that you may edit:

- Files in `materials/` - this contains all the markdown/notebook files with the written materials (rendered on the site).
- Files in `data_prep/` - this contains scripts and configuration files needed to prepare data for the workshop, ideally from raw data to the final files used in class.
  See `data_prep/README.md` for details.
- Files in `participant_scripts/` - this contains scripts that are written by hand for the participants to use during the course.
  See [Participant scripts](#participant-scripts) below.
- The `index.md` file - this is the homepage for the course.

You will also likely use `course_files/`, but you should avoid editing those by hand.
They are a copy of the files that will be on the participants' computers during the course, and are generated from the other directories.
See `course_files/README.md` for details.

Other useful directories are `utils/`, which contains helper scripts (e.g. `download_course_files.sh` and `purl_materials.sh`), and `_freeze/`, which holds the cached output of executable documents.

### Course Materials

The materials can be written as plain markdown `.md`, Rmarkdown `.Rmd`, Quarto markdown `.qmd` or Jupyter notebooks `.ipynb`.
As mentioned in [Setup], if you are using Jupyter Notebooks, make sure to use Jupytext to have paired `.ipynb`/`.qmd` files.

The following conventions should be used:

- Please name your files with a two-digit numeric prefix.
  For example `01-first_lesson.md`.
  Use relatively descriptive names for the files (unlike this example!).

- *Always* start your files with a level 1 header, which will render as the title for the chapter.
  For example, the page you are reading starts with `# Course Rendering`.

- Optionally, you can organise your files into sub-directories, if they are all part of a logical section of materials.
  This is up to personal preference.
  For example:
  ```
  course_folder
    |_ materials
          |_ section1
          |    |_ 01-first_lesson_in_section1.md
          |    |_ 02-second_lesson_in_section1.md
          |_ section2
               |_ 01-first_lesson_in_section2.md
               |_ 02-second_lesson_in_section2.md
  ```

- If you want to create slides using Quarto ([documentation](https://quarto.org/docs/presentations/)), please include them in a directory `materials/<optional_section_folder>/slides/`.

### Course Files & Data

When we run a workshop, participants will have all the necessary files for the course on the training computers.
These course files are in a directory called `course_files/`, and paths in the materials should be relative to it (executable documents should use `course_files/` as their working directory).

`course_files/` is a **local copy of our Dropbox folder** and is not tracked in git (only its README is).
Everything in it can be rebuilt from the sources, so don't treat it as the original.
As a rule, **only code and configuration files should be pushed to the repository**; data lives on Dropbox, so anyone can download it from a stable link.

The files flow in different directions depending on what you are doing:

**Getting the files** (everyone, e.g. after a fresh clone):

```
Dropbox  →  course_files/       (bash utils/download_course_files.sh)
```

**Creating or updating the files** (course developers):

```
data_prep/raw  →  data_prep/intermediate  ──┐
materials/  →  utils/purl_materials.sh  ────┼──>  course_files/  ──>  Dropbox
participant_scripts/  →  (copy)  ───────────┘
```

- **Data** is produced by the scripts in `data_prep/` (see `data_prep/README.md` for the suggested structure, dataset provenance and conventions).
- **Generated scripts** may be extracted from the materials with `utils/purl_materials.sh`, which writes them to `course_files/scripts/`.
- **Hand-written scripts** are kept in `participant_scripts/` and copied into `course_files/`.
- Once the materials run correctly with the new files, upload `course_files/` to Dropbox, keeping the same structure and removing outdated files.

Avoid editing files directly in `course_files/` or on Dropbox: change the source (`data_prep/`, `materials/` or `participant_scripts/`) and repeat the process.
Note that `utils/download_course_files.sh` overwrites files with the same name, so do not run it in the middle of an update that you haven't uploaded yet.
See `course_files/README.md` for the full update steps.

#### Participant scripts

In some courses we give participants scripts to use during the live session.
These are either generated from the materials (see above), or written by hand and kept in `participant_scripts/`.

#### Software environment

We recommend using the [Pixi](https://pixi.sh) package manager early on, to facilitate development by yourself and others, and to set up training computers.
Data preparation may need more tools than the course itself, in which case you can use a separate Pixi environment in the same `pixi.toml`/lockfile.

::: {.callout-tip}
## Flexible course file structure

What's given here is our recommended convention but, if you think your course files would benefit from a different file structure, please let us know.

Equally, if you don't need to distribute scripts or data with your course (e.g. if your course is live-coded and data is downloaded from a public URL), then leave these directories empty as they are.
:::

### Homepage

The `index.md` file (at the root of the directory) will become the homepage for the course.
This file can be edited towards the end of the material development, following the instructions given there.
You can see an example on the [homepage](../index.md) of this website.

## Sidebar

The navigation bar on the left is configured from the `materials/_chapters.yml` file.
Here is how the YAML file would look like for the example directory structure shown earlier:

```yml
book:
  chapters:
    - part: "One Section"
      chapters:
        - materials/01-first_chapter_in_section1.md
        - materials/02-second_chapter_in_section1.md
    - part: "Another Section"
      chapters:
        - materials/03-first_chapter_in_section2.md
        - materials/04-second_chapter_in_section2.md
```

## Summary

::: {.callout-tip}
## Key Points

- Course websites are built using [Quarto](https://quarto.org/docs/get-started/).
- The website can be built using the command `quarto render`.
  The website can be previewed from the file `_site/index.html`.
- Materials can be written in markdown-based documents (`.md`, `.Rmd`, `.qmd`) or Python notebooks (`.ipynb`).
  For the latter the Jupytext package should be used to keep synchronised `.qmd` and `.ipynb` files.
- Files for course materials files should be saved in the `materials/` directory and named using a numeric prefix `00-` for friendly ordering in the filesystem.
  - Files can be optionally be organised in sub-directories if they are logically grouped by sections.
- Files to be shared with the participants (scripts and/or data) live in `course_files/`, a local copy of our Dropbox folder that is not tracked in git.
  - Download it with `utils/download_course_files.sh`.
  - Do not edit it by hand: change the sources and re-upload it to Dropbox.
  - Scripts used to prepare course data live in `data_prep/`.
  - Participant scripts written manually live in `participant_scripts/`.
  - Participant scripts may be generated from the materials using `utils/purl_materials.sh`.
- The navigation sidebar can be configured from the `materials/_chapters.yml` file.
:::
