# explorer-open

Open Windows Explorer from WSL. Files are **selected in their folder**, ready to drag and drop, move or copy.
Works as a plain command and as a [Claude Code](https://code.claude.com/) skill.

[日本語](#日本語)

| Command | What it does |
|---|---|
| `explorer-open` | Opens the current directory |
| `explorer-open DIR` | Opens `DIR` |
| `explorer-open FILE` | Opens the parent folder with `FILE` selected |

## Install

```bash
git clone https://github.com/nanasess/explorer-open.git ~/git-repos/explorer-open
ln -sf ~/git-repos/explorer-open/explorer-open ~/.local/bin/explorer-open
```

### Skill for Claude Code and other agents

```bash
explorer-open install --skills            # .claude/skills in the current project
explorer-open install --skills --global   # all projects (~/.claude or $CLAUDE_CONFIG_DIR)
explorer-open install --skills=agents     # .agents/skills
```

Then run `/explorer-open [file | folder]`, or just ask "open it in Explorer".
Without an argument, Claude reveals the file it created last.

You can also type `! explorer-open` in Claude Code to run the command yourself.

## Why not `explorer.exe`?

- `explorer.exe .` is fine for the current directory. Selecting a file needs `/select,` and a path converted with `wslpath`.
- `explorer.exe "/select,$(wslpath -w FILE)"` opens an unrelated folder when the path contains spaces or commas. This command handles them.

## Compared with wsl-open

[wsl-open](https://github.com/4U6U57/wsl-open) opens a file in its default Windows application. `explorer-open` shows you where the file is.

| | `explorer-open` | `wsl-open` |
|---|---|---|
| File | Selected in its folder | Opened in its default application |
| URL | Not supported | Opened in the browser |
| `xdg-open` integration | No | Yes |
| Claude Code skill | Included | No |

- **Ready to drag and drop**: the file is already selected, so you can drag it into a browser, a chat or another folder.
- **Safe**: the file itself is never opened, so a script or an executable does not run by accident. You decide what to do with it.
- **Part of the agent's workflow**: with the skill, Claude can reveal a file it has just created when you ask for it.

Use `wsl-open` when you want to view a file right away, open URLs, or replace `xdg-open`.

## Requirements

WSL with Windows interop enabled (the default). `powershell.exe` is used to start Explorer.

## 日本語

WSL から Windows のエクスプローラーを開きます。ファイルを渡すと、**親フォルダを開いてそのファイルを選択した状態**にするので、そのまま D&D や移動ができます。

- `explorer-open`: カレントディレクトリを開く
- `explorer-open <フォルダ>`: そのフォルダを開く
- `explorer-open <ファイル>`: 親フォルダを開き、ファイルを選択する

`explorer-open install --skills --global` で Claude Code の Skill を入れると、「エクスプローラーで開いて」と頼むか `/explorer-open` で開けます。引数を省くと、Claude が直前に作ったファイルを選択します。インストール方法は上の [Install](#install) を見てください。

`explorer.exe "/select,..."` を直接呼ぶと、空白やカンマを含むパスで無関係のフォルダが開きます。このコマンドはその問題を避けています。

### wsl-open との比較

[wsl-open](https://github.com/4U6U57/wsl-open) はファイルを Windows の既定のアプリで開きます。`explorer-open` はファイルを開かず、フォルダの中で選択した状態で見せます。

| | `explorer-open` | `wsl-open` |
|---|---|---|
| ファイル | 親フォルダを開いて選択する | 既定のアプリで開く |
| URL | 非対応 | ブラウザで開く |
| `xdg-open` との連携 | なし | あり |
| Claude Code の Skill | 付属 | なし |

- **そのまま D&D できる**: ファイルが選択済みなので、ブラウザやチャット、別のフォルダへすぐにドラッグできます。
- **安全**: ファイル自体は開かないので、スクリプトや実行ファイルを誤って実行することがありません。どう扱うかは、見てから決められます。
- **Claude の作業の流れで使える**: Skill を入れておくと、Claude が作ったファイルを、頼むだけでそのままエクスプローラーに表示できます。

すぐに中身を見たいとき、URL を開きたいとき、`xdg-open` の代わりにしたいときは `wsl-open` が向いています。

## License

MIT
