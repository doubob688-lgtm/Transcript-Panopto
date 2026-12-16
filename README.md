# Panopto Transcript

Save a lecture’s English transcript beside its slides with a short Codex request.

> Download the lec 6 transcript.

Open the recording in Codex’s in-app browser and sign in to Panopto first. If several courses are open, include the course name or viewer link. You can also invoke the skill directly.

```text
$panopto-transcript Save the open lecture next to the Lecture 6 PDF.
$panopto-transcript Save the French transcript to my Biology folder.
```

## Install

Ask Codex to install the skill from this repository.

```text
$skill-installer Install https://github.com/doubob688-lgtm/Transcript-Panopto/tree/main/panopto-transcript
```

Alternatively, copy the [panopto-transcript](panopto-transcript) folder into `~/.codex/skills/` (or `$CODEX_HOME/skills/` if configured). Restart Codex to pick up the skill.

## What gets saved

For a slide deck named `Lecture 6 - Cycloaddition.pdf`, the default output in the same directory is `Lecture 6 - Cycloaddition - English Transcript.txt`. An explicit destination takes priority. Without slides, Codex uses the recording title and the course folder or current workspace.

The skill uses Panopto’s built-in transcript download and checks short excerpts to identify the lecture. It keeps the full transcript out of chat, preserves the original export and leaves the browser download in place. Automatic captions can contain errors, especially in technical terms.

## Save an existing download on Windows

From the repository root, run the included PowerShell helper with an existing text export and slide PDF.

```powershell
.\panopto-transcript\scripts\Save-Transcript.ps1 -Source "$HOME\Downloads\captions.txt" -Slides ".\Lecture 6.pdf"
```

Use `-Language French` to label an existing French export. This option only changes the filename. For a custom path, replace `-Slides` with `-Destination ".\Lecture 6.txt"`. The destination directory must exist.

The helper verifies the copy using SHA-256, reuses identical files and stops on a naming conflict. It works locally without browser credentials. Other platforms can use the same skill with native file tools.

If the Captions tab, requested language or download button is missing, check your access and the recording’s available tracks. The skill requires a downloadable transcript.
