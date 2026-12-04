# Neovim 구성

`~/.config/nvim`은 `~/dotfiles/nvim`을 가리킨다. `init.lua`가 lazy.nvim으로 NvChad와 사용자 플러그인을 먼저 로드한 뒤 base46 캐시, 옵션, 자동 명령과 키를 적용한다. 자세한 [설치](../SETUP.md)와 [키 바인딩](keybindings.md)을 참고한다.

| 파일 | 역할 |
| --- | --- |
| [init.lua](../nvim/init.lua) | Space를 leader로 설정한다. 시스템 클립보드, Compose 파일 이름 검출, lazy.nvim 부트스트랩과 NvChad 초기화를 담당한다. |
| [lua/chadrc.lua](../nvim/lua/chadrc.lua) | carbonfox 테마와 `Normal`, `NonText` 투명 배경을 설정한다. |
| [lua/options.lua](../nvim/lua/options.lua) | NvChad 옵션과 Copilot 제안 색상을 설정한다. |
| [lua/mappings.lua](../nvim/lua/mappings.lua) | NvChad 키를 로드하고 명령 모드, Insert 탈출, Copilot, 주석 키를 추가한다. |
| [lua/configs/lazy.lua](../nvim/lua/configs/lazy.lua) | lazy.nvim의 지연 로드 기본값과 UI, 내장 플러그인 로드 옵션을 설정한다. |
| [lua/plugins/init.lua](../nvim/lua/plugins/init.lua) | 플러그인 목록, 로드 이벤트, 의존성을 정의한다. |
| [lua/configs/lspconfig.lua](../nvim/lua/configs/lspconfig.lua) | NvChad LSP 기본값과 Neovim 네이티브 서버 설정을 연결한다. |
| [lua/configs/conform.lua](../nvim/lua/configs/conform.lua) | 파일 유형별 포맷터와 `BufWritePre`에서 사용하는 포맷 폴백을 정의한다. |
| [lua/configs/typst.lua](../nvim/lua/configs/typst.lua) | Tinymist와 미리보기가 공유하는 컴파일 루트를 계산한다. |
| [after/ftplugin/typst.lua](../nvim/after/ftplugin/typst.lua) | Typst 버퍼 전용 키를 설치하고 파일 유형이 바뀔 때 해제한다. |
| [lua/plugins/lean.lua](../nvim/lua/plugins/lean.lua) | Lean 파일에서 `lean.nvim`을 로드하고 권장 키와 Infoview 자동 열기를 설정한다. |
| [lazy-lock.json](../nvim/lazy-lock.json) | 설치할 플러그인 리비전을 기록한다. |
| [.stylua.toml](../nvim/.stylua.toml) | Lua 설정에서 사용할 StyLua 스타일을 정의한다. |

## 주요 플러그인

| 플러그인 | 기능과 연결 |
| --- | --- |
| NvChad / UI / base46 | 옵션, 버퍼 표시, 상태 표시줄, 테마, 기본 키와 진단 UI를 제공한다. |
| lazy.nvim | NvChad와 저장소의 플러그인 선언을 병합하고 이벤트별로 로드한다. |
| nvim-lspconfig / Mason | 서버별 기본값과 도구 설치 UI를 제공한다. Neovim이 서버를 활성화한다. |
| nvim-treesitter | 설치된 언어 파서와 강조 쿼리를 제공한다. Typst가 설치 목록에 포함된다. |
| nvim-cmp / cmp-nvim-lsp / LuaSnip / friendly-snippets | Insert 모드 자동 완성, LSP 스니펫 확장과 범용 스니펫을 제공한다. 버퍼와 경로 소스도 사용한다. |
| conform.nvim | 명시한 CLI 포맷터를 우선 사용하고 가능한 경우 LSP로 폴백한다. |
| typst-preview.nvim | Tinymist의 별도 preview 프로세스와 websocat으로 브라우저 렌더링을 갱신한다. |
| lean.nvim / Plenary / Telescope | Lean 서버와 Infoview를 연동한다. |
| rustaceanvim | Rust 전용 LSP 연동을 담당한다. |
| render-markdown.nvim / markdown-preview.nvim / image_preview.nvim | 편집기 안의 Markdown 렌더링, 브라우저 Markdown 미리보기, 이미지 미리보기를 제공한다. |
| alpha-nvim / gobaek.nvim | 대시보드 플러그인 선언과 `:Gobaek` 명령을 제공한다. |
| Copilot / Korean-IME.nvim / aider.nvim | Copilot 제안, 한영·한자 입력, Aider 연동을 담당한다. |
| mason-nvim-dap / nvim-dap | codelldb, delve를 관리하고 Python 디버그 어댑터 설정을 사용한다. |

전이 의존성을 포함한 실제 설치 목록은 `:Lazy`에서 확인한다. Typst와 Lean의 기능 검증 및 일부 대표 언어의 LSP 연결 검증을 수행했다. 위 표의 모든 플러그인 기능을 개별 실행한 것은 아니다.

## LSP와 포맷

- 원래 NvChad의 `User FilePost` 로드를 사용한다. 첫 `*.typ` 파일을 바로 열거나 헤드리스로 열 때도 LSP가 붙도록 `BufReadPre`, `BufNewFile`에 Typst 패턴을 추가했다. 서버를 추가할 때는 `vim.lsp.config`와 `vim.lsp.enable`을 사용한다.
- 기본 서버 목록은 HTML, CSS, Go, C/C++, TypeScript, Python, ESLint, Luau, TeX, Julia, Assembly, Docker Compose, Dockerfile을 포함한다. LuaLS는 NvChad 기본값에서 활성화된다. Compose는 `docker-compose-langserver --stdio`를 쓰고 TypeScript는 `ts_ls`를 쓴다. Mason의 `julia-lsp`가 있으면 루트 경로를 인수로 넘긴다. Solidity는 Nomic Foundation 실행 파일이 있으면 해당 서버를, 없으면 설치된 `solidity-ls`에 해당하는 서버를 선택한다.
- `formatters_by_ft`에는 Lua의 StyLua, CSS·HTML·JSON의 Prettier, Python의 Ruff, C++의 clang-format, Go의 gci가 있다. 500ms의 저장 포맷 제한과 LSP 폴백이 적용된다. Typst는 Tinymist 내장 typstyle을 사용한다.
- `:LspInfo`에서 버퍼에 연결된 서버를 보고 첫 저장 이후 `:ConformInfo`에서 실제 포맷터를 확인한다. `:lua vim.diagnostic.open_float()`로 커서 위치의 진단을 펼친다.
- Typst는 NvChad가 기본적으로 비활성화하는 LSP semantic tokens를 유지한다. 다른 LSP는 기존 NvChad 기본값을 사용한다.

## 유지보수

1. `git status --short`와 `git diff`를 검토한 뒤 `:Lazy update <plugin>`으로 필요한 플러그인부터 갱신한다.
2. Treesitter는 현재 master 브랜치의 고정 리비전을 사용한다. 해당 플러그인을 갱신한 뒤 `:TSUpdate`로 플러그인과 파서 리비전을 맞춘다. 개별 Typst 파서만 갱신하려면 `:TSUpdate typst`를 쓴다.
3. 포맷터는 `conform.lua`, 서버와 실행 옵션은 `lspconfig.lua`, 새 플러그인은 `lua/plugins/`에 추가한다. 언어 전용 키는 버퍼 범위를 설정한다.
4. `:verbose nmap <키>`로 충돌을 확인한다. 설정 변경 후 [설치 검증](../SETUP.md#3-설치-검증)을 실행하고 관련 문서를 갱신한다.
