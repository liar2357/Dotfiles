# Dotfiles の構成と設定の読み込み経路

この文書では、リポジトリ内の各ファイルの役割、配置先、実行時の読み込み経路をまとめる。各端末で実際に有効な設定は、リンク先や起動引数にも依存する。

## 変更したい場所から探す

| 目的 | 最初に見る場所 | 関連する設定 |
| --- | --- | --- |
| アプリの設定を追加 | [Install.sh](../Install.sh) と [home.nix](../nix/home-manager/home.nix) | `config/` に追加するだけでは配置されない |
| シェルの起動処理・別名 | [Zsh](../shell/zsh/.zshrc) または [PowerShell](../shell/powershell/Microsoft.PowerShell_profile.ps1) | `hosts/` と `shell/COMMON/` |
| 画面・キー割り当て | [hyprland.lua](../config/hypr/hyprland.lua) | `config/hypr/host/` と `config/hypr/common/` |
| バーの表示 | [autoreroad-waybar](../scripts/bin/autoreroad-waybar) | `hosts/<hostname>/waybar/` |
| エディタ・補完 | [init.lua](../config/nvim/init.lua) | [プラグイン定義](../config/nvim/lua/plugins/)・[キー操作](../config/nvim/manual.md) |
| コマンドの動作 | [scripts/bin/](../scripts/bin/) | 関数は `scripts/app/`、共通処理は `scripts/lib/` |
| OS・パッケージ | [flake.nix](../flake.nix) | `nix/nixos/`、Flatpak は `packages/flatpak/` |

## 配置方法と差分

- Linux の `Install.sh` は `$HOME/Dotfiles` を起点にリンクを作る。`safe-symlink` は既存の配置先を日時付きの名前に移動する。`~/.local/bin` もディレクトリ全体が対象になる。
- Flake の `nixosConfigurations.NLCP-2602` は OS モジュールとユーザー raia の Home Manager 設定を組み合わせる。`homeConfigurations.raia` は同じユーザー設定を単独で使う入口。リンク元の指定には `inputs.self` を使う。
- Windows の `Install-win.ps1` は PowerShell の `$PROFILE`、`~/AppData/Local/nvim`、`~/AppData/Roaming/fastfetch` を対象とする。

| リポジトリ内 | 配置先 | Install.sh | Home Manager のリンク定義 |
| --- | --- | --- | --- |
| `config/` の下記2件以外の各ディレクトリ | `~/.config/<同名>` | あり | あり |
| `config/ranger`、`config/sway` | `~/.config/<同名>` | あり | なし |
| `shell/zsh/.zshrc` | `~/.zshrc` | あり | あり |
| `shell/zsh/self.zsh-theme` | `~/.oh-my-zsh/custom/themes/self.zsh-theme` | あり | なし |
| `tmux/tmux/.tmux.conf` | `~/.tmux.conf` | あり | なし |
| `scripts/bin`、`share/typst` | `~/.local/bin`、`~/.local/share/typst` | あり | あり |

## 配置や移動時に確認する参照先

1. インストーラや起動後のスクリプトは `~/Dotfiles` を直接参照する。複数の作業コピーがある場合は、このパスと編集対象が一致するか確認する。移動時は配置済みのリンクに加え、`git grep -n 'Dotfiles/'` で呼び出し側も確認する。
2. Hyprland の Lua 入口は `hostname` で ALPG-2512 または NLCP-2602 の Lua を選び、その後に共通設定を読む。`hosts/*/hypr/hyprland.conf` は別形式で、この入口からは読み込まれない。一方、Waybar は実行時に `hosts/` を直接参照する。
3. Flatpak の入出力スクリプトは `~/Dotfiles/flatpak/` を参照する。管理ファイルは `packages/flatpak/` にあり、権限設定は直下と `overrides/` 内の2組がある。復元前に対象を確認する。

## ファイル構成と役割

パスはリポジトリのルート基準。キャッシュとビルド成果物は除外した。表の同じ行に複数のファイルがある場合は、役割も記載順に対応する。

### 導入・文書・Nix

