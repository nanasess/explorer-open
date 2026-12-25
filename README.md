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
- To open a file in its default application instead, use [wsl-open](https://github.com/4U6U57/wsl-open).

## Requirements

WSL with Windows interop enabled (the default). `powershell.exe` is used to start Explorer.

## 日本語

WSL から Windows のエクスプローラーを開きます。ファイルを渡すと、**親フォルダを開いてそのファイルを選択した状態**にするので、そのまま D&D や移動ができます。

- `explorer-open`: カレントディレクトリを開く
- `explorer-open <フォルダ>`: そのフォルダを開く
- `explorer-open <ファイル>`: 親フォルダを開き、ファイルを選択する

`explorer-open install --skills --global` で Claude Code の Skill を入れると、「エクスプローラーで開いて」と頼むか `/explorer-open` で開けます。引数を省くと、Claude が直前に作ったファイルを選択します。インストール方法は上の [Install](#install) を見てください。

`explorer.exe "/select,..."` を直接呼ぶと、空白やカンマを含むパスで無関係のフォルダが開きます。このコマンドはその問題を避けています。

## License

MIT
