# Lean 4 수학 템플릿

Lean 4로 수학적 정의와 정리를 작성하고 증명을 검증하기 위한 프로젝트 템플릿이다. [mathlib](https://github.com/leanprover-community/mathlib4)의 수학 라이브러리를 사용하며, 시작 예제로 자연수 덧셈 교환법칙과 정수의 다항식 항등식을 포함한다.

## 시작하기

Git과 [Elan](https://lean-lang.org/install/)을 설치한 뒤 저장소를 내려받아 프로젝트 루트에서 실행한다.

```bash
lean --version
lake --version
lake exe cache get
lake build
```

Elan은 `lean-toolchain`에 지정된 Lean 4.36.0을 선택한다. Lake는 프로젝트의 빌드와 의존성을 관리하며, `lake-manifest.json`은 mathlib과 하위 의존성의 정확한 리비전을 기록한다. 처음에는 도구 모음과 의존성, 미리 빌드된 mathlib 캐시를 내려받으므로 네트워크와 저장 공간이 필요하다. `lake update`는 의존성 리비전을 변경할 수 있다.

## 수학 정리 작성하기

`MathNotes/` 아래에 Lean 파일을 추가한다. 예를 들어 `MathNotes/Arithmetic.lean`에 다음과 같이 쓸 수 있다.

```lean
module

import Mathlib.Tactic

example (a b : ℕ) : a + b = b + a := by
  exact Nat.add_comm a b
```

새 파일을 기본 빌드에 포함하려면 `MathNotes.lean`에 `import MathNotes.Arithmetic`을 추가하고 `lake build`를 실행한다. 개별 파일은 다음처럼 검사할 수 있다.

```bash
lake env lean MathNotes/Arithmetic.lean
```

VS Code에서 Lean 4 확장(`leanprover.lean4`)을 설치하면 Lean InfoView로 증명 목표와 오류를 확인할 수 있다.

## 프로젝트 구성

- `MathNotes.lean`: 기본 라이브러리의 루트 모듈. 기본 빌드에 포함할 모듈을 import한다.
- `MathNotes/SmokeTest.lean`: Lean과 mathlib 동작을 확인하는 예제.
- `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`: 프로젝트, 의존성 및 Lean 버전 설정.
- `.lake/`: 내려받은 의존성과 빌드 결과. Git에 포함하지 않는다.
- `AGENTS.md`: 프로젝트 작업 및 Lean 형식화 지침.

## 라이선스

[LICENSE](LICENSE)를 참고한다.