| ファイル | 役割 |
| --- | --- |
| [`README.md`](../README.md)<br>[`README.jp.md`](../README.jp.md) | 英語・日本語の導入案内 |
| `doc/arch.md` | 設定の配置と参照関係（本文書） |
| [`notes/Symbols.md`](../notes/Symbols.md)<br>[`notes/lsp-and-formatter.md`](../notes/lsp-and-formatter.md) | 記号一覧、言語サーバーと整形ツールのメモ |
| [`.gitignore`](../.gitignore) | Git の追跡除外ルール |
| [`Install.sh`](../Install.sh)<br>[`Install-win.ps1`](../Install-win.ps1) | Linux と Windows のリンク作成 |
| [`cp-zsh-theme.sh`](../cp-zsh-theme.sh) | Zsh テーマだけをリンク |
| [`flake.nix`](../flake.nix)<br>[`flake.lock`](../flake.lock) | Flake の入力と出力、依存先の固定情報 |
| [`nix/nixos/configuration.nix`](../nix/nixos/configuration.nix) | OS のサービス、ユーザー、デスクトップ環境 |
| [`nix/nixos/hardware-configuration.nix`](../nix/nixos/hardware-configuration.nix) | ホストのデバイスとファイルシステム |
| [`nix/nixos/system-packages.nix`](../nix/nixos/system-packages.nix) | システムに導入するパッケージ |
| [`nix/modules/nextcloud.nix`](../nix/modules/nextcloud.nix) | Nextcloud 関連設定 |
| [`nix/home-manager/home.nix`](../nix/home-manager/home.nix) | ユーザー環境と設定ファイルのリンク定義 |

### シェル・端末・ホスト差分

Zsh は `CONTAINER_ID` が空でなければ `distrobox`、それ以外は `$HOST` の設定を読み、その後に共通の別名と関数を読む。

| ファイル | 役割 |
| --- | --- |
| [`shell/zsh/zsh-init.sh`](../shell/zsh/zsh-init.sh) | Oh My Zsh の導入 |
| [`shell/zsh/.zshrc`](../shell/zsh/.zshrc)<br>[`shell/zsh/self.zsh-theme`](../shell/zsh/self.zsh-theme) | 対話シェルの初期化、プロンプトのテーマ |
| [`hosts/ALPG-2512/zsh/zshrc.sh`](../hosts/ALPG-2512/zsh/zshrc.sh)<br>[`hosts/DLRS-2606/zsh/zshrc.sh`](../hosts/DLRS-2606/zsh/zshrc.sh)<br>[`hosts/DLTC-2603/zsh/zshrc.sh`](../hosts/DLTC-2603/zsh/zshrc.sh)<br>[`hosts/DLVD-2610/zsh/zshrc.sh`](../hosts/DLVD-2610/zsh/zshrc.sh)<br>[`hosts/FLDW-2509/zsh/zshrc.sh`](../hosts/FLDW-2509/zsh/zshrc.sh)<br>[`hosts/NLCP-2602/zsh/zshrc.sh`](../hosts/NLCP-2602/zsh/zshrc.sh)<br>[`hosts/distrobox/zsh/zshrc.sh`](../hosts/distrobox/zsh/zshrc.sh)<br>[`hosts/localhost/zsh/zshrc.sh`](../hosts/localhost/zsh/zshrc.sh) | 各ホストまたはコンテナの Zsh 起動時設定 |
| [`shell/COMMON/alias-and-function.sh`](../shell/COMMON/alias-and-function.sh) | シェル共通の別名と関数 |
| [`shell/powershell/Microsoft.PowerShell_profile.ps1`](../shell/powershell/Microsoft.PowerShell_profile.ps1)<br>[`shell/COMMON/alias-and-function.ps1`](../shell/COMMON/alias-and-function.ps1) | PowerShell の起動プロファイルと、そこから読み込む別名・関数 |
| [`config/kitty/kitty.conf`](../config/kitty/kitty.conf)<br>[`config/kitty/current-theme.conf`](../config/kitty/current-theme.conf) | Kitty の端末設定と配色 |
| [`config/wezterm/wezterm.lua`](../config/wezterm/wezterm.lua) | WezTerm の設定を各モジュールから組み立てる |
| [`config/wezterm/modules/fonts.lua`](../config/wezterm/modules/fonts.lua)<br>[`config/wezterm/modules/keys.lua`](../config/wezterm/modules/keys.lua)<br>[`config/wezterm/modules/system.lua`](../config/wezterm/modules/system.lua) | フォント、キー操作、実行環境別の設定 |
| [`config/fastfetch/config.jsonc`](../config/fastfetch/config.jsonc)<br>[`config/fastfetch/minimal.jsonc`](../config/fastfetch/minimal.jsonc) | 通常版と簡易版のシステム情報表示 |
| [`tmux/tmux/.tmux.conf`](../tmux/tmux/.tmux.conf) | tmux の表示、キー操作、セッション切り替え |
| [`scripts/app/tmux-session-picker.sh`](../scripts/app/tmux-session-picker.sh)<br>[`scripts/app/tmux-session-attach.sh`](../scripts/app/tmux-session-attach.sh) | 選択結果を ~/script-lock/tmux-session-target に書き、tmux 設定がその名前を後者に渡して作成・切り替え |

