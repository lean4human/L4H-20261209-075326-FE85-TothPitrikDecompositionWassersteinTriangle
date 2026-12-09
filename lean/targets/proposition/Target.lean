import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

def TothPitrikDecomposition.IsDensity {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- The expectation of a Hermitian observable in a unit vector. -/
noncomputable def TothPitrikDecomposition.expectation {d : ℕ}
    (H : Matrix (Fin d) (Fin d) ℂ) (ψ : Fin d → ℂ) : ℝ :=
  (star ψ ⬝ᵥ H *ᵥ ψ).re

/-- The squared pure-state cost in equations (81) and (82). -/
noncomputable def TothPitrikDecomposition.pureCost {d N : ℕ}
    (H : Fin N → Matrix (Fin d) (Fin d) ℂ) (ψ φ : Fin d → ℂ) : ℝ :=
  (1 / 2) * ∑ n, (expectation (H n) ψ - expectation (H n) φ) ^ 2

/-- A common-weight pair of finite pure-state ensembles as in equation (19). -/
structure TothPitrikDecomposition.Ensemble {d : ℕ} (ρ σ : Matrix (Fin d) (Fin d) ℂ) where
  K : ℕ
  p : Fin K → ℝ
  ψ : Fin K → Fin d → ℂ
  φ : Fin K → Fin d → ℂ
  nonneg : ∀ k, 0 ≤ p k
  mass : ∑ k, p k = 1
  unit_left : ∀ k, star (ψ k) ⬝ᵥ ψ k = 1
  unit_right : ∀ k, star (φ k) ⬝ᵥ φ k = 1
  left : ∑ k, (p k : ℂ) • vecMulVec (ψ k) (star (ψ k)) = ρ
  right : ∑ k, (p k : ℂ) • vecMulVec (φ k) (star (φ k)) = σ

def TothPitrikDecomposition.costs {d N : ℕ} (H : Fin N → Matrix (Fin d) (Fin d) ℂ)
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) : Set ℝ :=
  {c | ∃ q : Ensemble ρ σ, c = ∑ k, q.p k * pureCost H (q.ψ k) (q.φ k)}

/-- The nonnegative square root of the infimum of the costs in equation (83). -/
noncomputable def TothPitrikDecomposition.distance {d N : ℕ}
    (H : Fin N → Matrix (Fin d) (Fin d) ℂ)
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  Real.sqrt (sInf (costs H ρ σ))

def wishpool_target_prop : Prop :=
  ∀ (d N : ℕ) (H : Fin N → Matrix (Fin d) (Fin d) ℂ),
    (∀ n, (H n).IsHermitian) →
    ∀ ρ ω τ,
      TothPitrikDecomposition.IsDensity ρ →
      TothPitrikDecomposition.IsDensity ω →
      TothPitrikDecomposition.IsDensity τ →
      TothPitrikDecomposition.distance H ρ τ ≤
        TothPitrikDecomposition.distance H ρ ω + TothPitrikDecomposition.distance H ω τ
