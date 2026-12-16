---
name: panopto-transcript
description: Save a Panopto lecture transcript as a local text file. Use for Panopto transcript or caption downloads, including follow-ups like “download lec 6” in an ongoing transcript workflow.
---

Default to English and the matching course folder unless directed otherwise. Keep the original text.

1. Reuse the signed-in viewer. For Codex's in-app browser, start with `cua.listTabs({browser:'iab'})` and use the matching browser's `tabs.get(id)` to avoid dumping the full caption tree. Prefer the requested URL or current viewer. Confirm the lecture against the slide title, topic, or introduction. Dates alone can include workshops. Filter snapshots in memory and print only a few matching lines. Resolve genuine ambiguity before saving.
2. Open Captions (字幕) if needed. Check the language, select the requested track if available, and locate Download transcript (下载转录稿). If unavailable, report the missing control or access issue. Use the browser's download event, never guess a file from Downloads. With `p = tab.playwright` and the observed button label:

   ```js
   const [file] = await Promise.all([
     p.waitForEvent('download'),
     p.getByRole('button', {name: /Download transcript|下载转录稿/i}).click()
   ])
   nodeRepl.write(await file.path())
   ```

3. Check the exported language from the filename or a short sample. On Windows run the bundled `scripts/Save-Transcript.ps1` with `-Source <download path> -Slides <matching PDF path>`. It derives the name and folder. Use `-Language` for another language or replace `-Slides` with `-Destination <full txt path>` for a custom name or absent slides. Follow existing course naming. If no course folder is evident, use the workspace and recording title. On other platforms copy without overwriting and compare SHA-256 hashes.
4. Link the verified file. Reuse identical files. If contents differ, preserve both with a distinct name. Keep transcript text out of the response unless requested.
