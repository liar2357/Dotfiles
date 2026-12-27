# Dotfiles

[English](README.md) · [構成とファイル一覧](doc/arch.md) · [Neovim 操作ガイド](config/nvim/manual.md)

Linux のデスクトップと開発環境を複数の端末で共有するための個人用設定集です。Hyprland、Waybar、Zsh、Neovim を中心に、NixOS と Home Manager の構成、Windows 向けの一部設定、Termux 用スクリプトも管理しています。

## どこを編集するか

| 目的 | 設定の入口 |
| --- | --- |
| Neovim のキーやプラグインを変更 | [起動処理](config/nvim/init.lua) · [キー割り当て](config/nvim/lua/keymaps/) · [プラグイン](config/nvim/lua/plugins/) |
| Hyprland の画面やショートカットを変更 | [起動処理](config/hypr/hyprland.lua) · [ホスト別設定](config/hypr/host/) · [共通設定](config/hypr/common/) |
| Waybar の上下バーと配色を変更 | [起動・再読み込み](scripts/bin/autoreroad-waybar) · [ホスト別設定](hosts/) の `<ホスト名>/waybar/` |
| シェルの起動処理や別名を変更 | [Zsh](shell/zsh/.zshrc) · [PowerShell](shell/powershell/Microsoft.PowerShell_profile.ps1) · [共通の別名と関数](shell/COMMON/) |
| 端末やセッションを設定 | [Kitty](config/kitty/) · [WezTerm](config/wezterm/) · [tmux](tmux/tmux/.tmux.conf) |
| 自作コマンドを調べる | [コマンド一覧](scripts/bin/) · [アプリ別処理](scripts/app/) · [共通処理](scripts/lib/) · [Termux](scripts/termux/) |
| Markdown を PDF に変換 | [md2pdf](scripts/bin/md2pdf) · [フォントとひな形](config/md2pdf/) · [Typst パッケージ](share/typst/) |
| OS やパッケージを変更 | [Flake](flake.nix) · [NixOS](nix/nixos/) · [Home Manager](nix/home-manager/home.nix) · [Flatpak](packages/flatpak/) |

各ファイルの役割や読み込み順、配置方法ごとの差分は [doc/arch.md](doc/arch.md) にまとめています。

## 配置前の確認

インストーラと複数の起動スクリプトは `$HOME/Dotfiles` を直接参照します。新規に取得する場合は次の場所を使います。

```bash
git clone https://github.com/liar2357/Dotfiles.git "$HOME/Dotfiles"
cd "$HOME/Dotfiles"
```

別の場所に作業コピーがある場合は、`~/Dotfiles` がどのコピーを指しているか確認してください。別のディレクトリから `Install.sh` を実行しても参照元は変わりません。

- **Zsh** は通常 `hosts/$HOST/zsh/zshrc.sh` を読み、`CONTAINER_ID` が空でない場合は `hosts/distrobox/zsh/zshrc.sh` を使います。共通の別名と関数はその後に読み込みます。
- **Hyprland** は `hostname` に応じて `ALPG-2512` または `NLCP-2602` の Lua 設定を読み、その後に共通設定を読みます。Waybar は `hosts/<ホスト名>/waybar/` の `top.jsonc`、`bottom.jsonc`、`style.css` を使います。

## 配置方法

### Linux でシンボリックリンクを作る

[Install.sh](Install.sh) はアプリの設定、Zsh とテーマ、tmux、Typst、コマンド群をリンクします。利用するアプリや外部コマンドは別途インストールしてください。

> **実行前に配置先を確認してください。** [リンク作成処理](scripts/lib/safe-symlink.sh) は既存のファイルやディレクトリを日時付きの名前に移動します。`~/.local/bin` もディレクトリ全体が対象で、元のコマンドは従来のパスから使えなくなります。

```bash
cd "$HOME/Dotfiles"
bash Install.sh
ls -ld ~/.config/nvim ~/.zshrc ~/.tmux.conf ~/.local/bin
```

対象を増やす場合は `Install.sh` のリンク一覧を更新します。`config/` にディレクトリを追加するだけでは配置されません。

### NixOS と Home Manager を使う

[flake.nix](flake.nix) には次の構成があります。`nix flake show .` で出力を確認できます。

| 出力 | 対象 |
| --- | --- |
| `nixosConfigurations.NLCP-2602` | ハードウェア設定、システムパッケージ、Nextcloud、Home Manager を含むホスト構成 |
| `homeConfigurations.raia` | `x86_64-linux` 向けの単独のユーザー構成。ホームは `/home/raia` |

適用前にホスト名、ユーザー、ホーム、[ハードウェア設定](nix/nixos/hardware-configuration.nix) を確認してください。Home Manager と `Install.sh` は配置先が重なるため、同じパスを両方で管理しないでください。Ranger、Sway、Zsh テーマ、tmux のリンクは `Install.sh` 側にのみあります。

### Windows で一部の設定を使う

[Install-win.ps1](Install-win.ps1) は PowerShell の `$PROFILE`、`~/AppData/Local/nvim`、`~/AppData/Roaming/fastfetch` をリンクします。既存の配置先を固定名の `.bak` に移動するため、実行前に退避先の有無とシンボリックリンクの作成権限を確認してください。

## Neovim の使い方

| 起動コマンド | 構成 |
| --- | --- |
| `nvim` | [通常版](config/nvim/)。lazy.nvim でプラグインを管理。初回の取得には Git とネットワーク接続が必要 |
| `NVIM_APPNAME=nvim-lite nvim` | [軽量版](config/nvim-lite/)。独立した基本設定とキー割り当てを使用 |

通常版では `Space f` まで入力して約 300 ミリ秒待つと、日本語の操作ヒントが表示されます。`Space f k` で説明文を部分一致検索し、`Ctrl+n` / `Ctrl+p` で候補を選びます。**Enter は選択した操作を即座に実行します。** 確認だけなら Esc で閉じます。挿入モードの Space は空白入力です。

詳細は [操作ガイド](config/nvim/manual.md) と [言語サーバー・整形ツールのメモ](notes/lsp-and-formatter.md) を参照してください。
