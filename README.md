<img src="banner.svg" alt="Canondorf's Free High Quality MP4 to GIF" width="100%">

# Canondorf's Free High Quality MP4 to GIF

Drag a video onto a file. A really good GIF shows up next to it. That's the whole tool.

No install. No command line. No account. No watermark. No uploading your video to some
website that hands it back looking like mush. It all runs on your own PC, offline.

## Get it

**[Download the latest release](../../releases/latest)** (about 88 MB)

1. Unzip the whole folder somewhere you will find it again. Desktop is fine.
2. Drag a video onto **Video to GIF.bat**.
3. The GIF appears in the same file that the source video was dragged from. If it was from your desktop, it'll show up on your desktop.

You can drag a bunch of videos on at once and it will do all of them.

Unzip the **whole folder**, not just the .bat file. The .bat needs the `tools` folder
sitting next to it.

If you like to check these things, the zip is
`B7EE2F0DFF2AB8B85A130C0669FB0D3C070A41144AC390CC27E88114B29417CD` (SHA256).

### "Windows protected your PC"

You will probably see that the first time. It is SmartScreen being careful about a .bat
file it has never seen before, not a virus warning. Click **More info**, then **Run
anyway**.

Both .bat files are about 70 lines of plain text. Right click, Edit, and you can read
exactly what they do before you run anything.

## The two versions

| | Video to GIF.bat | Video to GIF (HQ).bat |
|---|---|---|
| Frame rate | 15 fps | 30 fps |
| Max width | 640 px | 1000 px |
| Quality | default | maxed out (`-Q 100 --extra`) |
| Good for | sharing, chat, Discord | short clips you want to look great |
| File size | reasonable | big. Sometimes very big. |

HQ saves as `yourvideo HQ.gif`, so it will not overwrite the normal one. You can run both
and keep whichever you like.

Neither version ever upscales. A small video stays its own size.

## Making the GIF smaller

Open either .bat in Notepad. Near the top:

```bat
set "FPS=15"
set "WIDTH=640"
```

`WIDTH` is the big lever. Going from 640 to 480 cuts the file size a lot. `FPS` helps too,
and 10 fps looks fine for plenty of clips. Save the file, drag your video on again.

## Why the GIFs look good

Most converters squash every frame of your video through one shared 256 color palette, and
that is where the ugly banding and the dirty gradients come from.

This uses **gifski**, which picks a fresh palette for every single frame and dithers
between them. Same file size, much better picture. It is the same engine behind the Gifski
app, just the free command line build.

**ffmpeg** does the first half of the job, pulling clean frames out of your video with
lanczos scaling so nothing goes soft on the way down.

## What is actually in the zip

```
Video to GIF.bat        the normal one
Video to GIF (HQ).bat   the fancy one
READ ME FIRST.txt       the short version of this page
LICENSES.txt            who made what
tools\ffmpeg.exe        pulls frames out of the video
tools\gifski.exe        turns those frames into the GIF
```

Nothing installs, nothing runs in the background, nothing touches your registry. Delete the
folder and it is completely gone.

## Works with

Any video ffmpeg can read, which is basically everything. MP4, MOV, MKV, AVI, WebM, WMV,
GIF, phone recordings, OBS captures, screen recordings.

Windows 10 and 11, 64 bit.

## Licenses

This is free and it stays free. The two .bat scripts are MIT, do whatever you want with
them. See [LICENSE](LICENSE).

The bundled tools are open source and included unmodified:

| Tool | Version | License | Source |
|---|---|---|---|
| ffmpeg | 8.1.2 full build by Gyan Doshi | GPL v3 | [FFmpeg](https://github.com/FFmpeg/FFmpeg), [build](https://www.gyan.dev/ffmpeg/builds/) |
| gifski | 1.32.0 | AGPL v3 | [gifski](https://github.com/ImageOptim/gifski) |

The exact ffmpeg build in the zip identifies itself as
`ffmpeg version 8.1.2-full_build-www.gyan.dev`, built with `--enable-gpl --enable-version3`.
Run `tools\ffmpeg.exe -version` for the full configuration line.

One thing worth knowing: gifski is free for personal and non commercial use. If you are
using it inside a for profit product, gifski asks you to buy a commercial license from
them. That is between you and them, and it does not affect anyone using this to make GIFs
of their game, their cat, or their stream.
