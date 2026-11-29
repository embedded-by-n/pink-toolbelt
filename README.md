```
  ████████╗ ██████╗  ██████╗ ██╗     ██████╗ ███████╗██╗     ████████╗
  ╚══██╔══╝██╔═══██╗██╔═══██╗██║     ██╔══██╗██╔════╝██║     ╚══██╔══╝
     ██║   ██║   ██║██║   ██║██║     ██████╔╝█████╗  ██║        ██║   
     ██║   ██║   ██║██║   ██║██║     ██╔══██╗██╔══╝  ██║        ██║   
     ██║   ╚██████╔╝╚██████╔╝███████╗██████╔╝███████╗███████╗   ██║   
     ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝╚═════╝ ╚══════╝╚══════╝   ╚═╝   
      small programs, all pink. no tokens.
      by embedded-by-n
```

# the pink toolbelt ♥

**Autonomie. Agentivité. Dignité. Vie privée. Réparabilité. Structure. Amour.**  
*autonomy, agency, dignity, privacy, repairability, structure, love*

Small terminal programs by **embedded-by-n**. They do the counting, copying, checking and playing, so nothing heavier has to. Every tool is pink, has an old skool man page, and the ones you start yourself greet you with a banner.

## The tools

```
  ── ♥ SOUND AND FOCUS ♥ ──
    focus | stop | louder | quieter | vol 40 | save
                                         Brain.fm, sound only, gentle volume, your preset
    focus pause | next | matrix [pink] [live]
                                         pause, skip, music with the rain
    matrix [green|pink|purple] [live]    digital rain; live = see the work happening (q to leave)
    audio-check                          headphones in music mode, laptop mic in use, volume kept
    say-it [file]                        talk, press Enter: your words saved word for word

  ── ♥ GRANTS ♥ ──
    grant-next [n]                       the grants closing soonest you can go for, with what 
                                         each needs
    what-it-needs                        a new table of what every grant needs
    library-check                        every library passage: word count, still matches its 
                                         source?
    doc-ready <file> [--words N] [--grant #]
                                         long dashes, wearable, word limit, the grant's AI rule
    grant-pack <#> | status | verify <#> an application pack: the questions, documents and YOUR 
                                         words, only for checked grants

  ── ♥ WRITING AND DOCUMENTS ♥ ──
    wordcount <file> [--pages 10] [--words 2000]
                                         words and pages against a limit
    linkcheck <file>                     does every link in a document go somewhere
    spiral turn <file> why | show | diff | rebuild
                                         a document kept as turns: only what changed, and why
    piewheel | cell <row> <col> | openings
                                         the pie-wheel grid: counts, pieces, and the openings
    collate | collate counts             all my words, whole, by day, with counts (laptop only)
    showpic <picture> "question"         a picture in the corner of your screen, with a box to 
                                         answer

  ── ♥ CHATS AND PARTS ♥ ──
    tally | tally yesterday              tokens used by each chat and its parts, by model
    chats | chats 72                     which chats there are, how big, and when each last moved
    handover save | note                 save this chat; the newest hand-over note (/handover, 
                                         then /clear)
    roundabout status | leave            who is in the browser, and who is waiting
    fandalf status | seal | close | log  the guard on Fable. YOU SHALL NOT PASS!
    next-item "text"                     adds to open-items.md with the next number

  ── ♥ LAPTOP AND TOOL-MAKING ♥ ──
    update-all                           system packages AND flatpak apps, then the audio check
    pinkbanner "WORD" [line]             big pink letters
    man <tool> | make-manpages           the old skool manual for any tool; rebuild them all
    seecode <tool>                       open a tool's code in a window, coloured, with line 
                                         numbers
    toolbelt | ideas | add "idea" | built "name"
                                         this list, and the ideas to build next
   (words about other people; laptop only)
```

Highlights:
- **focus**: focus music from YouTube with no browser (mpv + yt-dlp), gentle volume steps, and `focus matrix pink` for the digital rain.
- **matrix**: digital rain in the terminal, written from scratch in Python curses. Green, pink or purple.
- **say-it**: talk, press Enter, and your words are saved word for word (Whisper, offline). The audio is deleted.
- **audio-check**: keeps Bluetooth headphones in music mode and the laptop mic in use, so nothing changes in your ears.
- **fandalf**: "YOU SHALL NOT PASS!" A guard that blocks an expensive AI model unless you open the gate with your passphrase (only a salted scrypt hash is kept).
- **pinkbanner**: big pink letters for any word.

## Install

```sh
sh install.sh --dry-run   # see what it would do
sh install.sh             # install (anything already there is kept as .before-toolbelt)
toolbelt                  # see everything
focus --help              # every tool has a short help page
man focus                 # and an old skool manual
```

## Tests

```sh
sh tests/run.sh
```

Checks every tool without letting it change anything: valid code, a working `--help`, help pages that fit 80 columns, and no personal names.

Made on Arch Linux (CachyOS) with PipeWire and the niri window manager. Some tools expect things from that setup:
- **focus**: `mpv` and `yt-dlp`
- **say-it**: Whisper in `~/whisper-env`
- **showpic**: Quickshell
- **library-check**: `pdftotext`

Paths point at my own folders, so change them to yours.

## Use at your own risk

These tools are shared as they are, with no promises. They were made for one laptop. Read a script before you run it. Whatever happens when you use them is your own responsibility, not mine. See [LICENSE](LICENSE) (MIT).

## Author

embedded-by-n
