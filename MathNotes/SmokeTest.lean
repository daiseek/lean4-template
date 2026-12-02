module

import Mathlib.Tactic

/-! Lean과 mathlib의 기본 동작을 확인하는 예제다. -/

namespace MathNotes.SmokeTest

example (a b : ℕ) : a + b = b + a := by
  exact Nat.add_comm a b

example (a b : ℤ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  ring

end MathNotes.SmokeTest
