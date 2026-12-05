# Neovim 키 바인딩

`<leader>`는 Space다. `<LocalLeader>`는 저장소에서 재정의하지 않으므로 기본값인 백슬래시다. 표의 키 이름은 Neovim 표기법을 사용한다.

## Kime

Kime의 한영 전환은 Shift+Space (`S-Space`)다. `global_hotkeys`를 직접 지정하면 설치된 버전의 기본 전역 키 맵을 대체한다. 한글 키, 오른쪽 Alt, Super+Space, Muhenkan, Esc는 Kime에서 한영 상태를 바꾸지 않는다. 한글 상태의 오른쪽 Ctrl, 한자 키, F9는 한자 입력에 사용한다.

## 사용자 공통 키

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `;` | 명령줄 모드로 들어간다. |
| Insert | `jk` | Normal 모드로 돌아간다. |
| Insert | `<C-l>` | 현재 Copilot 제안을 수락한다. |
| Visual | `<C-q>` | 선택한 줄 앞의 `//`, `#`, `--`를 하나 제거한다. |
| Visual | `<C-/>` | 선택한 줄 앞에 `//`를 붙인다. |
| Visual | `<C-#>` | 선택한 줄 앞에 `#`를 붙인다. |
| Visual | `<C-->` | 선택한 줄 앞에 `--`를 붙인다. |
| Normal, Insert, Visual, Select | `<F12>` | Korean-IME 한영 입력을 전환한다. |
| Insert | `<F9>` | Korean-IME을 로드한 뒤 한자로 변환한다. |
| Normal | `<leader>Ao` | Aider 창을 연다. |
| Normal | `<leader>Am` | Git 변경 파일을 Aider 문맥에 추가한다. |

주석 키는 원래 들여쓰기를 기준으로 동작한다. 일부 터미널은 `<C-/>`와 다른 Control 키를 같은 코드로 보낼 수 있다. 키가 입력되지 않으면 터미널의 키 전송을 확인한다. 이 저장소에는 `<C-s>` 사용자 키가 주석으로만 남아 있다.

## LSP와 자동 완성

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `gd`, `gD` | 정의, 선언으로 이동한다. |
| Normal | `K` | 커서의 문서를 연다. Lean은 대화형 hover를 사용한다. |
| Normal | `<leader>D` | 타입 정의로 이동한다. |
| Normal | `<leader>ra` | NvChad 이름 변경 기능을 연다. |
| Normal | `<leader>wa`, `<leader>wr`, `<leader>wl` | LSP 작업 폴더 추가, 제거, 목록을 실행한다. |
| Insert | `<C-Space>` | 완성 메뉴를 호출한다. |
| Insert | `<C-n>`, `<C-p>` | 다음, 이전 완성 후보를 선택한다. |
| Insert | `<C-d>`, `<C-f>` | 완성 항목 문서를 위, 아래로 스크롤한다. |
| Insert | `<C-e>`, `<CR>` | 완성 메뉴 닫기, 후보 확정을 수행한다. |
| Insert, Select | `<Tab>`, `<S-Tab>` | 완성 후보 또는 LuaSnip 위치를 앞뒤로 이동한다. |

NvChad의 다른 기본 키는 `<leader>ch` 또는 `:NvCheatsheet`에서 본다. 사용자 Copilot 설정은 Copilot의 Tab 매핑을 비활성화해 자동 완성과 스니펫용 Tab을 사용할 수 있게 한다.

## Typst

Typst 버퍼의 Normal 모드에서만 적용된다.

| 키 | 동작 |
| --- | --- |
| `<leader>tp` | `:TypstPreviewToggle`로 미리보기 시작·중지를 전환한다. |
| `<leader>ts` | `:TypstPreviewStop`으로 실행 중인 미리보기를 중지한다. |
| `<leader>tf` | 현재 버퍼를 Tinymist 내장 typstyle로 포맷한다. |
| `<leader>to` | 현재 문서와 같은 이름의 PDF를 Zathura로 연다. |

Paper의 두 단과 단일 칼럼은 문서의 `column-count`로 설정한다. PDF는 같은 `<leader>to`로 열 수 있다. [Paper](../../typst/docs/paper.md)

과학 그림 예제도 같은 Typst 버퍼 키를 사용한다. 처음 가져오는 패키지는 CLI로 한 번 컴파일해 캐시를 준비할 수 있다. [과학 시각화 검증](../../typst/docs/packages/README.md#실행과-검증)

발표를 슬라이드 모드로 미리 보려면 `:TypstPreview slide`를 실행한다. 페이지 팔레트는 Typst 양식의 `colors` 인수로 선택한다. [발표와 테마](../../typst/docs/slides.md)

확인한 설정에서 네 키와 동일한 전역 키는 발견되지 않았다. `:verbose nmap <leader>tp`를 Typst 버퍼와 Lua 버퍼에서 각각 실행하면 출처와 적용 범위를 확인할 수 있다.

## Lean

`lean.nvim`이 Lean 버퍼에 설정하는 권장 Normal 모드 키다. 백슬래시로 시작하는 키는 `<LocalLeader>`를 사용한다.

| 키 | 동작 |
| --- | --- |
| `\i`, `\<Tab>` | Infoview를 켜거나 끄고, Infoview 창으로 이동한다. |
| `\p` | Infoview 핀 업데이트를 일시 정지하거나 다시 시작한다. |
| `\x`, `\c` | 핀을 추가하거나 모두 지운다. |
| `\dx`, `\dc` | 비교용 핀을 설정하거나 지운다. |
| `\dd`, `\dt` | 자동 비교를 전환한다. 자동 비교를 끌 때 `\dd`는 비교용 핀을 지우고 `\dt`는 유지한다. |
| `\w`, `\W` | 위젯을 활성화하거나 비활성화한다. |
| `\v` | Infoview 표시 옵션을 연다. |
| `\s` | 첫 번째 Infoview 제안을 수락한다. |
| `\\` | 커서 아래 Unicode 기호의 Lean 약어를 조회한다. |
| `\r` | 현재 파일의 Lean 서버 처리를 다시 시작한다. |
| `K` | Lean용 대화형 hover를 연다. |

Infoview 전용 상호작용은 `:help lean.infoview`에서 본다. Typst와 Lean의 버퍼 로컬 키를 확인했다. `<C-l>`과 Korean-IME의 기능별 키는 보존했으며, 이 작업에서 Copilot 응답이나 터미널별 키 전송을 다시 검증하지 않았다.
