import Mathlib

def wishpool_target_prop : Prop :=
  let t : PowerSeries ℤ := PowerSeries.X
  let realizes (b k ell value : ℕ) : Prop :=
    ∃ (d a : ℕ) (vertices : Finset (Fin d → ℤ)),
      let points : Set (Fin d → ℝ) :=
        Set.image (fun x : Fin d → ℤ => fun i => (x i : ℝ)) (vertices : Set (Fin d → ℤ))
      let polytope := convexHull ℝ points
      let ehrhart : PowerSeries ℤ :=
        PowerSeries.mk fun j : ℕ =>
          (Nat.card {x : Fin d → ℤ //
            (fun i => (x i : ℝ)) ∈
              Set.image (fun y : Fin d → ℝ => (j : ℝ) • y) polytope} : ℤ)
      1 ≤ a ∧ affineSpan ℝ points = ⊤ ∧
        (1 - t) ^ (d + 1) * ehrhart =
          1 + PowerSeries.C (a : ℤ) * t ^ k + PowerSeries.C (b : ℤ) * t ^ ell ∧
        value = 1 + a + b
  ∃ optimum : ℕ → ℕ → ℕ → ℕ,
    ∀ b k ell : ℕ, 1 ≤ b → 1 ≤ k → k < ell → ell < 2 * k →
      let bound := optimum b k ell
      (∀ value : ℕ, realizes b k ell value → value ≤ bound) ∧
        (bound = 0 ∨ realizes b k ell bound)
