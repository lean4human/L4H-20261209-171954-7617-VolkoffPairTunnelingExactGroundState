import Mathlib

/-!
Volkoff, arXiv:1610.05807v1, Section V.A, pp. 6–7, Eq. (20) and the
conjecture on p. 7. The matrix entries are given by Appendix A, Eq. (A1).
The coordinate definitions follow TrureTuring at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.
-/

open MvPolynomial

/-- The quadratic factors; `false` denotes the factor with `+2icxy`. -/
noncomputable def VolkoffPairTunneling.ansatzFactor (c : ℝ) (sign : Bool) : MvPolynomial (Fin 2) ℂ :=
  X 0 ^ 2 + C (if sign then (-2 * Complex.I * (c : ℂ)) else (2 * Complex.I * (c : ℂ))) *
    X 0 * X 1 - X 1 ^ 2

/-- The source polynomial, with `false` for the sum and `true` for the difference. -/
noncomputable def VolkoffPairTunneling.ansatzPolynomial (N : ℕ) (sign : Bool) (c : ℝ) : MvPolynomial (Fin 2) ℂ :=
  VolkoffPairTunneling.ansatzFactor c false ^ (N / 2) +
    if sign then -VolkoffPairTunneling.ansatzFactor c true ^ (N / 2) else VolkoffPairTunneling.ansatzFactor c true ^ (N / 2)

/-- Fock amplitudes in the basis `|N-k,k⟩`, without the scalar normalization. -/
noncomputable def VolkoffPairTunneling.omega (N : ℕ) (sign : Bool) (c : ℝ) : Fin (N + 1) → ℂ := fun k =>
  (Real.sqrt ((N - k.val).factorial * k.val.factorial : ℕ) : ℂ) *
    AddMonoidAlgebra.coeff (VolkoffPairTunneling.ansatzPolynomial N sign c) (Finsupp.single 0 (N - k.val) + Finsupp.single 1 k.val)

/-- Matrix of `a₀†²a₁² + a₁†²a₀²` on the `N`-boson sector. -/
noncomputable def VolkoffPairTunneling.pairTunnel (N : ℕ) : Matrix (Fin (N + 1)) (Fin (N + 1)) ℂ := fun i j =>
  if i.val + 2 = j.val then
    (Real.sqrt (((N - i.val - 1) * (N - i.val) * (i.val + 1) * (i.val + 2) : ℕ) : ℝ) : ℂ)
  else if j.val + 2 = i.val then
    (Real.sqrt (((N - j.val - 1) * (N - j.val) * (j.val + 1) * (j.val + 2) : ℕ) : ℝ) : ℂ)
  else 0

/-- A nonzero eigenvector with a real eigenvalue least among all real eigenvalues. -/
def VolkoffPairTunneling.IsGroundState {N : ℕ} (H : Matrix (Fin (N + 1)) (Fin (N + 1)) ℂ)
    (v : Fin (N + 1) → ℂ) : Prop :=
  v ≠ 0 ∧ ∃ eigen : ℝ, H.mulVec v = (eigen : ℂ) • v ∧
    ∀ (μ : ℝ) (w : Fin (N + 1) → ℂ), w ≠ 0 → H.mulVec w = (μ : ℂ) • w → eigen ≤ μ

/-- Volkoff's conjecture, restricted to the even sectors specified in Section V.A. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, Even N → 4 ≤ N → ∃ (c : ℝ) (sign : Bool),
    VolkoffPairTunneling.omega N sign c ≠ 0 ∧ VolkoffPairTunneling.IsGroundState (VolkoffPairTunneling.pairTunnel N) (VolkoffPairTunneling.omega N sign c)
