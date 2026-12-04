# Lean 4와 Neovim

## 도구 설치와 버전

Elan이 프로젝트의 `lean-toolchain`을 읽어 Lean과 Lake 버전을 고른다. 현재 Elan은 4.4.0이다. 새 일반 Lake 프로젝트는 Lean 4.36.0에서 확인했고, 기존 `~/mathematics_in_lean`은 Lean 4.34.0과 같은 버전의 Mathlib를 지정한다.

새 시스템에서 공식 설치 스크립트를 내려받아 확인한 뒤 실행한다. 설치 스크립트에서 셸 설정을 편집할지 선택할 수 있다. [공식 Elan 설치 방법](https://github.com/leanprover/elan#installation)

```sh
curl -fsSL https://elan.lean-lang.org/elan-init.sh -o elan-init.sh
sh elan-init.sh
```

그 후 zsh의 PATH에서 Elan의 실행 파일이 선택되는지 확인한다. 저장소의 사용자 `.zshrc`에는 `~/.elan/bin`을 PATH에 추가하는 설정이 있다.

```sh
export PATH="$HOME/.elan/bin:$PATH"
command -v elan lean lake
elan --version
elan toolchain list
elan toolchain install leanprover/lean4:v4.36.0
lean +leanprover/lean4:v4.36.0 --version
lake +leanprover/lean4:v4.36.0 --version
```

기존 프로젝트는 그 디렉터리에서 `cat lean-toolchain`, `lean --version`, `lake --version`을 실행해 실제 사용 버전을 확인한다.

## 새 프로젝트와 증명

다음 예제의 `LeanStudy` 디렉터리는 새 이름으로 선택한다.

```sh
lake +leanprover/lean4:v4.36.0 new LeanStudy lib
cd LeanStudy
lake build
```

프로젝트 루트에 `Proof.lean`을 만들고 커서를 `by` 또는 전술 줄에 둔다.

```lean
example (n : Nat) : n + 0 = n := by
  exact Nat.add_zero n
```

```sh
lake env lean Proof.lean
nvim Proof.lean
```

새 파일을 프로젝트 빌드에도 포함하려면 소스를 라이브러리 디렉터리에 두고 루트 모듈에서 import한다. `lake build`는 프로젝트의 기본 타깃과 그 의존성을 빌드한다. 단일 파일의 검사에는 `lake env lean <file>`을 사용한다.

## Mathlib 프로젝트

Mathlib가 필요한 새 프로젝트라면 `lake new LeanStudy math` 템플릿을 사용할 수 있다. 이 절차는 네트워크와 캐시 공간이 필요하다. 프로젝트가 만들어진 뒤 `lean-toolchain`, `lakefile.toml` 또는 `lakefile.lean`, `lake-manifest.json`을 확인한다.

```sh
cd LeanStudy
lake exe cache get
lake build
```

```lean
import Mathlib

example (x : ℝ) : 0 ≤ x ^ 2 := by
  positivity
```

기존 Mathlib 프로젝트에서는 toolchain과 Mathlib 리비전을 함께 관리한다. 업데이트 전에 두 설정과 manifest를 보존하고, 프로젝트별 빌드 및 증명 검증을 다시 실행한다. 현재 작업에서는 기존 프로젝트의 Mathlib 가져오기와 위 증명 예제를 확인했다. 새 Mathlib 프로젝트를 처음부터 다운로드하는 과정은 별도로 검증하지 않았다. [Lean 프로젝트 관리](https://leanprover-community.github.io/install/project) · [Lake 참조](https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Lake/)

## Infoview

`*.lean`을 열면 기존 `lean.nvim` 설정이 `leanls`와 Infoview를 활성화한다. 목표나 가정이 어떻게 바뀌는지 보려면 `by` 아래 전술을 차례로 작성하고 커서를 옮긴다. 일반 Lean 프로젝트에서 LSP 한 개, `leaninfo` 버퍼 자동 열기와 권장 키 설치를 확인했다.

- `:LeanInfoviewToggle` 또는 `\i`로 Infoview를 열고 닫는다. `\<Tab>`으로 해당 창으로 이동한다.
- `K`로 대화형 hover를 열고 `\x`로 현재 목표 위치를 고정한다.
- 서버를 다시 연결해야 할 때 `:LeanRestartFile` 또는 `\r`을 사용한다. 커서를 Unicode 기호에 올리고 백슬래시를 두 번 눌러 입력 약어를 조회할 수 있다. 예를 들어 Insert 모드의 `\forall`은 Lean 약어이며 후속 구분 키를 입력하면 적용된다. 실제 설치된 키 전체는 [키 바인딩](keybindings.md#lean)을 참고한다.
