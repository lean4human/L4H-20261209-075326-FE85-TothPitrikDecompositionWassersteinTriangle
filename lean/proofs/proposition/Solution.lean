-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Quantum.QuantumChannels.SeparableDecompositionTriangleRefutation

open D5.S3.Quantum.QuantumChannels

private theorem decompositionCosts_eq {d N : ℕ} (H : Fin N → Matrix (Fin d) (Fin d) ℂ)
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) :
    TothPitrikDecomposition.costs H ρ σ = SeparableDecompositionTriangleRefutation.costs H ρ σ := by
  unfold TothPitrikDecomposition.costs SeparableDecompositionTriangleRefutation.costs
  ext c
  constructor
  · rintro ⟨q, hq⟩
    exact ⟨⟨q.K, q.p, q.ψ, q.φ, q.nonneg, q.mass, q.unit_left, q.unit_right, q.left, q.right⟩, hq⟩
  · rintro ⟨q, hq⟩
    exact ⟨⟨q.K, q.p, q.ψ, q.φ, q.nonneg, q.mass, q.unit_left, q.unit_right, q.left, q.right⟩, hq⟩

private theorem decompositionDistance_eq {d N : ℕ} (H : Fin N → Matrix (Fin d) (Fin d) ℂ)
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) :
    TothPitrikDecomposition.distance H ρ σ =
      SeparableDecompositionTriangleRefutation.decomp H ρ σ := by
  exact congrArg (fun costs : Set ℝ => Real.sqrt (sInf costs)) (decompositionCosts_eq H ρ σ)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro triangle
  apply SeparableDecompositionTriangleRefutation.result
  intro d N H hH ρ ω τ hρ hω hτ
  simpa only [decompositionDistance_eq] using triangle d N H hH ρ ω τ hρ hω hτ
