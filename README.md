Homebrew Tap for unipaste & clipbridge
======================================
Official Homebrew tap for [`unipaste`](https://github.com/riccivr/unipaste) and [`clipbridge`](https://github.com/riccivr/clipbridge).

Installation
------------
Add this tap:
```sh
brew tap riccivr/tap
```

Install unipaste (CLI rich text converter):
```sh
brew install unipaste
```

Install clipbridge (Universal clipboard daemon):
```sh
brew install clipbridge
```

Running as a background service:
```sh
# Start background clipboard monitoring daemon
brew services start clipbridge

# Stop background daemon
brew services stop clipbridge
```

License
-------
MIT License.
