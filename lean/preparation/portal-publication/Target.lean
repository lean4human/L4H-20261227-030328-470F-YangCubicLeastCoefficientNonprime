import Mathlib.Data.Finset.Card
import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Prime.Defs

def yangExactCount (k n : ℕ) : Prop :=
  ∃ S : Finset (ℤ × ℤ), S.card = n ∧
    ∀ x y : ℤ, (x, y) ∈ S ↔ 0 ≤ y ∧ y ^ 2 = x ^ 3 - (k : ℤ) * x + 1

def yangFirstCount (n k : ℕ) : Prop :=
  0 < k ∧ yangExactCount k n ∧
    ∀ j : ℕ, 0 < j → j < k → ¬ yangExactCount j n

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 3 < n → yangFirstCount n k → ¬ k.Prime
