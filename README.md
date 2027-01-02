# misc

Claude Code でグラレコ（グラフィックレコーディング）を作るための React 雛形です。
[denwaya34/vibe-book-summary](https://github.com/denwaya34/vibe-book-summary) をベースにしています。

参考記事: [Claude Codeでツール全盛りでReact製グラレコを作る](https://zenn.dev/denwaya34/articles/1c279bc95b8c0e)

## 使い方

Node.js 22、pnpm 10、Bun は `flake.nix` が揃えます。`nix develop` に入ってから、次を実行します。版は `flake.lock` で固定していて、Node.js 22.24.0、pnpm 10.34.7、Bun 1.4.5 です。

```sh
nix develop
pnpm install
pnpm dev      # 開発サーバ
pnpm dev:sw   # stagewise を有効にして起動
```

Nix を使わない場合は、Node.js 22 と pnpm 10 を各自で入れます。

`src/main/app.tsx` を最小構成にしてから、Claude Code のカスタムコマンドを実行します。

```sh
claude "/research_report '<資料の指示>'"
```

## 構成

- React 19 + Vite + Tailwind CSS
- motion / lucide-react / recharts
- MCP: context7, playwright, motion, serena, ultracite, codex, sequential-thinking, o3-search
- カスタムコマンド: `.claude/commands/research_report.md`
- サブエージェント: `.claude/agents/web-research-analyst.md`