### デスクトップ・ランチャー

| ファイル | 役割 |
| --- | --- |
| [`config/hypr/hyprland.lua`](../config/hypr/hyprland.lua) | Hyprland のホスト選択と共通設定の読み込み |
| [`config/hypr/host/ALPG-2512.lua`](../config/hypr/host/ALPG-2512.lua)<br>[`config/hypr/host/NLCP-2602.lua`](../config/hypr/host/NLCP-2602.lua) | 機種別の環境変数や画面設定 |
| [`config/hypr/common/key_bindings.lua`](../config/hypr/common/key_bindings.lua) | キー割り当てと外部コマンドの起動 |
| [`config/hypr/common/look_and_feel.lua`](../config/hypr/common/look_and_feel.lua) | 外観 |
| [`config/hypr/common/window_and_workspaces.lua`](../config/hypr/common/window_and_workspaces.lua)<br>[`config/hypr/common/window_rule.lua`](../config/hypr/common/window_rule.lua) | ウィンドウとワークスペースの動作、個別ルール |
| [`config/hypr/hypridle.conf`](../config/hypr/hypridle.conf)<br>[`config/hypr/hyprlock.conf`](../config/hypr/hyprlock.conf)<br>[`config/hypr/hyprpaper.conf`](../config/hypr/hyprpaper.conf) | アイドル時の処理、ロック画面、壁紙 |
| [`hosts/ALPG-2512/hypr/hyprland.conf`](../hosts/ALPG-2512/hypr/hyprland.conf)<br>[`hosts/NLCP-2602/hypr/hyprland.conf`](../hosts/NLCP-2602/hypr/hyprland.conf) | ホスト別の Hyprland 設定（conf 形式） |
| [`hosts/ALPG-2512/waybar/top.jsonc`](../hosts/ALPG-2512/waybar/top.jsonc)<br>[`hosts/NLCP-2602/waybar/top.jsonc`](../hosts/NLCP-2602/waybar/top.jsonc) | 上段バーのモジュールと配置 |
| [`hosts/ALPG-2512/waybar/bottom.jsonc`](../hosts/ALPG-2512/waybar/bottom.jsonc)<br>[`hosts/NLCP-2602/waybar/bottom.jsonc`](../hosts/NLCP-2602/waybar/bottom.jsonc) | 下段バーのモジュールと配置 |
| [`hosts/ALPG-2512/waybar/style.css`](../hosts/ALPG-2512/waybar/style.css)<br>[`hosts/NLCP-2602/waybar/style.css`](../hosts/NLCP-2602/waybar/style.css) | 上下のバーに渡すスタイル |
| [`config/sway/config`](../config/sway/config) | Sway の設定 |
| [`config/swaync/config.json`](../config/swaync/config.json)<br>[`config/swaync/style.css`](../config/swaync/style.css) | 通知センターの動作と外観 |
| [`config/wlogout/layout`](../config/wlogout/layout)<br>[`config/wlogout/layout.bak`](../config/wlogout/layout.bak) | ログアウトメニューの操作定義とバックアップ |
| [`config/fuzzel/fuzzel.ini`](../config/fuzzel/fuzzel.ini)<br>[`config/rofi/config.rasi`](../config/rofi/config.rasi)<br>[`config/wofi/config`](../config/wofi/config) | 各ランチャーの設定 |
| [`config/emu-board/config.toml`](../config/emu-board/config.toml) | EmuBoard 設定 |
| [`config/snippet-source/emojis-crazy.txt`](../config/snippet-source/emojis-crazy.txt)<br>[`config/snippet-source/emojis-cute.txt`](../config/snippet-source/emojis-cute.txt)<br>[`config/snippet-source/emojis-fun.txt`](../config/snippet-source/emojis-fun.txt)<br>[`config/snippet-source/emojis-sad.txt`](../config/snippet-source/emojis-sad.txt)<br>[`config/snippet-source/emojis-shobon.txt`](../config/snippet-source/emojis-shobon.txt)<br>[`config/snippet-source/emojis-sleepy.txt`](../config/snippet-source/emojis-sleepy.txt)<br>[`config/snippet-source/emojis-useful.txt`](../config/snippet-source/emojis-useful.txt) | Rofi から選択する感情・用途別の顔文字 |
| [`config/snippet-source/greetings.txt`](../config/snippet-source/greetings.txt)<br>[`config/snippet-source/work.txt`](../config/snippet-source/work.txt) | 挨拶と仕事用の定型文 |

