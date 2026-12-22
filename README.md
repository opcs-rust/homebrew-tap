# opcs-rust Homebrew tap

Install the `opcs` command from
[opcs-rust](https://github.com/opcs-rust/opcs-rust):

```sh
brew install opcs-rust/tap/opcs
```

Or tap once, then use the short name:

```sh
brew tap opcs-rust/tap
brew trust --formula opcs-rust/tap/opcs
brew install opcs
```

Upgrade with `brew upgrade opcs`.

Then, for example:

```sh
opcs parse H22.9
opcs check Z94.2 M10.4
opcs fake --count 3 --seed 42   # synthetic episodes
```

The formula installs the prebuilt binary from the matching
[release](https://github.com/opcs-rust/opcs-rust/releases). To release a new
version, push its tag to opcs-rust, then change `version`, each `url`, and each
`sha256` in [`Formula/opcs.rb`](Formula/opcs.rb) to match its `SHA256SUMS`.

opcs-rust is independent work, not affiliated with or endorsed by NHS
England, and ships no OPCS-4 classification content.
