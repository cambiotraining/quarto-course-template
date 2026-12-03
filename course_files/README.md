# The `course_files` directory

This directory holds the files that participants use during the course: data, precomputed results, and scripts.
It is a **local copy of our Dropbox folder** and is not tracked in git (only this README is).
Everything in it can be rebuilt from the sources listed below, so don't treat it as the original.

See [`../data_prep/README.md`](../data_prep/README.md) for how the data is produced.

## Getting the files

From the root of the repository:

```bash
bash utils/download_course_files.sh
```

This downloads the files from Dropbox into `course_files/`.
Run it again at any time to get the latest version.
It overwrites files with the same name, so don't run it in the middle of an update you haven't uploaded yet.

The materials run with `course_files/` as the working directory, so paths in the code (e.g. `data/sample1.rds`) match what participants see on their own computers.

## Updating the files (course developers)

1. **Start from a consistent copy.** If you only want to update part of the folder (e.g. just the scripts), run `bash utils/download_course_files.sh` first, so the parts you aren't touching match Dropbox.
   If you are rebuilding everything, you can skip this.
2. **Rebuild what changed.**
   - Data: run the relevant scripts in `data_prep/`.
   - Generated scripts: `bash utils/purl_materials.sh`
   - Hand-written scripts: `cp -R participant_scripts/. course_files/` (if you deleted or renamed scripts, remove the old copies from `course_files/` first, because `cp` won't do that for you)
3. **Check that the materials still run** with the new files.
4. **Upload to Dropbox**, ensuring the Dropbox folder has the same structure as `course_files/`.
   Remove outdated files there too.

Avoid editing files directly in `course_files/` or on Dropbox: change the source (`data_prep/`, `materials/` or `participant_scripts/`) and repeat the steps above.