### コマンドと呼び出し先

同じ行の `scripts/bin/` がコマンドの入口で、対応する `scripts/app/` の関数を読み込む。コマンド名は綴りも含めて現状を記載した。

| ファイル | 役割 |
| --- | --- |
| [`scripts/bin/autoreroad-waybar`](../scripts/bin/autoreroad-waybar)<br>[`scripts/app/waybar-boot-and-reload.sh`](../scripts/app/waybar-boot-and-reload.sh) | ホスト別の上下バーと CSS のパスを設定し、変更監視と再起動を行う |
| [`scripts/app/waybar-sep-battery.sh`](../scripts/app/waybar-sep-battery.sh) | バッテリー残量と充電状態を取得 |
| [`scripts/bin/autostart-hyprpaper`](../scripts/bin/autostart-hyprpaper)<br>[`scripts/app/boot-hyprpaper.sh`](../scripts/app/boot-hyprpaper.sh) | Hyprpaper の起動 |
| [`scripts/bin/ch-hypr-random-teame`](../scripts/bin/ch-hypr-random-teame)<br>[`scripts/app/hyprpaper-random-ctl.sh`](../scripts/app/hyprpaper-random-ctl.sh) | 壁紙テーマの操作 |
| [`scripts/bin/random-hyprpaper`](../scripts/bin/random-hyprpaper)<br>[`scripts/app/hyprpaper-random-theme.sh`](../scripts/app/hyprpaper-random-theme.sh) | 選択したテーマから壁紙を定期的に切り替える |
| [`scripts/bin/hypr-kill`](../scripts/bin/hypr-kill)<br>[`scripts/app/hyprland-super-killactive.sh`](../scripts/app/hyprland-super-killactive.sh) | アクティブウィンドウを閉じる |
| [`scripts/bin/hypr-rotate`](../scripts/bin/hypr-rotate)<br>[`scripts/app/hyprland-toggle-rotate.sh`](../scripts/app/hyprland-toggle-rotate.sh) | 画面回転 |
| [`scripts/bin/hypr-workspace`](../scripts/bin/hypr-workspace) | 引数のワークスペースにフォーカス |
| [`scripts/bin/launch-waydroid`](../scripts/bin/launch-waydroid)<br>[`scripts/app/waydroid-loanch-and-rotate.sh`](../scripts/app/waydroid-loanch-and-rotate.sh) | Waydroid の起動と回転 |
| [`scripts/bin/snippet-rofi`](../scripts/bin/snippet-rofi)<br>[`scripts/app/rofi-snippet-ui.sh`](../scripts/app/rofi-snippet-ui.sh) | ~/.config/snippet-source を Rofi の選択画面に渡す |
| [`scripts/bin/wofi-pwa`](../scripts/bin/wofi-pwa)<br>[`scripts/app/wofi-pwa-launcher.sh`](../scripts/app/wofi-pwa-launcher.sh) | Wofi で PWA を選択して起動 |
| [`scripts/bin/orbiscreen`](../scripts/bin/orbiscreen)<br>[`scripts/bin/orbiscreen-managed`](../scripts/bin/orbiscreen-managed) | AppImage の起動と、起動前後の画面構成の管理 |
| [`scripts/bin/distro-name`](../scripts/bin/distro-name)<br>[`scripts/bin/wake-on-lan`](../scripts/bin/wake-on-lan) | ディストリビューションの識別、Wake-on-LAN |
| [`scripts/bin/safe-ln`](../scripts/bin/safe-ln)<br>[`scripts/lib/safe-symlink.sh`](../scripts/lib/safe-symlink.sh)<br>[`scripts/lib/log.sh`](../scripts/lib/log.sh) | リンク作成の入口、既存パスの退避とリンク作成、ログ出力 |
| [`scripts/bin/ssh-menu`](../scripts/bin/ssh-menu)<br>[`scripts/termux/ssh-menu`](../scripts/termux/ssh-menu)<br>[`scripts/lib/ssh_connection_helper.py`](../scripts/lib/ssh_connection_helper.py) | 通常版と Termux 版から共通の接続処理にそれぞれ False と True を渡す |
| [`scripts/termux/mosh-wraper`](../scripts/termux/mosh-wraper)<br>[`scripts/termux/ssh-wraper`](../scripts/termux/ssh-wraper) | Mosh と SSH の接続用ラッパー |
| [`scripts/termux/boot-gui`](../scripts/termux/boot-gui)<br>[`scripts/termux/reset-gui`](../scripts/termux/reset-gui) | Termux の GUI 起動とリセット |
| [`scripts/termux/proot-boot`](../scripts/termux/proot-boot) | proot 環境の選択と起動 |

