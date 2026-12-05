# 문제 해결과 복구

## Neovim 시작, 플러그인과 LSP

| 증상 | 진단과 해결 |
| --- | --- |
| 예기치 않은 설정이 로드됨 | `ls -ld ~/.config/nvim`과 `:echo stdpath('config')`로 실제 경로를 확인한다. `NVIM_APPNAME`을 설정했다면 다른 설정을 사용할 수 있다. |
| 구형 LSP API 또는 서버 이름 경고 | `:messages`를 확인한다. 사용자 서버 설정은 `vim.lsp.config`와 `vim.lsp.enable`을 사용한다. `tsserver` 대신 `ts_ls`와 같이 설치된 nvim-lspconfig의 식별자를 확인한다. |
| LSP가 연결되지 않거나 여러 개가 뜸 | `:LspInfo`, `:lua print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))`로 이름과 루트를 확인한다. 실행 파일은 `:echo exepath('tinymist')` 또는 Shell의 `command -v tinymist`로 확인한다. Typst 서버를 추가 등록하기 전에 기존 설정을 찾는다. |
| Typst 강조가 없음 | `:set filetype?`가 `typst`인지 확인한다. `:TSInstallInfo`로 파서를 보고 `:TSInstall typst` 또는 `:TSUpdate typst` 후 다시 연다. master 브랜치에는 NvChad의 `:TSInstallAll`이 호출하는 새 API가 없으므로 명시적인 `:TSInstall`을 사용한다. |
| 포맷 요청 직후 매칭되는 LSP가 없다고 나옴 | Tinymist는 포맷 기능을 연결 후 동적으로 등록한다. 초기화가 끝나면 `<leader>tf`를 다시 실행한다. [Tinymist Neovim 문서](https://myriad-dreamin.github.io/tinymist/frontend/neovim.html) |
| 파일 유형 변경 직후 Typst 키가 남음 | `:verbose nmap <leader>tp`와 `:messages`를 확인한다. `after/ftplugin/typst.lua`에서 버퍼 로컬 매핑과 `undo_ftplugin`의 역동작이 함께 정의된다. |
| 자동 완성에 패키지가 보이지 않음 | `#text`나 수식의 `alpha`가 완성되는지 먼저 본다. 패키지 이름 제안은 `https://packages.typst.org/preview/index.json`에 대한 DNS와 네트워크 접근이 필요하다. 이미 받은 패키지로 CLI 컴파일할 수 있는지 따로 확인한다. |
| 헤드리스 검사 중 권한 오류 | Neovim 플러그인 캐시, 로그, Mason 도구 및 미리보기 바이너리 경로에 쓰기 권한이 있는지 확인한다. 제한된 실행 환경에서는 테스트 전용 XDG 데이터·캐시·상태 디렉터리를 쓰고 미리보기에는 루프백 연결을 허용한다. |

LSP 세부 로그 위치는 `:lua print(vim.lsp.log.get_filename())`로 확인한다. 플러그인 상태는 `:Lazy`, 도구 설치는 `:Mason`, 저장 포맷은 `:ConformInfo`에서 본다.

## Markdown 코드 블록을 열 때 Treesitter `range` 오류

Neovim 0.12.7에서 Lua 코드 펜스가 있는 Markdown을 열면 `render-markdown.nvim`의 비동기 렌더링과 Treesitter 파싱에서 `attempt to call method 'range' (a nil value)`가 재현됐다. `/usr/bin/nvim`과 `/usr/share/nvim/runtime/lua/vim/treesitter.lua`는 둘 다 Arch의 `neovim 0.12.7-1` 패키지에 속하고, 실제 `VIMRUNTIME`은 `/usr/share/nvim/runtime`이다. Markdown과 Markdown inline 파서는 `tree-sitter-markdown 0.5.3-2` 패키지의 ABI 15 파서다.

`nvim-treesitter` master `cf12346a`의 Markdown injection query는 코드 펜스 언어를 고르기 위해 `#set-lang-from-info-string!` directive를 사용한다. Neovim 0.12에서는 캡처가 `TSNode[]`인데 기존 directive가 단일 `TSNode`로 읽어 오류가 났다. `render-markdown.nvim` 8.15.0, main `d0eec755`는 이 파싱을 요청하는 쪽이다. [nvim-treesitter 이슈 #8618](https://github.com/nvim-treesitter/nvim-treesitter/issues/8618) · [render-markdown.nvim 이슈 #663](https://github.com/MeanderingProgrammer/render-markdown.nvim/issues/663)

[플러그인 설정](../nvim/lua/plugins/init.lua)에서 Treesitter 초기화 직후 해당 directive만 다시 등록한다. 캡처의 첫 노드에서 언어 이름을 읽고 기존 파일 유형 검색과 언어 별칭을 사용한다. 고정 리비전과 설치된 파서는 그대로 사용한다. 이후 Treesitter 브랜치나 Markdown 쿼리를 바꿀 때 해당 directive를 여전히 사용하는지 확인한다.

- `pacman -Qo /usr/bin/nvim /usr/share/nvim/runtime/lua/vim/treesitter.lua`와 `:echo $VIMRUNTIME`으로 실제 런타임을 확인한다.
- `:lua print(vim.inspect(vim.treesitter.query.get_files("markdown", "injections")))`로 실제 injection query 경로를 확인한다. `:checkhealth render-markdown`에서 parser와 플러그인 상태를 확인한다.
- Lua 코드 펜스가 있는 Markdown 문서를 새 Neovim 프로세스에서 열고 `:lua vim.treesitter.get_parser():parse(true)`를 실행한다. `:messages`에 `range` 오류가 없어야 하고, 코드 강조와 인라인 렌더링이 보여야 한다. 브라우저 미리보기는 `:MarkdownPreview`로 열고 `:MarkdownPreviewStop`으로 닫는다.

## Typst 컴파일, 미리보기와 PDF

- **템플릿을 찾지 못함.** `~/typst/.typst-root`와 `~/typst/templates/lib.typ`를 확인하고 `typst compile --root "$HOME/typst" "$HOME/typst/test/main.typ"`로 다시 컴파일한다. 편집기와 CLI 진단이 다르면 Tinymist의 LSP 루트도 확인한다.
- **수식에서 `unknown variable: hbar`.** 공유 템플릿을 import하고 `#hbar`를 수식 안에서 사용하거나 기본 기호 `planck`를 사용한다. 이 템플릿의 `bra`, `ket`, `braket`도 공유 import로 제공된다.
- **PDF가 업데이트되지 않음.** `:w`를 실행한 다음 소스 옆 PDF의 수정 시각과 컴파일 진단을 확인한다. 오류가 있으면 먼저 CLI에서 정확한 줄을 확인한다. 미리보기는 저장 전 버퍼도 보지만 자동 PDF는 저장 이벤트를 사용한다.
- **문서가 예상과 다른 테마로 열림.** `#show: notes`는 다크, `#show: report`와 `#show: slides`는 라이트다. `colors`를 확인하고 직접 지정한 `text(fill: ...)`이나 환경의 `colors` 인수가 있는지 검색한다. 발표의 다크 팔레트에서는 대비를 위해 기본 코드 서식이 단색이다. [팔레트 설정](../../typst/docs/themes.md)
- **환경 번호나 링크가 예상과 다름.** Notes와 Report에서 장·절 및 `numbering-scope`를 확인한다. 환경 호출 뒤에 라벨을 붙이고 철자와 중복을 확인한다. [번호와 상호 참조](../../typst/docs/mathematical-environments.md#번호와-상호-참조)
- **Paper에서 인용 또는 전체 폭 그림이 예상과 다름.** `#bibliography(…)`의 파일 경로와 인용 키를 확인한다. 두 단 전체 폭 그림에는 `scope: "parent"`와 `placement: top` 또는 `bottom`을 함께 쓴다. [Paper 문제 해결](../../typst/docs/paper.md#revtex와의-차이-및-문제-해결)
- **과학 시각화 패키지를 찾지 못함.** 워크스페이스 루트와 Typst 버전을 확인하고, 최초 다운로드에서 DNS 오류가 나면 Universe 연결을 확인한다. 이미 받은 별도 캐시는 `--package-cache-path <경로>`로 지정할 수 있다. [패키지 문제 해결](../../typst/docs/packages/README.md#문제-해결)
- **미리보기가 시작되지 않음.** 문서에 이름을 지정해 저장하고 `:TypstPreview`를 실행한다. `xdg-open`과 기본 브라우저를 확인한다. `websocat`을 찾지 못하면 시스템 바이너리를 설치하거나 네트워크가 가능한 상태에서 `:TypstPreviewUpdate`를 실행한다. 플러그인 캐시를 기록할 권한도 필요하다.
- **미리보기의 커서 추적이 보이지 않음.** 컴파일된 본문 텍스트의 가운데로 커서를 옮기고 `:TypstPreviewFollowCursor` 또는 `:TypstPreviewSyncCursor`를 사용한다. 빈 줄과 일부 문법 요소에는 미리보기에서 대응할 위치가 없다. 서버를 중지해도 브라우저 탭은 직접 닫아야 할 수 있다.
- **Zathura가 PDF를 못 엶.** `command -v zathura`, `pacman -Q zathura zathura-pdf-poppler`, `zathura --version`을 확인한다. 현재 시스템에 설치하려면 로컬 터미널에서 `sudo pacman -S --needed zathura zathura-pdf-poppler`를 실행한다. 이후 Typst에서 `:w`와 `<leader>to`를 순서대로 실행한다.
- **한글이 깨지거나 글꼴 경고가 발생함.** `typst fonts | rg 'Libertinus|Noto Serif CJK KR'`로 사용 가능한 이름을 확인한다. PDF에 사용된 글꼴은 `pdffonts <file.pdf>`로 확인한다.

## Kime 설정 복구

`kime-check`의 `Loading config path`와 `Config file`을 확인한다. `!Toggle` 값에서 `S-Space`가 알 수 없는 값으로 표시되면 키 이름이 입력 상태 목록에 들어간 것이다. `S-Space`는 `global_hotkeys` 아래의 키로 지정하고 `!Toggle`에는 `Hangul`과 `Latin`을 지정한다.

설치 전 설정으로 되돌리려면 사용자 설정 디렉터리(기본값 `~/.config/kime`, 절대 경로로 지정한 `XDG_CONFIG_HOME`을 쓰면 그 아래의 `kime/`)에서 `ls -l -- config.yaml config.yaml.~*~`로 링크와 백업을 확인한다. 복구할 번호가 1이면 `mv -T -- config.yaml.~1~ config.yaml`을 실행한 뒤 데스크톱 세션에 다시 로그인한다.

## 복구와 업데이트

1. 문제가 생긴 뒤 바로 `git status --short`, `git diff`와 설치 버전을 기록한다. 미커밋 설정과 학술 원고를 별도 백업한다.
2. 플러그인 업데이트 가설을 검증할 때는 마지막으로 동작하던 `lazy-lock.json` 사본을 별도로 비교한다. 해당 버전으로 되돌리기로 결정하면 그 사본으로 lockfile을 복원한 뒤 `:Lazy restore`를 실행한다. Treesitter를 되돌렸다면 `:TSUpdate`로 파서를 맞춘다.
3. 설정을 되돌릴 때는 확인한 변경만 역으로 적용한다. 다른 파일의 기존 변경이 섞여 있으면 파일 전체를 덮어쓰거나 저장소를 초기화하지 않는다.
4. [Neovim과 Typst 검증](../SETUP.md#3-설치-검증) 및 관련 [Lean 검증](lean.md)을 다시 실행한다.

## 확인한 범위와 제한

- Neovim 시작, 기존 carbonfox와 대표 키, LuaLS·TypeScript·Compose·Dockerfile·clangd의 연결을 확인했다. 전체 비-Typst 플러그인의 기능 및 모든 언어 서버를 다시 시험한 것은 아니다.
- Typst의 파일 유형, Treesitter 강조 쿼리, Tinymist 단일 연결·재사용, 의미 토큰, 자동 완성, 진단, hover, 템플릿 정의 이동, typstyle 및 저장 PDF를 확인했다. CLI로 노트, 보고서, 발표를 컴파일하여 한글, 글꼴, 수식 및 정리 번호, 상호 참조와 배경 색상을 확인했다.
- 헤드리스 브라우저가 실제 미리보기를 렌더링하고 미저장 변경을 수신했으며, Neovim 본문의 선택한 커서 위치가 브라우저로 전달됐다. 데스크톱 기본 브라우저 자동 실행과 브라우저 클릭에서 편집기로 돌아오는 탐색은 별도로 검증하지 않았다.
- 임시 Zathura와 Poppler로 실제 데스크톱 PDF 렌더링에 성공했다. 시스템 설치는 로컬 `sudo` 인증 단계가 남아 있다.
- Lean 4.36.0에서 일반 Lake 라이브러리 빌드, 서버 연결과 Infoview를 확인했다. 기존 Lean 4.34.0 프로젝트에서 Mathlib 증명을 검사했다. 새 환경에서 Mathlib 전부를 내려받아 구축하는 시험은 수행하지 않았다.
