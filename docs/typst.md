# Typst 학술 작업 공간

```text
~/typst/
├── .typst-root
├── SETUP.md
├── templates/
│   ├── core/{palette,typography,symbols,numbering}.typ
│   ├── components/{environment,theorem,proof,callout,exercise,figures}.typ
│   ├── notes.typ
│   ├── report.typ
│   ├── slides.typ
│   └── lib.typ
├── test/{main,report,slides,environments}.typ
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

| 양식 | 기본 팔레트 | 수학 환경 번호 |
| --- | --- | --- |
| `notes` | 다크 | 절 기준 |
| `report` | 라이트 | 절 기준 |
| `slides` | 다크, Touying 0.8.0 | 발표 전체에서 종류별 연속 번호 |

세 양식 모두 `colors: dark-palette` 또는 `colors: light-palette`를 받을 수 있다. 환경과 인라인 강조에는 해당 팔레트가 자동으로 적용된다. `environment-language`는 수학 환경의 제목과 참조 이름을 정한다. 기본값은 `"ko"`이고 영문 문서에는 `"en"`을 쓴다. 본문 글꼴과 언어 설정은 기존과 같다.

| 역할 | 다크 | 라이트 | 적용 |
| --- | --- | --- | --- |
| 기초 | `#B69CFF` | `#5938A2` | 정의·공리·가정·표기·관례·연습문제 제목, 정의하는 용어나 새 기호 |
| 추론 | `#F5F5F5` | `#202026` | 일반 본문·중간 계산·증명·참고·예제·반례·풀이 |
| 결과 | `#FF9DCB` | `#9A3067` | 정리·보조정리·명제·따름정리·주장·추측·답 제목, 강조할 최종 결과 |
| 배경 | `#121212` | `#FFFFFF` | 페이지 |
| 테두리 / 보조 UI | `#303038` / `#92929F` | `#D9D9E1` / `#565662` | 테두리와 장식 요소 |

제목과 번호에 역할 색상을 적용하고 본문에는 기본 전경을 쓴다. `#foundation[용어]`와 `#foundation[$braket(u, v)$]`로 정의하는 항목을 표시한다. `#result[결론]`과 `$result(norm(v) <= 1)$`로 결과를 강조할 수 있다. 공리·가정·정리의 핵심 수식도 필요할 때 같은 방식으로 강조한다.

## 수학 환경 빠른 참조

| 역할 | 함수 | 번호 및 형식 |
| --- | --- | --- |
| 기초 | `definition`, `axiom`, `assumption`, `exercise` | 각각 독립 카운터 |
| 기초 | `notation`, `convention` | 번호 생략, 선택 제목 |
| 결과 | `theorem`, `lemma`, `proposition`, `corollary` | 정리 계열 카운터 공유 |
| 결과 | `claim`, `conjecture` | 각각 독립 카운터, 별도의 제목 이름 |
| 추론 | `example`, `counterexample` | 예제 계열 카운터 공유 |
| 추론 | `proof`, `remark` | 번호 생략, 이탤릭 제목. 증명 끝에 `□` |
| 추론 | `solution` | 번호 생략, 끝에 `■`, 연습문제 참조 가능 |
| 결과 | `answer` | 번호 생략, 최종 답 강조, 연습문제 참조 가능 |

- 번호가 있는 환경과 `notation`, `convention`은 `#함수[본문]` 또는 `#함수[제목][본문]`으로 호출한다. 번호가 있는 환경의 `colors: auto`는 현재 팔레트를 따른다. 기존 `#definition(colors: light-palette)[제목][본문]`, `#theorem(colors: light-palette)[제목][본문]` 호출도 지원한다.
- `proof(body, end: [□])`와 `solution(body, exercise: none, end: [■])`은 끝 기호를 자동으로 붙인다. 본문 끝에 이미 적은 `□` 또는 `■`는 한 번만 표시한다. 사용자 정의 끝 기호는 `end: [기호]`로 지정하고, 직접 배치하려면 `end: none`을 쓴다.
- `remark(body, colors: auto)`는 기본 전경과 이탤릭 제목을 사용한다. 기존의 명시적 팔레트 인수도 지원한다.
- `solution(body, exercise: <label>)`과 `answer(body, exercise: <label>)`은 연습문제 번호 링크를 제목에 추가한다.
- `answer(body, exercise: none, final: auto)`에서 기본값은 짧은 본문 전체를 결과색으로 표시한다. `final: [결과]`는 기본 전경의 설명 뒤에 결과를 강조해 붙인다. `final: none`으로 자동 강조를 끄고 본문 안에 `#result[…]`를 배치할 수 있다.

## 번호와 상호 참조

`=`는 장, `==`는 절, `===`는 소절이다. `notes`와 `report`는 `numbering-scope`를 받는다.