### Neovim の起動と機能設定

通常版の `init.lua` はオプションと基本キーを読み、VS Code 内ではそこで終了する。単体起動では自動コマンド、ファイル種別、lazy.nvim、配色、用途別キーの順に読み込む。軽量版は独立した設定を持つ。

| ファイル | 役割 |
| --- | --- |
| [`config/nvim-lite/init.lua`](../config/nvim-lite/init.lua)<br>[`config/nvim-lite/lua/keymaps/main.lua`](../config/nvim-lite/lua/keymaps/main.lua) | 軽量版の起動設定とキー割り当て |
| [`config/nvim/manual.md`](../config/nvim/manual.md) | 操作メモ |
| [`config/nvim/init.lua`](../config/nvim/init.lua) | 通常版の起動、実行環境の判定、各モジュールの読み込み |
| [`config/nvim/lua/keymaps/main.lua`](../config/nvim/lua/keymaps/main.lua) | 基本操作と VS Code 用の代替キー |
| [`config/nvim/lua/keymaps/editing.lua`](../config/nvim/lua/keymaps/editing.lua) | 編集、整形、実行、Markdown モードの呼び出し |
| [`config/nvim/lua/keymaps/navigation.lua`](../config/nvim/lua/keymaps/navigation.lua) | 移動、バッファ、検索、ファイルツリー |
| [`config/nvim/lua/keymaps/git.lua`](../config/nvim/lua/keymaps/git.lua) | Git 差分、履歴、LazyGit |
| [`config/nvim/lua/keymaps/ui.lua`](../config/nvim/lua/keymaps/ui.lua) | 表示切り替え、通知、折り畳み |
| [`config/nvim/lua/config/options.lua`](../config/nvim/lua/config/options.lua) | リーダーキー、基本オプション、クリップボード、シェル |
| [`config/nvim/lua/config/autocmds.lua`](../config/nvim/lua/config/autocmds.lua) | 最後の通常ウィンドウを閉じるときの補助ウィンドウ処理 |
| [`config/nvim/lua/config/keymap_search.lua`](../config/nvim/lua/config/keymap_search.lua) | 現在のモードで有効な日本語のキー説明を Telescope で部分一致検索し、選択した操作を元の画面で実行 |
| [`config/nvim/lua/config/lazy.lua`](../config/nvim/lua/config/lazy.lua) | lazy.nvim の導入と plugins の自動読み込み |
| [`config/nvim/lua/config/filetypes.lua`](../config/nvim/lua/config/filetypes.lua) | MDX の識別と Markdown パーサーの関連付け |
| [`config/nvim/lua/config/lualine_submode.lua`](../config/nvim/lua/config/lualine_submode.lua) | ステータス行に渡すモード名 |
| [`config/nvim/lua/color/ts_highlight_pastel.lua`](../config/nvim/lua/color/ts_highlight_pastel.lua)<br>[`config/nvim/lua/color/ts_highlight_vsc.lua`](../config/nvim/lua/color/ts_highlight_vsc.lua) | Tree-sitter の配色候補と選択中の VSC 配色 |
| [`config/nvim/lua/config/run.lua`](../config/nvim/lua/config/run.lua) | ファイル種別に応じたコマンドを ToggleTerm で実行 |
| [`config/nvim/lua/config/markdown.lua`](../config/nvim/lua/config/markdown.lua)<br>[`config/nvim/lua/config/markdown_utils.lua`](../config/nvim/lua/config/markdown_utils.lua)<br>[`config/nvim/lua/config/md_table.lua`](../config/nvim/lua/config/md_table.lua) | Markdown サブモードと、そこから使う編集・表操作の関数 |

