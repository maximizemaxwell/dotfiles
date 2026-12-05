# 설치와 검증

## 1. 패키지 준비

Arch Linux 또는 EndeavourOS의 새 시스템에서 패키지 목록을 갱신하고 전체 시스템을 함께 업데이트한다.

```sh
sudo pacman -Syu --needed base-devel git curl unzip ripgrep neovim \
  typst tinymist xdg-utils websocat zathura zathura-pdf-poppler \
  noto-fonts-cjk otf-libertinus
```

- `base-devel`은 Treesitter 파서를 빌드할 컴파일러를 제공한다. lazy.nvim이 플러그인을 설치하고 Treesitter가 파서 소스를 받으려면 Git과 네트워크가 필요하다.
- 브라우저 미리보기는 `xdg-open`으로 기본 브라우저를 실행한다. 데스크톱에 기본 브라우저를 지정한다. `typst-preview.nvim`은 PATH의 `websocat`을 우선 사용하며, 없으면 플러그인의 사용자 데이터 디렉터리에서 자체 바이너리를 관리한다.
- Zathura에서 PDF를 열려면 `zathura`와 PDF 백엔드가 함께 필요하다. 여기서는 Poppler를 사용한다.
- Tinymist에 포함된 typstyle이 LSP 포맷을 처리한다. 별도 `typstyle` 실행 파일 없이 작동한다. Typst 자체에 포함된 Libertinus Serif와 시스템의 Noto Serif CJK KR를 본문에 쓰고, 현재 검증한 PDF의 수식에는 New Computer Modern Math가 사용됐다.
- Copilot, Markdown Preview 및 Mason의 일부 Node 기반 서버가 필요하면 `sudo pacman -S --needed nodejs npm yarn`으로 준비한다. Aider, 디버거, 개별 언어 서버는 각 기능을 사용할 때 설치한다. `poppler`의 `pdfinfo`, `pdffonts`, `pdftotext`는 PDF 검사에도 사용할 수 있다.
- Lean을 사용할 경우 [Lean 설치와 프로젝트 toolchain](docs/lean.md#도구-설치와-버전)을 따른다.

### 검증 기준 버전

| 구성 | 검증한 버전 |
| --- | --- |
| Neovim | `0.12.7` |
| NvChad / lazy.nvim | v2.5 `87d6a41` / `306a055` |
| nvim-lspconfig / nvim-treesitter | `06aa01dd` / master `cf12346a` |
| nvim-cmp / cmp-nvim-lsp / LuaSnip | `fe29aba` / `cd4ee08` / `eda5be8` |
| conform.nvim / Mason | `3b3a6a2` / `2.3.1` |
| Typst / Tinymist | `0.15.1` / Arch `1:0.15.12-1`, 내장 Typst `0.15.1` |
| typst-preview.nvim / websocat | `1.6.0` / 플러그인 내장 `1.14.0` |
| Touying / uniwarn | `0.8.0` / `0.1.1` |
| Noto CJK / Zathura | `20240730-1` / 임시 테스트 `2026.10.23` + Poppler 백엔드 `2026.07.18-3` |
| lean.nvim / Elan / Lean | `3e37a39` / `4.4.0` / `4.36.0`, 기존 Mathlib 프로젝트 `4.34.0` |

`vim.lsp.config`와 `vim.lsp.enable`은 Neovim 0.11 계열부터 제공된다. 이 저장소는 현재 플러그인 조합을 검증한 Neovim 0.12 계열을 기준으로 한다. Touying 0.8.0은 Typst 0.15 이상이 필요하다. 문서 패키지나 문법을 바꿀 때는 Typst CLI와 Tinymist가 사용하는 Typst 버전을 함께 확인한다. [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) · [Touying](https://typst.app/universe/package/touying)

## 2. 사용자 설정 복원

현재 설정 파일과 미커밋 변경을 포함한 작업 사본을 `~/dotfiles`에 준비한다. `~/typst`는 별도 작업 공간에서 `.typst-root`, `templates/`, `test/`와 실제 프로젝트를 함께 복원한다.

`~/.config/nvim`이 아직 없는 새 설치에서 다음 명령을 실행한다. 이미 경로나 심볼릭 링크가 있으면 `ls -ld ~/.config/nvim`으로 대상을 먼저 확인한다.

```sh
mkdir -p ~/.config
ln -s "$HOME/dotfiles/nvim" "$HOME/.config/nvim"
nvim
```

Neovim은 첫 시작 시 lazy.nvim을 부트스트랩한다. 다음 명령은 Neovim 안에서 실행한다.

```vim
:Lazy install
:Lazy restore
:TSInstall typst
:TSInstallInfo
```

`:Lazy restore`는 `nvim/lazy-lock.json` 버전에 맞춘다. 처음 파서를 설치했다면 설치 완료 후 Typst 파일을 다시 연다. Treesitter의 lockfile과 브랜치를 관리하는 방법은 [Neovim 유지보수](docs/neovim.md#유지보수)를 참고한다.

Lua, TypeScript 등 기존 개발 언어의 도구는 `:Mason`에서 필요한 패키지를 확인한다. 예를 들어 `lua-language-server`, `typescript-language-server`, `docker-compose-language-service`, `dockerfile-language-server`, `clangd`가 있다. 실제 실행 파일과 서버 이름은 [Neovim 구성](docs/neovim.md#lsp와-포맷)에 정리돼 있다.

### Kime 설정 복원

설치된 `kime-git 3.1.1.r29.g0e846e1-1` (`kime --version`은 `3.1.1`)에서 검증했다. 패키지의 기본 설정 예시는 `/usr/share/doc/kime/default_config.yaml`에 있다. 저장소 루트에서 다음을 실행한다.

```sh
(
  source_path="$(pwd -P)/kime/config.yaml"
  case ${XDG_CONFIG_HOME:-} in
    /*) config_home=$XDG_CONFIG_HOME ;;
    *)  config_home="$HOME/.config" ;;
  esac
  target_path="$config_home/kime/config.yaml"
  test -f "$source_path" && mkdir -p -- "$config_home/kime" || exit 1
  if [ "$(readlink -- "$target_path")" != "$source_path" ]; then
    ln -sT --backup=numbered -- "$source_path" "$target_path" || exit 1
  fi
  readlink -- "$target_path"
)
kime-check
```

기존 파일이나 심볼릭 링크는 같은 디렉터리에 `config.yaml.~1~` 같은 번호가 붙은 이름으로 백업된다. 이미 같은 링크가 있으면 그대로 사용한다. 실행 중인 Kime과 입력 모듈이 설정을 다시 읽도록 데스크톱 세션에 다시 로그인한다. [Kime 공식 설정 문서](https://github.com/Riey/kime/blob/develop/docs/CONFIGURATION.ko.md)

## 3. 설치 검증

```sh
nvim --version | head -n 1
typst --version
tinymist --version
command -v nvim typst tinymist xdg-open
typst fonts | rg 'Libertinus|Noto Serif CJK KR'
pacman -Q zathura zathura-pdf-poppler
nvim --headless '+qa'
```

일반 Neovim 시작에 오류가 없어야 한다. Zathura 두 패키지에 대한 `pacman -Q`는 시스템 설치 여부를 확인하는 명령이다.

```sh
cd ~/typst
out_dir=$(mktemp -d)
for name in main report slides; do
  typst compile --root . "test/$name.typ" "$out_dir/$name.pdf" || break
  pdfinfo "$out_dir/$name.pdf" | rg '^Pages:'
done
```

세 PDF의 페이지 수는 각각 1, 1, 3이다. Touying과 uniwarn이 캐시에 없으면 첫 발표 컴파일에서 공식 Typst 저장소에서 내려받는다. 루트 바깥에서 같은 파일을 컴파일할 땐 `--root "$HOME/typst"`를 사용한다.

```sh
nvim --headless "$HOME/typst/test/main.typ" \
  '+lua local ok = vim.wait(8000, function() local c = vim.lsp.get_clients({ bufnr = 0 }); return #c == 1 and c[1].name == "tinymist" and c[1].initialized and c[1].root_dir == vim.fn.expand("~/typst") end); if not (ok and vim.bo.filetype == "typst" and vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] and vim.v.errmsg == "") then vim.cmd.cquit() end; print("PASS Typst filetype, Treesitter, Tinymist and root")' \
  '+qa!'
```

터미널 Neovim에서 예제를 열고 [Typst 사용 절차](docs/typst.md#편집과-미리보기)에 따라 자동 완성과 미리보기를 확인한다. `:w` 뒤에 `test/main.pdf`가 생성되고, Zathura 설치 후 `<leader>to`로 열린다.

## 4. 변경 기록

| 상태 | 파일 | 이유 |
| --- | --- | --- |
| 수정 | `nvim/lua/configs/lspconfig.lua` | 네이티브 LSP API로 전환하고 서버 이름과 실행 경로를 맞춘다. Tinymist의 의미 강조와 저장 시 PDF 내보내기를 사용한다. |
| 수정 | `nvim/lua/configs/conform.lua` | 기존 폴백을 `lsp_format = "fallback"`으로 표현한다. YAML 포맷터 제거는 이 작업 전의 변경이다. |
| 수정 | `nvim/lua/plugins/init.lua` | 첫 Typst 버퍼에서 LSP를 로드한다. 파서 설치 목록, master 브랜치에 맞는 빌드, 미리보기 루트와 바이너리를 지정한다. |
| 추가 | `nvim/lua/configs/typst.lua`, `nvim/after/ftplugin/typst.lua` | 공통 루트를 계산하고 네 가지 Typst 키를 버퍼 로컬로 설정한다. 기존 미커밋 Typst 매핑은 `nvim/lua/mappings.lua`에서 이 위치로 옮겼다. |
| 추가 | `~/typst/.typst-root` | 공유 템플릿을 포함하는 컴파일 루트를 지정한다. |
| 추가 | `~/typst/templates/core/{palette,typography,symbols}.typ` | 다크·라이트 색상, 본문 글꼴, 수학 표기 공통 정의를 제공한다. |
| 추가 | `~/typst/templates/components/{theorem,proof,callout,figures}.typ` | 번호가 있는 정리, 증명, 의미별 강조와 그림을 구성한다. |
| 추가 | `~/typst/templates/{notes,report,slides,lib}.typ` | 학술 양식과 공통 import를 제공한다. |
| 수정 | `~/typst/test/main.typ` | 기존 노트에서 수학 기호 오류를 고치고 공통 템플릿, 정리, 증명, 상호 참조를 확인한다. |
| 추가 | `~/typst/test/report.typ`, `~/typst/test/slides.typ` | 라이트 보고서와 다크 Touying 발표의 실제 컴파일을 확인한다. |
| 수정 | `nvim/README.md` | 기존 NvChad 소개와 출처를 한국어로 정리하고 저장소 전체 문서에 연결한다. |
| 추가 | `AGENTS.md`, `README.md`, `SETUP.md`, `docs/{neovim,typst,lean,keybindings,troubleshooting}.md` | 재현 절차와 설정 유지보수 방법을 기록한다. |

`.zshrc`, `nvim/lazy-lock.json`, `nvim/lua/plugins/lean.lua`, `~/typst/SETUP.md` 및 학술 프로젝트 디렉터리는 보존했다. 시스템 Zathura 설치는 로컬 인증이 필요하다. 임시 패키지로 PDF 렌더링과 매핑을 검증했다. 전체 검증 범위와 제한은 [문제 해결](docs/troubleshooting.md#확인한-범위와-제한)을 참고한다.
