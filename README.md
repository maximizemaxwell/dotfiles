# dotfiles

Arch Linux 계열에서 사용하는 zsh, tmux, WezTerm, Git, Neovim 및 Kime 설정이다. 현재 검증 환경은 EndeavourOS x86_64와 Neovim 0.12.7이다.

Neovim은 NvChad v2.5와 lazy.nvim을 사용하며 carbonfox 테마와 투명 배경을 적용한다. Typst 편집에는 Tinymist, Treesitter, typstyle, 브라우저 미리보기와 PDF 내보내기를 사용한다. Lean 4 문서는 Elan 및 Lake로 빌드하고 Neovim에서 Infoview로 증명 상태를 확인한다.

```text
dotfiles/
├── AGENTS.md
├── README.md
├── SETUP.md
├── docs/
│   ├── neovim.md
│   ├── typst.md
│   ├── lean.md
│   ├── keybindings.md
│   └── troubleshooting.md
├── kime/
│   └── config.yaml
├── nvim/
├── .zshrc
├── .tmux.conf
├── .gitconfig
└── wezterm.lua
```

Typst 작업 공간은 별도 경로인 `~/typst`에 있다. 공유 템플릿은 `~/typst/templates`, 예제는 `~/typst/test`에 두고 실제 연구 프로젝트는 `test`와 나란히 둔다.

## 빠른 시작

1. [설치와 검증](SETUP.md)에 따라 도구를 설치하고 `~/.config/nvim`을 이 저장소의 `nvim/`에 연결한다.
2. Neovim에서 `:Lazy install`, `:Lazy restore`, `:TSInstall typst`를 실행한다.
3. `~/typst` 작업 공간을 별도로 준비한 뒤 `nvim ~/typst/test/main.typ`로 예제를 연다.

## Kime

한영 전환은 Shift+Space만 사용하며, 한글과 영문 상태 아이콘은 모두 흰색이다. [Kime 설정 설치](SETUP.md#kime-설정-복원)에 따라 기존 설정을 백업하고 사용자 경로를 `kime/config.yaml`에 연결한다. 이전 설정으로 되돌릴 때는 [백업 복구 절차](docs/troubleshooting.md#kime-설정-복구)를 따른다.

## 상세 문서

- [Neovim 구성과 플러그인](docs/neovim.md)
- [Typst 프로젝트와 템플릿](docs/typst.md)
- [Lean 4, Lake, Mathlib 및 Infoview](docs/lean.md)
- [키 바인딩](docs/keybindings.md)
- [문제 해결과 복구](docs/troubleshooting.md)
- [문서 및 설정 유지보수 정책](AGENTS.md)
