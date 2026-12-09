import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Prod

/-- Edges of the Cartesian product of an m-vertex path and a c-vertex
cycle. For c = 2 the cycle is the single edge P₂. -/
def AdamaszekOddDenominator.adjacent {m c : ℕ}
    (u v : Fin m × Fin c) : Prop :=
  (u.2 = v.2 ∧ (u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val)) ∨
  (u.1 = v.1 ∧ u.2 ≠ v.2 ∧
    ((u.2.val + 1) % c = v.2.val ∨ (v.2.val + 1) % c = u.2.val))

/-- The alternating sum over all independent vertex sets, including the
empty set, equals one minus the Euler characteristic. -/
noncomputable def AdamaszekOddDenominator.wittenIndex (m c : ℕ) : ℤ := by
  classical
  exact ∑ S ∈ (Finset.univ : Finset (Fin m × Fin c)).powerset.filter
    (fun S => ∀ u ∈ S, ∀ v ∈ S, ¬ AdamaszekOddDenominator.adjacent u v),
    (-1 : ℤ) ^ S.card

/-- The ordinary generating series, beginning with m = 0. -/
noncomputable def AdamaszekOddDenominator.series (c : ℕ) : PowerSeries ℤ :=
  PowerSeries.mk (fun m => AdamaszekOddDenominator.wittenIndex m c)

/-- The n decreasing exponents are 8n-2, 8n-8, ..., 2n+4.
For n = 0 the product is empty. -/
noncomputable def AdamaszekOddDenominator.denominator (n : ℕ) : Polynomial ℤ :=
  (1 + Polynomial.X ^ 2) *
    ∏ i ∈ Finset.range n, (1 - Polynomial.X ^ (2 * (4 * n + 2 - 3 * (i + 1))))

/-- Adamaszek, Conjecture 1.4, first displayed equality.
The denominator is allowed to have common factors with the numerator. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ h : Polynomial ℤ,
    (AdamaszekOddDenominator.denominator n : PowerSeries ℤ) *
      AdamaszekOddDenominator.series (4 * n + 2) = (h : PowerSeries ℤ)
