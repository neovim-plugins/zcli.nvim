# Changelog

### v1.5.5 (2026-12-12)

**Bug fixes**:

- \[PATCH] fix: improve lsp handling and buffer safety (● [d42f50a](https://github.com/neovim-plugins/zcli.nvim/commit/d42f50a); 👬 zdm)

Compare with the previous release: [v1.5.4...v1.5.5](https://github.com/neovim-plugins/zcli.nvim/compare/v1.5.4...v1.5.5)

### v1.5.4 (2026-12-12)

**Bug fixes**:

- \[PATCH] fix: handle invalid buffers in fold updates (● [aea879c](https://github.com/neovim-plugins/zcli.nvim/commit/aea879c); 👬 zdm)

Compare with the previous release: [v1.5.3...v1.5.4](https://github.com/neovim-plugins/zcli.nvim/compare/v1.5.3...v1.5.4)

### v1.5.3 (2026-12-11)

**Bug fixes**:

- \[PATCH] fix: handle missing buffer when setting diagnostics (● [4f310ec](https://github.com/neovim-plugins/zcli.nvim/commit/4f310ec); 👬 zdm)

Compare with the previous release: [v1.5.2...v1.5.3](https://github.com/neovim-plugins/zcli.nvim/compare/v1.5.2...v1.5.3)

### v1.5.2 (2026-10-19)

**Bug fixes:**

- \[PATCH] fix: center cursor after updating folds (● [481f9e5](https://github.com/neovim-plugins/zcli.nvim/commit/481f9e5); 👬 zdm)

Compare with the previous release: [v1.5.1...v1.5.2](https://github.com/neovim-plugins/zcli.nvim/compare/v1.5.1...v1.5.2)

### v1.5.1 (2026-10-18)

**Bug fixes:**

- \[PATCH] fix: guard Tree-sitter parsing during buffer reloads (● [9287919](https://github.com/neovim-plugins/zcli.nvim/commit/9287919); 👬 zdm)

- \[PATCH] fix: parse treesitter synchronously before zx (● [b2101d6](https://github.com/neovim-plugins/zcli.nvim/commit/b2101d6); 👬 zdm)

**Other changes:**

- docs: translate utility comments to English (● [49af105](https://github.com/neovim-plugins/zcli.nvim/commit/49af105); 👬 zdm)

Compare with the previous release: [v1.5.0...v1.5.1](https://github.com/neovim-plugins/zcli.nvim/compare/v1.5.0...v1.5.1)

### v1.5.0 (2026-10-13)

**New features:**

- \[MINOR] feat: add subcommand completion (● [946b4cb](https://github.com/neovim-plugins/zcli.nvim/commit/946b4cb); 👬 zdm)

Compare with the previous release: [v1.4.0...v1.5.0](https://github.com/neovim-plugins/zcli.nvim/compare/v1.4.0...v1.5.0)

### v1.4.0 (2026-10-13)

**New features:**

- \[MINOR] feat: wait for RPC server startup before connecting (● [8be3d0f](https://github.com/neovim-plugins/zcli.nvim/commit/8be3d0f); 👬 zdm)

    Start the server only once, wait for it to become ready, and handle connection failures gracefully.

**Bug fixes:**

- \[PATCH] fix: use zcli executable to start the RPC server (● [1ab6150](https://github.com/neovim-plugins/zcli.nvim/commit/1ab6150); 👬 zdm)

**Other changes:**

- chore: clarify RPC startup messaging (● [5dbd671](https://github.com/neovim-plugins/zcli.nvim/commit/5dbd671); 👬 zdm)

Compare with the previous release: [v1.3.4...v1.4.0](https://github.com/neovim-plugins/zcli.nvim/compare/v1.3.4...v1.4.0)

### v1.3.4 (2026-10-13)

**Bug fixes:**

- \[PATCH] fix: start server with rpc command (● [f95bedf](https://github.com/neovim-plugins/zcli.nvim/commit/f95bedf); 👬 zdm)

Compare with the previous release: [v1.3.3...v1.3.4](https://github.com/neovim-plugins/zcli.nvim/compare/v1.3.3...v1.3.4)

### v1.3.3 (2026-09-21)

**Code refactoring:**

- \[PATCH] refactor: localize helper functions and module state (● [65d4ac3](https://github.com/neovim-plugins/zcli.nvim/commit/65d4ac3); 👬 zdm)

    Convert helper functions in `lua/zcli/utils.lua` from global to local definitions
    and move the `M` table assignment in `lua/zcli/commands.lua` to a later point
    so the module exports remain scoped without changing behavior.

Compare with the previous release: [v1.3.2...v1.3.3](https://github.com/neovim-plugins/zcli.nvim/compare/v1.3.2...v1.3.3)

### v1.3.2 (2026-09-19)

**Bug fixes:**

- \[PATCH] fix: fix folds updater (● [5ef8933](https://github.com/neovim-plugins/zcli.nvim/commit/5ef8933); 👬 zdm)

Compare with the previous release: [v1.3.1...v1.3.2](https://github.com/neovim-plugins/zcli.nvim/compare/v1.3.1...v1.3.2)

### v1.3.1 (2026-09-19)

**Bug fixes:**

- \[PATCH] fix: adjust fold refresh behavior (● [40e9d09](https://github.com/neovim-plugins/zcli.nvim/commit/40e9d09); 👬 zdm)

    Remove the stale fold update flag and simplify treesitter-based fold refresh to use the direct `zv` command.

- \[PATCH] fix: disable folds update (● [a224e27](https://github.com/neovim-plugins/zcli.nvim/commit/a224e27); 👬 zdm)

Compare with the previous release: [v1.3.0...v1.3.1](https://github.com/neovim-plugins/zcli.nvim/compare/v1.3.0...v1.3.1)

### v1.3.0 (2026-08-18)

**New features:**

- \[MINOR] feat: add markdown mime type (● [a41354d](https://github.com/neovim-plugins/zcli.nvim/commit/a41354d); 👬 zdm)

Compare with the previous release: [v1.2.2...v1.3.0](https://github.com/neovim-plugins/zcli.nvim/compare/v1.2.2...v1.3.0)

### v1.2.2 (2026-08-04)

**Other changes:**

- build: rename package to zcli (● [50f1a6f](https://github.com/neovim-plugins/zcli.nvim/commit/50f1a6f); 👬 zdm)

- chore: rename ccli to zcli (● [28b08e5](https://github.com/neovim-plugins/zcli.nvim/commit/28b08e5), [9cee79f](https://github.com/neovim-plugins/zcli.nvim/commit/9cee79f), [20eab3d](https://github.com/neovim-plugins/zcli.nvim/commit/20eab3d); 👬 zdm)

- chore(metadata): update package metadata (● [dd00dc3](https://github.com/neovim-plugins/zcli.nvim/commit/dd00dc3); 👬 zdm)

Compare with the previous release: [v1.2.1...v1.2.2](https://github.com/neovim-plugins/zcli.nvim/compare/v1.2.1...v1.2.2)

### v1.2.1 (2026-08-02)

**Bug fixes:**

- \[PATCH] fix: change rpc namespace to ccli (● [280278e](https://github.com/neovim-plugins/ccli.nvim/commit/280278e); 👬 zdm)

Compare with the previous release: [v1.2.0...v1.2.1](https://github.com/neovim-plugins/ccli.nvim/compare/v1.2.0...v1.2.1)

### v1.2.0 (2026-08-02)

**New features:**

- \[MINOR] feat: rename package to ccli.nvim (● [c1e70c3](https://github.com/neovim-plugins/ccli.nvim/commit/c1e70c3); 👬 zdm)

**Other changes:**

- docs: update (● [7a3fe69](https://github.com/neovim-plugins/ccli.nvim/commit/7a3fe69); 👬 zdm)

Compare with the previous release: [v1.1.14...v1.2.0](https://github.com/neovim-plugins/ccli.nvim/compare/v1.1.14...v1.2.0)

### v1.1.14 (2026-08-01)

**Other changes:**

- chore: rename softvisio to corejslib (● [7206ad5](https://github.com/neovim-plugins/corejslib.nvim/commit/7206ad5); 👬 zdm)

Compare with the previous release: [v1.1.13...v1.1.14](https://github.com/neovim-plugins/corejslib.nvim/compare/v1.1.13...v1.1.14)

### v1.1.13 (2026-05-18)

**Other changes:**

- chore(metadata): update package metadata (● [f5a2ffe](https://github.com/neovim-plugins/softvisio.nvim/commit/f5a2ffe); 👬 zdm)

Compare with the previous release: [v1.1.12...v1.1.13](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.12...v1.1.13)

### v1.1.12 (2026-05-14)

**Other changes:**

- docs: update (● [f37db01](https://github.com/neovim-plugins/softvisio.nvim/commit/f37db01); 👬 zdm)

Compare with the previous release: [v1.1.11...v1.1.12](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.11...v1.1.12)

### v1.1.11 (2026-05-14)

**Other changes:**

- docs: update (● [43ec942](https://github.com/neovim-plugins/softvisio.nvim/commit/43ec942); 👬 zdm)

Compare with the previous release: [v1.1.10...v1.1.11](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.10...v1.1.11)

### v1.1.10 (2026-05-07)

**Code refactoring:**

- \[PATCH] refactor: rename cli.config.yaml to scli.config.yaml (● [17595ff](https://github.com/neovim-plugins/softvisio.nvim/commit/17595ff); 👬 zdm)

Compare with the previous release: [v1.1.9...v1.1.10](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.9...v1.1.10)

### v1.1.9 (2026-05-07)

**Code refactoring:**

- \[PATCH] refactor: rename softvisio-cli to scli (● [42bb0bb](https://github.com/neovim-plugins/softvisio.nvim/commit/42bb0bb); 👬 zdm)

Compare with the previous release: [v1.1.8...v1.1.9](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.8...v1.1.9)

### v1.1.8 (2026-05-01)

**Bug fixes:**

- \[PATCH] fix: fix method call (● [0b60261](https://github.com/neovim-plugins/softvisio.nvim/commit/0b60261); 👬 zdm)

Compare with the previous release: [v1.1.7...v1.1.8](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.7...v1.1.8)

### v1.1.7 (2026-04-30)

**Bug fixes:**

- \[PATCH] fix: update deprecated api (● [3634009](https://github.com/neovim-plugins/softvisio.nvim/commit/3634009); 👬 zdm)

Compare with the previous release: [v1.1.6...v1.1.7](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.6...v1.1.7)

### v1.1.6 (2026-04-20)

**Other changes:**

- chore: rename package (● [33f6432](https://github.com/neovim-plugins/softvisio.nvim/commit/33f6432), [f23290b](https://github.com/neovim-plugins/softvisio.nvim/commit/f23290b); 👬 zdm)

- chore(metadata): update package metadata (● [64c7fb8](https://github.com/neovim-plugins/softvisio.nvim/commit/64c7fb8); 👬 zdm)

Compare with the previous release: [v1.1.5...v1.1.6](https://github.com/neovim-plugins/softvisio.nvim/compare/v1.1.5...v1.1.6)

### v1.1.5 (2026-04-20)

**Code refactoring:**

- \[PATCH] refactor: update .editorconfig (● [6bb10b0](https://github.com/softvisio/softvisio.nvim/commit/6bb10b0); 👬 zdm)

Compare with the previous release: [v1.1.4...v1.1.5](https://github.com/softvisio/softvisio.nvim/compare/v1.1.4...v1.1.5)

### v1.1.4 (2026-04-05)

**Bug fixes:**

- \[PATCH] fix: fix folds update (● [8445d55](https://github.com/softvisio/softvisio.nvim/commit/8445d55), [126ba26](https://github.com/softvisio/softvisio.nvim/commit/126ba26), [4d085f5](https://github.com/softvisio/softvisio.nvim/commit/4d085f5); 👬 zdm)

Compare with the previous release: [v1.1.3](https://github.com/softvisio/softvisio.nvim/compare/v1.1.3...v1.1.4)

### v1.1.3 (2026-04-03)

**Bug fixes:**

- \[PATCH] fix: fix treesitter folds (● [be4a9a9](https://github.com/softvisio/softvisio.nvim/commit/be4a9a9); 👬 zdm)

Compare with the previous release: [v1.1.2](https://github.com/softvisio/softvisio.nvim/compare/v1.1.2...v1.1.3)

### v1.1.2 (2026-04-03)

**Bug fixes:**

- \[PATCH] fix: fix treesitter folds (● [dfa0724](https://github.com/softvisio/softvisio.nvim/commit/dfa0724), [b4b1f1f](https://github.com/softvisio/softvisio.nvim/commit/b4b1f1f), [2b7b92b](https://github.com/softvisio/softvisio.nvim/commit/2b7b92b), [07697aa](https://github.com/softvisio/softvisio.nvim/commit/07697aa); 👬 zdm)

Compare with the previous release: [v1.1.1](https://github.com/softvisio/softvisio.nvim/compare/v1.1.1...v1.1.2)

### v1.1.1 (2026-04-03)

**Bug fixes:**

- \[PATCH] fix: fix nil values in diagnostic (● [169b1a5](https://github.com/softvisio/softvisio.nvim/commit/169b1a5); 👬 zdm)

- \[PATCH] fix: fix update folds (● [5202320](https://github.com/softvisio/softvisio.nvim/commit/5202320); 👬 zdm)

Compare with the previous release: [v1.1.0](https://github.com/softvisio/softvisio.nvim/compare/v1.1.0...v1.1.1)

### v1.1.0 (2026-03-30)

**New features:**

- \[MINOR] feat: migrate to nvim 0.12.0 (● [f0589d7](https://github.com/softvisio/softvisio.nvim/commit/f0589d7), [d2c2a85](https://github.com/softvisio/softvisio.nvim/commit/d2c2a85); 👬 zdm)

Compare with the previous release: [v1.0.1](https://github.com/softvisio/softvisio.nvim/compare/v1.0.1...v1.1.0)

### v1.0.1 (2026-01-29)

No changes since the previous release.

Compare with the previous release: [v1.0.0](https://github.com/softvisio/softvisio.nvim/compare/v1.0.0...v1.0.1)

### v1.0.0 (2026-01-05)

**Migration notes:**

See the list of the breaking changes below for details.

**Breaking changes:**

- \[MAJOR] feat!: create public release (● [a91fec9](https://github.com/softvisio/softvisio.nvim/commit/a91fec9); 👬 zdm)

**Other changes:**

- chore: fix package name (● [f1c2b33](https://github.com/softvisio/softvisio.nvim/commit/f1c2b33); 👬 zdm)

Compare with the previous release: [v0.1.0](https://github.com/softvisio/softvisio.nvim/compare/v0.1.0...v1.0.0)

### v0.1.0 (2026-01-01)

**New features:**

- \[MINOR] feat: use notifications (● [7603b2b](https://github.com/softvisio/softvisio.nvim/commit/7603b2b), [171ab63](https://github.com/softvisio/softvisio.nvim/commit/171ab63); 👬 zdm)

**Bug fixes:**

- \[PATCH] fix: exit insert mode (● [92c7618](https://github.com/softvisio/softvisio.nvim/commit/92c7618); 👬 zdm)

- \[PATCH] fix: fix editorconfig (● [18ac7a8](https://github.com/softvisio/softvisio.nvim/commit/18ac7a8); 👬 zdm)

- \[PATCH] fix: update npmrc (● [d01d236](https://github.com/softvisio/softvisio.nvim/commit/d01d236); 👬 zdm)

**Other changes:**

- chore: check telescope command (● [af23ec3](https://github.com/softvisio/softvisio.nvim/commit/af23ec3); 👬 zdm)

- chore: configure telescope diagnostics (● [658f06c](https://github.com/softvisio/softvisio.nvim/commit/658f06c); 👬 zdm)

- chore: fix notifications (● [0a0280d](https://github.com/softvisio/softvisio.nvim/commit/0a0280d), [1e67104](https://github.com/softvisio/softvisio.nvim/commit/1e67104), [01d629c](https://github.com/softvisio/softvisio.nvim/commit/01d629c), [6725ce9](https://github.com/softvisio/softvisio.nvim/commit/6725ce9), [c874f2e](https://github.com/softvisio/softvisio.nvim/commit/c874f2e), [5954a62](https://github.com/softvisio/softvisio.nvim/commit/5954a62), [2f473c8](https://github.com/softvisio/softvisio.nvim/commit/2f473c8); 👬 zdm)

- chore: fix syntax (● [3681e8a](https://github.com/softvisio/softvisio.nvim/commit/3681e8a); 👬 zdm)

- chore: fix trouble focus (● [e303a6f](https://github.com/softvisio/softvisio.nvim/commit/e303a6f), [b15d326](https://github.com/softvisio/softvisio.nvim/commit/b15d326), [661d158](https://github.com/softvisio/softvisio.nvim/commit/661d158), [bb86339](https://github.com/softvisio/softvisio.nvim/commit/bb86339); 👬 zdm)

- chore: fix trouble usage (● [9d3c287](https://github.com/softvisio/softvisio.nvim/commit/9d3c287), [11ce8e4](https://github.com/softvisio/softvisio.nvim/commit/11ce8e4); 👬 zdm)

- chore: ignore man type (● [33378c1](https://github.com/softvisio/softvisio.nvim/commit/33378c1); 👬 zdm)

- chore: init (● [1974a24](https://github.com/softvisio/softvisio.nvim/commit/1974a24), [c553032](https://github.com/softvisio/softvisio.nvim/commit/c553032), [45aac6c](https://github.com/softvisio/softvisio.nvim/commit/45aac6c), [89e81dd](https://github.com/softvisio/softvisio.nvim/commit/89e81dd), [2398781](https://github.com/softvisio/softvisio.nvim/commit/2398781), [1a7f31c](https://github.com/softvisio/softvisio.nvim/commit/1a7f31c), [e579cd5](https://github.com/softvisio/softvisio.nvim/commit/e579cd5), [c2227ff](https://github.com/softvisio/softvisio.nvim/commit/c2227ff), [b749163](https://github.com/softvisio/softvisio.nvim/commit/b749163), [6278a16](https://github.com/softvisio/softvisio.nvim/commit/6278a16), [fa9b2ff](https://github.com/softvisio/softvisio.nvim/commit/fa9b2ff), [2f17d67](https://github.com/softvisio/softvisio.nvim/commit/2f17d67), [7f0a050](https://github.com/softvisio/softvisio.nvim/commit/7f0a050), [c6af31e](https://github.com/softvisio/softvisio.nvim/commit/c6af31e), [91fe1e6](https://github.com/softvisio/softvisio.nvim/commit/91fe1e6), [5eeff10](https://github.com/softvisio/softvisio.nvim/commit/5eeff10), [5026772](https://github.com/softvisio/softvisio.nvim/commit/5026772), [babf0a7](https://github.com/softvisio/softvisio.nvim/commit/babf0a7), [b3110b8](https://github.com/softvisio/softvisio.nvim/commit/b3110b8), [c9b2862](https://github.com/softvisio/softvisio.nvim/commit/c9b2862), [3270cfe](https://github.com/softvisio/softvisio.nvim/commit/3270cfe), [db6a2c0](https://github.com/softvisio/softvisio.nvim/commit/db6a2c0), [2ce8c91](https://github.com/softvisio/softvisio.nvim/commit/2ce8c91), [4e81260](https://github.com/softvisio/softvisio.nvim/commit/4e81260), [689d22f](https://github.com/softvisio/softvisio.nvim/commit/689d22f), [bd9ef3b](https://github.com/softvisio/softvisio.nvim/commit/bd9ef3b), [2ac44a5](https://github.com/softvisio/softvisio.nvim/commit/2ac44a5), [ca02a14](https://github.com/softvisio/softvisio.nvim/commit/ca02a14), [dda2912](https://github.com/softvisio/softvisio.nvim/commit/dda2912), [f0b489c](https://github.com/softvisio/softvisio.nvim/commit/f0b489c), [317f7a9](https://github.com/softvisio/softvisio.nvim/commit/317f7a9), [45a0a90](https://github.com/softvisio/softvisio.nvim/commit/45a0a90), [7c2fbcd](https://github.com/softvisio/softvisio.nvim/commit/7c2fbcd), [d635e42](https://github.com/softvisio/softvisio.nvim/commit/d635e42), [20be199](https://github.com/softvisio/softvisio.nvim/commit/20be199), [48ef3c8](https://github.com/softvisio/softvisio.nvim/commit/48ef3c8), [a49f7dd](https://github.com/softvisio/softvisio.nvim/commit/a49f7dd), [15c434e](https://github.com/softvisio/softvisio.nvim/commit/15c434e); 👬 zdm)

- chore: lint (● [afbbeef](https://github.com/softvisio/softvisio.nvim/commit/afbbeef); 👬 zdm)

- chore: move to softvisio namespace (● [9ba2031](https://github.com/softvisio/softvisio.nvim/commit/9ba2031); 👬 zdm)

- chore: remove notify (● [bd4b338](https://github.com/softvisio/softvisio.nvim/commit/bd4b338); 👬 zdm)

- chore: remove package version (● [7b9e41a](https://github.com/softvisio/softvisio.nvim/commit/7b9e41a); 👬 zdm)

- chore: replace trouble with telescope (● [52f8c63](https://github.com/softvisio/softvisio.nvim/commit/52f8c63); 👬 zdm)

- chore: update api (● [825f07f](https://github.com/softvisio/softvisio.nvim/commit/825f07f), [155f920](https://github.com/softvisio/softvisio.nvim/commit/155f920); 👬 zdm)

- chore: update cli config (● [cb4f2ef](https://github.com/softvisio/softvisio.nvim/commit/cb4f2ef); 👬 zdm)

- chore: update description (● [082cf86](https://github.com/softvisio/softvisio.nvim/commit/082cf86); 👬 zdm)

- chore: update lsp (● [5664c08](https://github.com/softvisio/softvisio.nvim/commit/5664c08), [5a4593c](https://github.com/softvisio/softvisio.nvim/commit/5a4593c), [bfa57a2](https://github.com/softvisio/softvisio.nvim/commit/bfa57a2); 👬 zdm)

- chore: update nvim (● [d21378c](https://github.com/softvisio/softvisio.nvim/commit/d21378c), [4e8c8a7](https://github.com/softvisio/softvisio.nvim/commit/4e8c8a7); 👬 zdm)

- chore: update package metadata (● [825c05f](https://github.com/softvisio/softvisio.nvim/commit/825c05f), [9dc3fe4](https://github.com/softvisio/softvisio.nvim/commit/9dc3fe4); 👬 zdm)

- docs: update readme (● [cbf1c5b](https://github.com/softvisio/softvisio.nvim/commit/cbf1c5b), [ebaa399](https://github.com/softvisio/softvisio.nvim/commit/ebaa399); 👬 zdm)
