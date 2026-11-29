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

# the pink toolbelt

Small terminal programs by **embedded-by-n**. They do the counting, copying, checking and playing, so nothing heavier has to. Every tool is pink, has an old skool man page, and the ones you start yourself greet you with a banner.

## The tools

```
  fandalf status | seal <part> <minutes> what for | close | log     the guard on Fable. YOU SHALL NOT PASS!
  roundabout status | leave              who is in the browser, and who is waiting
  collate | collate counts               all my words, whole, by day, with counts (laptop only)
  spiral turn <file> why | show | diff | rebuild      a document kept as turns: only what changed, and why
  piewheel | piewheel cell <row> <col> | openings     the pie-wheel grid: counts, pieces, and the openings
  wordcount <file> [--pages 10] [--words 2000]        words and pages against a limit
  linkcheck <file>                       does every link in a document go somewhere
  tally | tally yesterday                tokens used by each chat and its parts, by model
  chats | chats 72                       which chats there are, how big, and when each last moved
  handover save | note                   save this chat; the newest hand-over note
                                         (the routine: type /handover, then /clear)
  showpic <picture> "question"          a picture in the corner of your screen, with a box to type your answer
  update-all                             system packages AND flatpak apps, then the audio check
  audio-check                            headphones in music mode, laptop mic in use, volume kept
  focus | stop | louder | quieter | vol 40 | pause | next | matrix [pink]   Brain.fm, sound only; matrix = the rain full screen
  matrix [green|pink|purple]             digital rain in the terminal (q or Esc to leave)
  say-it [file]                          talk, press Enter: your words saved word for word (summer list by default)
  next-item "text"                     adds to open-items.md with the next number
  what-it-needs                          a new table of what every grant needs, from the 183 requirements files
  library-check                          every grant library passage: word count, still matches its source?
  man <tool>                             the old skool manual for any tool here (make-manpages rebuilds them)
  pinkbanner "WORD" [line]               big pink letters
  toolbelt                               this list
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
cp bin/* ~/.local/bin/
mkdir -p ~/.local/share/man/man1 && cp man/man1/*.1 ~/.local/share/man/man1/
toolbelt          # see everything
man focus         # the manuals
```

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