キーの説明は各定義の `desc` に日本語で記載する。which-key.nvim は通常・選択・オペレータ待機モードで入力途中の候補を表示する。`Space f k` は通常・選択モードから検索を開き、同じキーでは現在のバッファの定義を優先する。挿入モードの Space はヒントや検索の起点にしない。

### Neovim のプラグイン定義

lazy.nvim が `lua/plugins/*.lua` を自動検出する。追加時は各ファイルで定義を返し、依存関係・読み込み条件・初期化をまとめる。共通キーは `lua/keymaps/` に置く。特定のバッファや画面だけで使うキー、補完操作、遅延読み込みの起点となるキーは各プラグイン側に置く。

| ファイル | 役割 |
| --- | --- |
| [`config/nvim/lua/plugins/accelerated.lua`](../config/nvim/lua/plugins/accelerated.lua) | 移動の加速 |
| [`config/nvim/lua/plugins/auto_save.lua`](../config/nvim/lua/plugins/auto_save.lua) | 自動保存 |
| [`config/nvim/lua/plugins/autopairs.lua`](../config/nvim/lua/plugins/autopairs.lua) | 括弧の自動補完 |
| [`config/nvim/lua/plugins/barbar.lua`](../config/nvim/lua/plugins/barbar.lua) | バッファ一覧 |
| [`config/nvim/lua/plugins/cmp.lua`](../config/nvim/lua/plugins/cmp.lua) | 入力補完 |
| [`config/nvim/lua/plugins/comment_box.lua`](../config/nvim/lua/plugins/comment_box.lua) | コメント枠 |
| [`config/nvim/lua/plugins/conform.lua`](../config/nvim/lua/plugins/conform.lua) | フォーマッタ |
| [`config/nvim/lua/plugins/dial.lua`](../config/nvim/lua/plugins/dial.lua) | 数値などの増減 |
| [`config/nvim/lua/plugins/diff_view.lua`](../config/nvim/lua/plugins/diff_view.lua) | Git差分表示 |
| [`config/nvim/lua/plugins/doge.lua`](../config/nvim/lua/plugins/doge.lua) | ドキュメントコメント生成 |
| [`config/nvim/lua/plugins/dropbar.lua`](../config/nvim/lua/plugins/dropbar.lua) | パンくず表示 |
| [`config/nvim/lua/plugins/git_sign.lua`](../config/nvim/lua/plugins/git_sign.lua) | Git変更行の表示 |
| [`config/nvim/lua/plugins/glance.lua`](../config/nvim/lua/plugins/glance.lua) | 定義・参照のプレビュー |
| [`config/nvim/lua/plugins/hlchunk.lua`](../config/nvim/lua/plugins/hlchunk.lua) | インデントなどの強調 |
| [`config/nvim/lua/plugins/image.lua`](../config/nvim/lua/plugins/image.lua) | 画像表示 |
| [`config/nvim/lua/plugins/lazy_git.lua`](../config/nvim/lua/plugins/lazy_git.lua) | LazyGit連携 |
| [`config/nvim/lua/plugins/lsp_signature.lua`](../config/nvim/lua/plugins/lsp_signature.lua) | 関数シグネチャ表示 |
| [`config/nvim/lua/plugins/lspconfig.lua`](../config/nvim/lua/plugins/lspconfig.lua) | 言語サーバー |
| [`config/nvim/lua/plugins/lua_line.lua`](../config/nvim/lua/plugins/lua_line.lua) | ステータス行 |
| [`config/nvim/lua/plugins/markview.lua`](../config/nvim/lua/plugins/markview.lua) | Markdownプレビュー |
| [`config/nvim/lua/plugins/namu.lua`](../config/nvim/lua/plugins/namu.lua) | シンボル検索 |
| [`config/nvim/lua/plugins/noice.lua`](../config/nvim/lua/plugins/noice.lua) | メッセージ表示 |
| [`config/nvim/lua/plugins/nvim_tree.lua`](../config/nvim/lua/plugins/nvim_tree.lua) | ファイルツリー |
| [`config/nvim/lua/plugins/operator_conv_case.lua`](../config/nvim/lua/plugins/operator_conv_case.lua) | 大文字・小文字変換 |
| [`config/nvim/lua/plugins/operator_replace.lua`](../config/nvim/lua/plugins/operator_replace.lua) | 範囲の置換 |
| [`config/nvim/lua/plugins/operator_user.lua`](../config/nvim/lua/plugins/operator_user.lua) | 独自オペレータの定義 |
| [`config/nvim/lua/plugins/plenary.lua`](../config/nvim/lua/plugins/plenary.lua) | 共通Luaライブラリ |
| [`config/nvim/lua/plugins/repeat.lua`](../config/nvim/lua/plugins/repeat.lua) | 操作の繰り返し |
| [`config/nvim/lua/plugins/scrollbar.lua`](../config/nvim/lua/plugins/scrollbar.lua) | スクロールバー |
| [`config/nvim/lua/plugins/submode.lua`](../config/nvim/lua/plugins/submode.lua) | サブモード |
| [`config/nvim/lua/plugins/surround.lua`](../config/nvim/lua/plugins/surround.lua) | 囲み文字の編集 |
| [`config/nvim/lua/plugins/telescope.lua`](../config/nvim/lua/plugins/telescope.lua) | ファジー検索 |
| [`config/nvim/lua/plugins/toggle_term.lua`](../config/nvim/lua/plugins/toggle_term.lua) | 通常端末と、外部コマンド `codex` を実行する専用のフロート端末を管理。F12 または `:Codex` で同じセッションを開閉 |
| [`config/nvim/lua/plugins/translator.lua`](../config/nvim/lua/plugins/translator.lua) | 翻訳 |
| [`config/nvim/lua/plugins/treesitter.lua`](../config/nvim/lua/plugins/treesitter.lua) | パーサー導入、ファイル種別ごとの強調表示、旧 TSPlaygroundToggle の互換処理 |
| [`config/nvim/lua/plugins/treesj.lua`](../config/nvim/lua/plugins/treesj.lua) | コードの分割・結合 |
| [`config/nvim/lua/plugins/trouble.lua`](../config/nvim/lua/plugins/trouble.lua) | 診断一覧 |
| [`config/nvim/lua/plugins/ts_context.lua`](../config/nvim/lua/plugins/ts_context.lua) | 構文上の文脈表示 |
| [`config/nvim/lua/plugins/ts_text_obj.lua`](../config/nvim/lua/plugins/ts_text_obj.lua) | 構文単位のテキストオブジェクト |
| [`config/nvim/lua/plugins/ufo.lua`](../config/nvim/lua/plugins/ufo.lua) | 折り畳み |
| [`config/nvim/lua/plugins/which_key.lua`](../config/nvim/lua/plugins/which_key.lua) | which-key.nvim の表示条件、待ち時間、プレフィックスごとの日本語グループ名 |
| [`config/nvim/lua/plugins/winresizer.lua`](../config/nvim/lua/plugins/winresizer.lua) | ウィンドウサイズ変更 |

