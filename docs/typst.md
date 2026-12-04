# Typst 학술 작업 공간

```text
~/typst/
├── .typst-root
├── SETUP.md
├── templates/
│   ├── core/{palette,typography,symbols}.typ
│   ├── components/{theorem,proof,callout,figures}.typ
│   ├── notes.typ
│   ├── report.typ
│   ├── slides.typ
│   └── lib.typ
├── test/{main,report,slides}.typ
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

## 양식과 수학 표기

| 양식 | 기본 테마 | 사용 예 |
| --- | --- | --- |
| `notes` | 다크 | 수식과 장·절 번호가 있는 학습 노트, 수리물리 정리 정리본 |
| `report` | 라이트 | 제목과 상호 참조가 있는 보고서, 연구 초안 |
| `slides` | 다크 | 16:9 Touying 0.8.0 발표 자료 |

양식의 `colors`에 `dark-palette` 또는 `light-palette`를 전달한다. 보고서처럼 라이트 테마를 사용하는 경우 `definition`, `theorem`, `remark`에도 같은 팔레트를 넘긴다. 본문과 수식, 증명, 예제에는 전경색을 사용한다. 정의와 새 개념은 보라색, 정리와 결과는 분홍색, 참고와 보충 설명은 회색이다.

| 다크 항목 | 색상 |
| --- | --- |
| 배경 / 전경 | `#121212` / `#F5F5F5` |
| 보라 / 분홍 | `#B69CFF` / `#FF9DCB` |
| 보충 / 테두리 | `#92929F` / `#303038` |

다음은 주제별 프로젝트에 저장할 수 있는 다크 노트의 최소 예제다. 보고서는 `#show: report.with(title: [제목])`을 적용할 수 있다.

```typst
#import "/templates/lib.typ": *
#show: notes

= 양자 상태의 진화

#definition[해밀토니언][상태의 시간 진화를 생성하는 연산자 $H$.]

$ ket(psi(t)) = exp(-i t H / #hbar) ket(psi(0)) $ <evolution>

#theorem[노름 보존][
  자기수반인 $H$가 생성한 유니터리 진화는
  $braket(psi(t), psi(t))$를 보존한다.
] <norm>

#proof[$U(t)^dagger U(t) = I$를 이용한다.]
#remark[@evolution 과 @norm 은 시간에 무관한 $H$를 가정한다.]
```

`hbar`는 `sym.planck` 별칭이다. `bra`, `ket`, `braket`은 대응하는 수학 괄호를 구성한다. `academic-figure(body, caption: [텍스트]) <label>`로 그림을 추가하고 `@label`로 참조한다. `test/main.typ`는 Hamilton 방정식과 Lyapunov 지수, `test/report.typ`는 유니터리성과 그림 참조, `test/slides.typ`는 Touying 발표를 검증한다. 제출 전에는 해당 분야와 기관의 제출 양식에 맞추고, 프로젝트의 진입 문서를 명시해 컴파일한다.
