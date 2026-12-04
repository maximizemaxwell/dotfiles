# dotfiles 작업 지침

이 지침은 dotfiles 저장소와 하위 디렉터리에서 작업하는 AI 에이전트에게 적용한다.

- 변경 전에 `git status --short`, 관련 diff, 설정의 실제 로드 경로와 설치 버전을 확인한다. 기존 미커밋 변경과 추적되지 않는 사용자 파일을 의도된 작업으로 취급한다.
- NvChad의 carbonfox 테마, 투명 배경, 기존 플러그인, 키맵, 언어별 설정과 작업 흐름을 보존한다. 요청을 충족하는 범위에서 현재 구조를 수정한다. 근거 없는 설정 교체, 재구축, 디렉터리 이동과 정리를 금지한다.
- `nvim/`은 Neovim 설정이다. 현재 Typst 문서와 템플릿은 별도 작업 공간인 `~/typst`에 있다. `test/`는 검증용으로 사용하고 실제 연구 문서는 그와 나란한 프로젝트 디렉터리에 둔다.
- 시스템 설치에 `sudo`가 필요하거나 주요 구조 변경, 파일 삭제, Git 이력 변경이 필요하면 먼저 사용자에게 확인한다. 사용자 요청 없이 커밋, 푸시, 초기화, 정리를 실행하지 않는다.
- 설정 변경과 관련 문서 변경은 같은 작업으로 진행한다. 설치·버전·재현 절차는 [SETUP.md](SETUP.md), 기능과 설정 파일은 [docs/neovim.md](docs/neovim.md), [docs/typst.md](docs/typst.md), [docs/lean.md](docs/lean.md)에 반영한다. 키 변경은 [docs/keybindings.md](docs/keybindings.md), 오류와 복구 절차는 [docs/troubleshooting.md](docs/troubleshooting.md)에 기록한다. 문서는 한국어로 유지하고 경로, 명령과 기술 이름은 원문을 사용한다.
- 완료 전에 실제 진입점으로 테스트한다. Neovim 시작, 변경한 파일 유형과 기존 관련 유형의 동작, 키맵 범위 등을 확인한다. Typst 변경은 실제 CLI 컴파일과 해당하는 LSP·저장·미리보기 동작을 확인한다. Lean 변경은 프로젝트 toolchain으로 `lake build` 또는 `lake env lean <file>`을 실행하고, 편집기 변경은 `leanls` 및 Infoview 동작을 확인한다.
- 결과에 테스트한 환경과 명령, 기존에 있던 변경, 재현한 오류, 확인하지 못한 범위를 기록한다. 문서의 코드 예제, 명령, 키, 링크는 구현 또는 실제 실행 결과와 대조한다.