| 값 | 예시 | 번호 시작 위치 |
| --- | --- | --- |
| `"section"` | 정리 2.1.1 | 장과 절에서 시작. 해당 장의 첫 절 전에는 정리 2.1 형식 |
| `"chapter"` | 정리 2.1 | 장에서 시작. 같은 장의 절과 소절을 지나도 계속 증가 |
| `"global"` | 정리 1 | 문서 전체에서 종류별로 계속 증가 |

소절은 절 번호 범위에 포함된다. 번호가 있는 장과 절을 기준으로 환경 번호를 계산한다. 번호가 있는 상위 제목이 나오기 전의 환경에는 종류별 연속 번호를 붙인다. 장만 있는 보고서도 기본 설정에서 장 번호와 환경 번호를 조합한다.

환경 호출 바로 뒤에 `<label>`을 붙이고 본문에서 `@label`을 쓴다. 참조에는 대상의 종류와 번호가 표시되며 대상 위치로 이동하는 링크가 포함된다. 먼저 참조를 쓰고 대상을 나중에 정의해도 된다. `#ref(<label>, supplement: none)`은 번호만 표시한다. 수식·그림·제목 참조에는 Typst의 기존 규칙이 적용된다. [Typst 참조](https://typst.app/docs/reference/model/ref/)

## 사용 예제

```typst
#import "/templates/lib.typ": *
#show: report.with(title: [양자 정보 노트], numbering-scope: "section")

= 양자 상태
== 순수 상태

#definition[순수 상태][
  #foundation[순수 상태]는 정규화된 벡터 #foundation[$ket(psi)$]로 표현한다.
] <def-pure>

#theorem[시간 진화][
  자기수반 `H`가 생성하는 $U(t)$는
  #result[$braket(psi(t), psi(t)) = 1$]을 보존한다.
] <thm-evolution>

#proof[$U(t)^dagger U(t) = I$를 적용한다.]

#exercise[노름을 구하라][
  $ket(0) + ket(1)$의 노름을 구하라.
] <ex-norm>

#solution(exercise: <ex-norm>)[두 기저 벡터의 직교성을 이용한다.]
#answer(exercise: <ex-norm>)[$sqrt(2)$]

@def-pure 와 @thm-evolution 은 시간 진화의 출발점을 정한다.
```

다크 노트는 `#show: notes`, 라이트 발표는 `#show: slides.with(colors: light-palette)`를 사용한다. `hbar`는 `sym.planck` 별칭이고 `bra`, `ket`, `braket`은 수학 모드에서 쓴다. 그림은 `#academic-figure(body, caption: [설명]) <fig-label>`과 `@fig-label`로 연결한다.

## 환경 추가와 문제 해결

- 번호가 있는 환경은 `components/environment.typ`의 `numbered`에 카운터 종류, 한·영 이름, `"purple"`·`"foreground"`·`"pink"` 중 하나를 전달해 정의한다. 독립 카운터라면 `numbered-families`에 종류를 추가한다. 번호를 공유하려면 기존 종류를 사용한다. 새 함수는 `lib.typ`에서 공개한다. 번호가 없는 환경은 같은 파일의 `unnumbered`를 사용한다.
- 자체 양식에서는 `#show: math-environments.with(colors: light-palette, numbering-scope: "chapter")`를 적용하고 페이지·글꼴·제목 번호는 자체 양식에서 설정한다. `math-environments(body, colors: dark-palette, numbering-scope: "section", environment-language: "ko", compact: false)`는 환경 서식과 참조를 설치한다.
- 참조 오류가 나면 번호 있는 환경 호출에 라벨이 직접 붙었는지, 철자가 일치하는지, 라벨이 중복됐는지 확인한다. 환경을 추가 감싼 경우에는 라벨을 감싸는 바깥 요소에서 환경 호출로 옮긴다.
- 긴 환경은 노트와 보고서의 일반 본문에 둔다. 한 프레임의 공간을 넘는 발표 자료는 새 슬라이드 제목으로 나눌 수 있다. 발표에서 `*굵은 글씨*`는 현재 색을 유지하며, 색상 강조에는 `#foundation[…]`과 `#result[…]`를 쓴다. 번호가 갱신되지 않으면 해당 제목의 레벨과 번호 범위를 확인한다.
- 패키지나 글꼴 오류가 나면 Touying 0.8.0을 사용할 수 있는지, `typst fonts`에 Libertinus Serif와 Noto Serif CJK KR이 표시되는지 확인한다. 임포트 오류는 컴파일 루트부터 확인한다.

```sh
cd ~/typst
typst compile --root . test/environments.typ /tmp/typst-environments-dark.pdf
typst compile --root . --input theme=light test/environments.typ /tmp/typst-environments-light.pdf
typst compile --root . --input scope=chapter test/environments.typ /tmp/typst-environments-chapter.pdf
typst compile --root . --input scope=global test/environments.typ /tmp/typst-environments-global.pdf
```
