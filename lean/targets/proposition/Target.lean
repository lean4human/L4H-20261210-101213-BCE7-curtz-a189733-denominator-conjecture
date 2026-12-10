import Mathlib.Data.Rat.Lemmas

/-- The entry at row m and column m + k of the upper triangular array. -/
def curtzA189733Triangle : ℕ → ℕ → ℚ
  | _, 0 => 0
  | m, 1 => (-1) ^ m / (m + 1)
  | m, k + 2 => curtzA189733Triangle m (k + 1) + curtzA189733Triangle (m + 1) k
termination_by _ k => k

/-- The positive reduced denominator in row zero. -/
def curtzA189733Denominator (n : ℕ) : ℕ := (curtzA189733Triangle 0 n).den

def wishpool_target_prop : Prop :=
  ∀ k : ℕ,
    (curtzA189733Denominator (6 * k), curtzA189733Denominator (6 * k + 1),
      curtzA189733Denominator (6 * k + 2), curtzA189733Denominator (6 * k + 3),
      curtzA189733Denominator (6 * k + 4), curtzA189733Denominator (6 * k + 5)) =
    (1, 3 * k + 1, 2 * k + 1, 3 * k + 2, 1, 6 * k + 6)
