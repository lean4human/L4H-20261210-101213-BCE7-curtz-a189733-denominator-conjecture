-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.OEISA189733DenominatorConjecture

open D5.S1.Recurrence.Residue

private theorem curtzTriangle_eq (m k : ℕ) :
    curtzA189733Triangle m k = OEISA189733DenominatorConjecture.triangle m k := by
  induction k using Nat.twoStepInduction generalizing m with
  | zero => rw [curtzA189733Triangle, OEISA189733DenominatorConjecture.triangle]
  | one => rw [curtzA189733Triangle, OEISA189733DenominatorConjecture.triangle]
  | more k ih ih' =>
    rw [curtzA189733Triangle, OEISA189733DenominatorConjecture.triangle, ih', ih]

private theorem curtzDenominator_eq (n : ℕ) :
    curtzA189733Denominator n = OEISA189733DenominatorConjecture.a n := by
  simp only [curtzA189733Denominator, OEISA189733DenominatorConjecture.a, curtzTriangle_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro k
  simpa only [curtzDenominator_eq] using OEISA189733DenominatorConjecture.result k
