# HolyPHP Packages

Official non-bundled registry packages for [HolyPHP](https://github.com/Elifoxcoder/holyphp) (`hphp.ch`).

The 10 bundled core libraries (`async`, `cli`, `dotenv`, `html`, `http`, `ide`, `mail`, `testing`, `thread`, `websocket`) ship inside the main `holyphp` repository and compiler binary. All **53** additional registry packages live here.

## Usage

Install from the public HolyPHP registry:

```bash
hphp pkg install <name>
```

Or use a local checkout directly via `HPHP_PATH`:

```bash
HPHP_PATH=/path/to/holyphp-packages/packages hphp run app.hphp
```

## Testing

Check, build, and smoke-run every package with HolyPHP 3.0.0:

```bash
HPHP=../holyphp/hphp bash scripts/test-all.sh
```

Current status on HolyPHP 3.0.0: **52 / 53 passing** (`check` + `build` + `run`).
`holyui` passes `check`, and currently awaits native GUI window/widget builtins (`hpbi_ui_*`) in the pure-HolyPHP runtime.

## Packages (53)

`ansi`, `base32`, `bitset`, `bloom`, `checksum`, `cipher`, `cliargs`, `collections`, `color`, `cron`, `csv`, `datetime`, `di`, `diff`, `envfile`, `event`, `format`, `fsm`, `fuzzy`, `glob`, `graph`, `heap`, `holyui`, `ini`, `jwt`, `lexer`, `logger`, `lru`, `markdown`, `mathx`, `password`, `plural`, `ratelimit`, `retry`, `ringbuffer`, `router`, `sanitize`, `semver`, `set`, `stats`, `str`, `table`, `template`, `test`, `toml`, `totp`, `trie`, `url`, `uuid`, `validate`, `webstream`, `xml`, `yaml`.

## License

[MIT](LICENSE)