### Ranger・文書変換・Flatpak

| ファイル | 役割 |
| --- | --- |
| [`config/ranger/rc.conf`](../config/ranger/rc.conf)<br>[`config/ranger/rifle.conf`](../config/ranger/rifle.conf)<br>[`config/ranger/scope.sh`](../config/ranger/scope.sh) | 基本設定、ファイルを開く方法、プレビュー処理 |
| [`config/ranger/commands.py`](../config/ranger/commands.py)<br>[`config/ranger/commands_full.py`](../config/ranger/commands_full.py) | 独自コマンドとコマンド定義の参照用ファイル |
| [`config/ranger/plugins/__init__.py`](../config/ranger/plugins/__init__.py)<br>`config/ranger/plugins/zoxide` | プラグイン初期化と zoxide の Git 参照 |
| [`scripts/bin/md2pdf`](../scripts/bin/md2pdf) | Markdown を Pandoc と Typst で PDF に変換 |
| [`config/md2pdf/template.md`](../config/md2pdf/template.md)<br>[`config/md2pdf/fonts/default`](../config/md2pdf/fonts/default)<br>[`config/md2pdf/fonts/kawaii`](../config/md2pdf/fonts/kawaii)<br>[`config/md2pdf/fonts/moralerspace`](../config/md2pdf/fonts/moralerspace)<br>[`config/md2pdf/fonts/official`](../config/md2pdf/fonts/official) | Markdown のひな形と選択式のフォント設定 |
| [`config/md2pdf/include.tex`](../config/md2pdf/include.tex)<br>[`config/md2pdf/mytemplate.latex`](../config/md2pdf/mytemplate.latex)<br>[`config/md2pdf/reference.docx`](../config/md2pdf/reference.docx) | LaTeX の追加設定・テンプレートと Word の参照文書 |
| [`share/typst/packages/local/MDTemp/1.0.0/template.typ`](../share/typst/packages/local/MDTemp/1.0.0/template.typ)<br>[`share/typst/packages/local/MDTemp/1.0.0/typst.toml`](../share/typst/packages/local/MDTemp/1.0.0/typst.toml) | ローカルパッケージ MDTemp のテンプレート本体とメタデータ |
| [`packages/flatpak/flatpak-apps.txt`](../packages/flatpak/flatpak-apps.txt) | アプリの参照名一覧 |
| [`packages/flatpak/scripts/flatpak-export-file.sh`](../packages/flatpak/scripts/flatpak-export-file.sh)<br>[`packages/flatpak/scripts/flatpak-inport-file.sh`](../packages/flatpak/scripts/flatpak-inport-file.sh) | アプリ一覧と権限設定の書き出し、復元 |
| [`packages/flatpak/flatpak-overrides/overrides/com.discordapp.Discord`](../packages/flatpak/flatpak-overrides/overrides/com.discordapp.Discord)<br>[`packages/flatpak/flatpak-overrides/overrides/com.github.xournalpp.xournalpp`](../packages/flatpak/flatpak-overrides/overrides/com.github.xournalpp.xournalpp)<br>[`packages/flatpak/flatpak-overrides/overrides/com.obsproject.Studio`](../packages/flatpak/flatpak-overrides/overrides/com.obsproject.Studio)<br>[`packages/flatpak/flatpak-overrides/overrides/com.vivaldi.Vivaldi`](../packages/flatpak/flatpak-overrides/overrides/com.vivaldi.Vivaldi)<br>[`packages/flatpak/flatpak-overrides/overrides/global`](../packages/flatpak/flatpak-overrides/overrides/global) | 入れ子側のアプリ別・全体の権限設定 |
| [`packages/flatpak/flatpak-overrides/com.discordapp.Discord`](../packages/flatpak/flatpak-overrides/com.discordapp.Discord)<br>[`packages/flatpak/flatpak-overrides/com.github.xournalpp.xournalpp`](../packages/flatpak/flatpak-overrides/com.github.xournalpp.xournalpp)<br>[`packages/flatpak/flatpak-overrides/com.obsproject.Studio`](../packages/flatpak/flatpak-overrides/com.obsproject.Studio)<br>[`packages/flatpak/flatpak-overrides/com.vivaldi.Vivaldi`](../packages/flatpak/flatpak-overrides/com.vivaldi.Vivaldi)<br>[`packages/flatpak/flatpak-overrides/global`](../packages/flatpak/flatpak-overrides/global) | 直下のアプリ別・全体の権限設定 |
