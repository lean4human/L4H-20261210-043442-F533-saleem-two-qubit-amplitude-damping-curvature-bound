import Mathlib

open Matrix Complex
open scoped ComplexOrder

/-- Two-qubit density matrices in the computational basis. -/
def SaleemNoisyCurvature.IsDensity (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- The one-qubit jump in Appendix B, sending `|0⟩` to `|1⟩` and `|1⟩` to zero. -/
noncomputable def SaleemNoisyCurvature.sigmaMinus : Matrix (Fin 2) (Fin 2) ℂ :=
  !![0, 0; 1, 0]

noncomputable def SaleemNoisyCurvature.jump1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  Matrix.kroneckerMap (· * ·) SaleemNoisyCurvature.sigmaMinus (1 : Matrix (Fin 2) (Fin 2) ℂ)

noncomputable def SaleemNoisyCurvature.jump2 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  Matrix.kroneckerMap (· * ·) (1 : Matrix (Fin 2) (Fin 2) ℂ) SaleemNoisyCurvature.sigmaMinus

/-- The flip-flop Hamiltonian of Eq. (21) at unit exchange coefficient. -/
noncomputable def SaleemNoisyCurvature.hamiltonian (g : ℝ) :
    Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  fun a b =>
    if (a = (0, 1) ∧ b = (1, 0)) ∨ (a = (1, 0) ∧ b = (0, 1)) then (g : ℂ) else 0

noncomputable def SaleemNoisyCurvature.dissipator
    (O ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) :
    Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  O * ρ * Oᴴ - (1 / 2 : ℂ) • (Oᴴ * O * ρ + ρ * (Oᴴ * O))

/-- The GKSL generator of Eq. (41) with identical damping on the two qubits. -/
noncomputable def SaleemNoisyCurvature.generator (g κ : ℝ)
    (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) :
    Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  (-I) • (SaleemNoisyCurvature.hamiltonian g * ρ - ρ * SaleemNoisyCurvature.hamiltonian g) +
    (κ : ℂ) • (SaleemNoisyCurvature.dissipator SaleemNoisyCurvature.jump1 ρ +
      SaleemNoisyCurvature.dissipator SaleemNoisyCurvature.jump2 ρ)

/-- Entrywise time evolution with the same initial density matrix at every coupling. -/
def SaleemNoisyCurvature.IsTrajectory
    (ρ₀ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) (κ : ℝ)
    (ρ : ℝ → ℝ → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) : Prop :=
  (∀ g, ρ g 0 = ρ₀) ∧
    ∀ g t a b, HasDerivAt (fun s => ρ g s a b)
      (SaleemNoisyCurvature.generator g κ (ρ g t) a b) t

noncomputable def SaleemNoisyCurvature.sigmaYY : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  Matrix.kroneckerMap (· * ·) (!![0, -I; I, 0] : Matrix (Fin 2) (Fin 2) ℂ) !![0, -I; I, 0]

/-- Wootters concurrence using the spin-flip product, with roots counted with multiplicity. -/
noncomputable def SaleemNoisyCurvature.concurrence
    (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) : ℝ :=
  let eigenvalueRoots :=
    ((ρ * SaleemNoisyCurvature.sigmaYY * ρ.map star *
      SaleemNoisyCurvature.sigmaYY).charpoly.roots.map (fun z => Real.sqrt z.re)).sort (· ≥ ·)
  max 0 (eigenvalueRoots.getD 0 0 - eigenvalueRoots.getD 1 0 -
    eigenvalueRoots.getD 2 0 - eigenvalueRoots.getD 3 0)

/-- Coupling derivative at fixed observation time. -/
noncomputable def SaleemNoisyCurvature.derivG
    (ρ : ℝ → ℝ → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) (g t : ℝ) :
    Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  Matrix.of fun a b => deriv (fun g' => ρ g' t a b) g

/-- The Hermitian symmetric logarithmic derivative condition. -/
def SaleemNoisyCurvature.IsSLD
    (ρ dρ L : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) : Prop :=
  L.IsHermitian ∧ dρ = (1 / 2 : ℂ) • (ρ * L + L * ρ)

open SaleemNoisyCurvature (IsDensity IsTrajectory concurrence derivG IsSLD)

/-- The universal inequality conjectured on p. 9 of arXiv:2504.13729v4. -/
def wishpool_target_prop : Prop :=
  ∀ (ρ₀ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) (κ t : ℝ)
    (ρ : ℝ → ℝ → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ),
    IsDensity ρ₀ → 0 < κ → 0 < t → IsTrajectory ρ₀ κ ρ →
      ∀ g : ℝ, ContDiffAt ℝ 2 (fun g' => concurrence (ρ g' t)) g →
        ∀ L : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ,
          IsSLD (ρ g t) (derivG ρ g t) L →
            -(deriv (deriv fun g' => concurrence (ρ g' t)) g) ≤ (ρ g t * L * L).trace.re
