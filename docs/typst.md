# Typst 학술 작업 공간

```text
~/typst/
├── .typst-root
├── SETUP.md
├── docs/
├── templates/
│   ├── core/{palette,typography,symbols,numbering}.typ
│   ├── components/{environment,theorem,proof,callout,exercise,figures}.typ
│   ├── notes.typ
│   ├── report.typ
│   ├── slides.typ
│   ├── paper.typ
│   ├── packages/
│   └── lib.typ
├── test/{main,report,slides,environments,paper}.typ
├── test/paper.bib
├── test/packages/
├── quantum-chaos/
└── quantum-information/
```

실제 문서는 주제별 디렉터리에 둔다. `test/`는 예제와 재현에 사용한다. 새 주제를 시작할 때는 작업 공간의 다른 프로젝트와 나란히 디렉터리를 만든다.

## 컴파일 루트

Neovim은 상위의 `.typst-root`를 먼저 찾고, 없다면 가장 가까운 `typst.toml` 또는 Git 저장소 메타데이터가 있는 디렉터리를 사용한다. 표시 파일이 보이지 않으면 원본 문서의 디렉터리를 사용한다. Tinymist가 이 값을 LSP 루트로 받고, 브라우저 미리보기는 같은 값을 `--root` 인수로 받는다. CLI에서는 루트를 직접 전달한다.

```sh
cd ~/typst
typst compile --root . test/main.typ
```

`/templates/lib.typ`처럼 슬래시로 시작하는 Typst import는 컴파일 루트 기준이다. 셸의 현재 디렉터리가 바뀌어도 `typst compile --root "$HOME/typst" "$HOME/typst/test/main.typ"`처럼 명시할 수 있다. [Typst 경로와 프로젝트 루트](https://typst.app/docs/reference/foundations/path/)

## 편집과 미리보기

1. `nvim ~/typst/test/main.typ`로 시작한다. `:LspInfo`에서 `tinymist`가 버퍼에 한 번 연결됐는지 확인한다. Treesitter 강조와 Tinymist 의미 강조가 함께 작동한다.
2. Insert 모드에서 수식 안에 `alp`를 입력하고 `<C-Space>`로 후보를 불러 `alpha`를 고른다. 코드 문맥의 `#tex`는 `text`를, Touying import의 `config-col`은 `config-colors`를 제안한다. 패키지 이름 완성에는 Typst 패키지 인덱스 접근이 필요하다.
3. `K`로 함수 문서를 확인하고 `gd`로 공유 템플릿의 정의를 연다. `:lua vim.diagnostic.open_float()`로 컴파일 진단을 자세히 본다.
4. 이름이 있는 문서를 한 번 저장한 뒤 `<leader>tp`로 브라우저 미리보기를 연다. 본문을 변경하고 저장하기 전에 브라우저가 갱신되는지 확인한다. 본문 텍스트로 커서를 옮기거나 `:TypstPreviewSyncCursor`를 실행해 브라우저에서 해당 위치로 이동한다. `<leader>tp` 또는 `<leader>ts`로 미리보기 서버를 중지한다. 발표 파일을 슬라이드 모드로 보려면 `:TypstPreview slide`를 쓴다.
5. `<leader>tf`로 내장 typstyle 포맷을 요청한다. 포맷 옵션은 들여쓰기 2칸, 너비 80, 산문 줄바꿈 유지다. `:w`는 Conform의 폴백 포맷 절차를 거치고 Tinymist가 같은 디렉터리에 `이름.pdf`를 생성한다. 내용에 오류가 있으면 수정을 마친 뒤 다시 저장한다.
6. 시스템에 Poppler 백엔드를 포함한 Zathura를 설치한 뒤 `<leader>to`로 PDF를 연다. 모든 키는 [키 바인딩](keybindings.md#typst)을 참고한다.

자동 완성에서 LSP가 전달한 스니펫은 기존 LuaSnip 연동으로 확장된다. 저장소에서 별도의 Typst 편집기 스니펫 파일을 정의하지 않는다. 반복할 수학 표기와 문서 양식은 공유 Typst 함수로 재사용할 수 있다.

## 양식과 의미 색상

Notes는 다크, Report와 Slides는 라이트로 시작한다. 세 양식 모두 `colors`에서 `dark-palette` 또는 `light-palette`를 받는다. 예를 들어 다크 발표는 `#show: slides.with(colors: dark-palette)`를 사용한다. 팔레트는 수학 환경 제목·번호와 `#foundation[…]`, `#result[…]`에 자동으로 적용된다.

- Notes의 `body-size`와 Paper의 `line-spacing`, `heading-spacing`, `environment-spacing`은 문서의 show rule에서 바꾼다. [Notes 글씨 크기](../../typst/docs/themes.md#notes-글씨-크기) · [Paper 간격](../../typst/docs/paper.md#글줄과-블록-간격)
- 양식별 시그니처, 팔레트 값과 재사용 예제는 작업 공간에서 관리한다. [양식과 테마](../../typst/docs/themes.md)
- 번호 범위, 라벨과 상호 참조, 증명, 연습문제, 수학 표기는 기술 문서에서 확인할 수 있다. [수학 환경과 표기](../../typst/docs/mathematical-environments.md)
- Paper는 2단 원고, 공유 수학 환경과 숫자 인용을 제공한다. 편집기에서 `~/typst/test/paper.typ`를 열면 `paper.bib`가 같은 디렉터리에서 해석된다. [Paper 양식과 완성 예제](../../typst/docs/paper.md)
- Touying 발표의 제목, 오버레이, 코드, 표와 팔레트 설정은 발표 문서에 정리했다. [Slides와 Touying](../../typst/docs/slides.md)
- 과학 그림 문서는 CeTZ, Fletcher, Quill, Lilaq를 선택적으로 가져온다. 최초 빌드는 네트워크가 되는 곳에서 수행해 캐시를 생성한다. [패키지 경로와 예제](../../typst/docs/packages/README.md)
- 환경 번호와 팔레트 조합별 명령은 검증 기록에 있다. [변경 이력](../../typst/docs/CHANGELOG.md)

## 문제 해결

CLI에서 문서를 먼저 컴파일하면 템플릿 오류와 편집기 진단을 구분하기 쉽다. 발표 import 오류는 Touying 0.8.0을 사용할 수 있는지 확인한다. 색상이나 참조가 예상과 다르면 아래 안내를 확인한다. [Typst 문제 해결](troubleshooting.md#typst-컴파일-미리보기와-pdf)
