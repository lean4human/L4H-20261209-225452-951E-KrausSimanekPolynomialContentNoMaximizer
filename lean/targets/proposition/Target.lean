import Mathlib

open Set MeasureTheory

/-- A simple polygon with exactly n + 3 sides, indexed cyclically. -/
def KrausSimanek.IsSimplePolygon {n : ℕ} (v : Fin (n + 3) → ℂ) : Prop :=
  (∀ i j : Fin (n + 3), i ≠ j → j ≠ i + 1 → i ≠ j + 1 →
    Disjoint (segment ℝ (v i) (v (i + 1))) (segment ℝ (v j) (v (j + 1)))) ∧
  (∀ i : Fin (n + 3),
    segment ℝ (v i) (v (i + 1)) ∩ segment ℝ (v (i + 1)) (v (i + 2)) = {v (i + 1)}) ∧
  (∀ i : Fin (n + 3), ¬ Collinear ℝ {v i, v (i + 1), v (i + 2)})

/-- The bounded open region enclosed by a simple polygon. -/
def KrausSimanek.IsPolygonRegion (n : ℕ) (Ω : Set ℂ) : Prop :=
  ∃ v : Fin (n + 3) → ℂ, KrausSimanek.IsSimplePolygon v ∧ IsOpen Ω ∧ IsConnected Ω ∧
    Bornology.IsBounded Ω ∧ frontier Ω = (⟨v⟩ : Polygon ℂ (n + 3)).boundary ℝ

/-- The square of the L² distance from complex conjugation to polynomials of degree at most N. -/
noncomputable def KrausSimanek.rhoN (N : ℕ) (Ω : Set ℂ) : ℝ :=
  ⨅ p : Polynomial.degreeLE ℂ (N : WithBot ℕ),
    ∫ z in Ω, ‖(starRingEnd ℂ) z - (p : Polynomial ℂ).eval z‖ ^ 2

/-- Kraus–Simanek Conjecture 2.1, with positive N and side count n + 3. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 0 < N → ∃ n : ℕ, ¬ ∃ P : Set ℂ,
    KrausSimanek.IsPolygonRegion n P ∧ volume P = 1 ∧
      ∀ Q : Set ℂ, KrausSimanek.IsPolygonRegion n Q → volume Q = 1 →
        KrausSimanek.rhoN N Q ≤ KrausSimanek.rhoN N P
