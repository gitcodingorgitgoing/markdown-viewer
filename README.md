<p align="center"><img src="icon.png" width="120" alt="Markdown viewer icon: a stone magnifying glass with an eye"></p>

# Markdown viewer

[![Buy Me A Coffee](https://img.shields.io/badge/Buy_Me_A_Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://buymeacoffee.com/spiderdum9d) [![Sponsor](https://img.shields.io/badge/Sponsor-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/gitcodingorgitgoing)

**Read your `.md` files the way they look in Obsidian, without opening Obsidian.**

Markdown viewer is a single HTML file. Open it in your browser, drop in your notes, and read them in tabs with an Obsidian theme. No install and no account. It only reads your notes and never changes them.

## Quick start

1. Download `md-viewer.html`: click the file above, then the **Download raw file** button.
2. Open it in your browser.
3. Drop one or more Markdown files on the window, or press **Ctrl+O**.

## What it shows

- Callouts, including foldable ones
- Properties, `#tags`, `[[wikilinks]]` and checkboxes
- Tables, footnotes, highlights and math
- Code blocks with colored syntax
- Pictures from the web, and embedded YouTube videos as clickable previews

## Themes

Pick a theme at the top right, and switch between light and dark with the button beside it. Your choice is remembered.

**Included:** Obsidian default, Minimal, Things, Catppuccin, Dracula, Everforest, Gruvbox, Nord, Rosé Pine and Tokyo Night.

To use another one, choose **Load a theme.css…** at the end of the list, or drop the `.css` file on the window.

## Tabs

- Each note opens in its own tab and keeps its scroll position.
- Close a tab with its ×, or by middle-clicking it.
- With a tab selected, use the left and right arrow keys to switch and **Delete** to close.

## Open notes with a double-click (Windows, optional)

1. Put `md-viewer.html` and `Open in MD Viewer.cmd` in the same folder.
2. Drag a `.md` file onto `Open in MD Viewer.cmd` to open it.
3. To do this with a double-click, right-click a `.md` file, choose **Open with**, then **Choose another app**. Tick **Always use this app**, then browse to `Open in MD Viewer.cmd`. The exact wording depends on your Windows version.

**For a shortcut with the icon:** also download `md-viewer.ico` and `Make Markdown Viewer shortcut.cmd` into that folder, then double-click `Make Markdown Viewer shortcut.cmd`. You can move the new shortcut to your desktop.

Nothing is installed. Windows may warn you about downloaded `.cmd` files. You can open them in Notepad first to see what they do. If you move the folder, make the shortcut again.

## Good to know

- **Links to other notes** are shown but don't open them, because a browser page can't look through your vault. Pictures stored in your vault show only their file name.
- **Refreshing the page closes the notes you opened in it.** The browser remembers your theme, not your notes.
- **Privacy:** your notes are not uploaded anywhere. If a note embeds a picture or YouTube video from the web, your browser downloads that picture or preview. A theme you load yourself may also download fonts or pictures.
- **Temporary copies:** `Open in MD Viewer.cmd` puts a copy of the note in your Windows temp folder (`%TEMP%\md-viewer`) so the browser can show it. Copies older than a day are deleted the next time you open a note this way.

## Credits

Built with [marked](https://github.com/markedjs/marked), [DOMPurify](https://github.com/cure53/DOMPurify), [Prism](https://prismjs.com), [KaTeX](https://katex.org) and [Lucide](https://lucide.dev) icons. The included themes were made by their own authors for Obsidian. Their license texts are inside `md-viewer.html`.

This project is not affiliated with Obsidian.

## License

[MIT](LICENSE) for this project's own code. The included themes and libraries keep their own licenses.
