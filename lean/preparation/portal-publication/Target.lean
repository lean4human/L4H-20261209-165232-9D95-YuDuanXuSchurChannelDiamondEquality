import Mathlib

open Matrix Module
open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder Matrix Kronecker

/- The channel, block amplification, and trace-norm definitions follow the
   TrureTuring FiniteStateChannel, FiniteDiamondDistance, and FiniteTraceDistance
   modules at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- A finite-dimensional completely positive, trace-preserving endomorphism. -/
def YuDuanXuSchur.Channel (d : ℕ) :=
  {F : CompletelyPositiveMap (CStarMatrix (Fin d) (Fin d) ℂ)
      (CStarMatrix (Fin d) (Fin d) ℂ) //
    ∀ X, Matrix.trace (F X) = Matrix.trace X}

def YuDuanXuSchur.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {ρ : CStarMatrix n n ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- Identify block matrices with matrices on the product basis. -/
noncomputable def YuDuanXuSchur.blockEquiv (r a : Type*) [Fintype r] [DecidableEq r]
    [Fintype a] [DecidableEq a] :
    CStarMatrix r r (CStarMatrix a a ℂ) ≃⋆ₐ[ℂ]
      CStarMatrix (r × a) (r × a) ℂ :=
  StarAlgEquiv.ofAlgEquiv
    ((CStarMatrix.ofMatrixStarAlgEquiv (n := r)).symm.toAlgEquiv.trans
      ((Matrix.compAlgEquiv r a ℂ ℂ).trans
        (CStarMatrix.ofMatrixStarAlgEquiv (n := r × a)).toAlgEquiv))
    (by
      intro X
      ext ⟨i, u⟩ ⟨j, v⟩
      change (star X) i j u v = star (X j i v u)
      rw [CStarMatrix.star_apply, CStarMatrix.star_apply])

/-- Apply the channel to each block, leaving the reference factor unchanged. -/
noncomputable def YuDuanXuSchur.amplify {n d : ℕ} (Φ : YuDuanXuSchur.Channel d) :
    CStarMatrix (Fin n × Fin d) (Fin n × Fin d) ℂ →ₗ[ℂ]
      CStarMatrix (Fin n × Fin d) (Fin n × Fin d) ℂ :=
  (YuDuanXuSchur.blockEquiv (Fin n) (Fin d)).toAlgEquiv.toLinearMap.comp
    ((CStarMatrix.mapₗ Φ.1.toLinearMap).comp
      (YuDuanXuSchur.blockEquiv (Fin n) (Fin d)).symm.toAlgEquiv.toLinearMap)

noncomputable def YuDuanXuSchur.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  open Classical MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- The diamond distance between channels, with no factor of one half.
The zero term also covers the degenerate empty input space. -/
noncomputable def YuDuanXuSchur.diamondDistance {d : ℕ}
    (Φ Ψ : YuDuanXuSchur.Channel d) : ℝ :=
  sSup ({0} ∪ {x : ℝ | ∃ n : ℕ, ∃ ρ : YuDuanXuSchur.DensityState (Fin n × Fin d),
    x = YuDuanXuSchur.traceNorm
      (CStarMatrix.ofMatrix.symm (YuDuanXuSchur.amplify Φ ρ.1) -
        CStarMatrix.ofMatrix.symm (YuDuanXuSchur.amplify Ψ ρ.1))})

noncomputable def YuDuanXuSchur.act {d : ℕ} (Φ : YuDuanXuSchur.Channel d)
    (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  CStarMatrix.ofMatrix.symm (Φ.1 (CStarMatrix.ofMatrix X))

def YuDuanXuSchur.IsSchur {d : ℕ} (Φ : YuDuanXuSchur.Channel d) : Prop :=
  ∃ C : Matrix (Fin d) (Fin d) ℂ, ∀ X, YuDuanXuSchur.act Φ X = C ⊙ X

def YuDuanXuSchur.MixedUnitary (d : ℕ) : Set (YuDuanXuSchur.Channel d) :=
  {Ψ | ∃ (n : ℕ) (p : Fin n → ℝ) (U : Fin n → Matrix.unitaryGroup (Fin d) ℂ),
    (∀ k, 0 ≤ p k) ∧ ∑ k, p k = 1 ∧
    ∀ X, YuDuanXuSchur.act Ψ X = ∑ k, (p k : ℂ) •
      ((U k : Matrix _ _ ℂ) * X * star (U k : Matrix _ _ ℂ))}

def YuDuanXuSchur.SchurMixedUnitary (d : ℕ) : Set (YuDuanXuSchur.Channel d) :=
  {Ψ | YuDuanXuSchur.IsSchur Ψ ∧ Ψ ∈ YuDuanXuSchur.MixedUnitary d}

noncomputable def YuDuanXuSchur.distToSet {d : ℕ} (Φ : YuDuanXuSchur.Channel d)
    (S : Set (YuDuanXuSchur.Channel d)) : ℝ :=
  sInf ((fun Ψ => YuDuanXuSchur.diamondDistance Φ Ψ) '' S)

/-- Equality in the second inequality of Yu, Duan and Xu, §V, Eq. (8). -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (Φ : YuDuanXuSchur.Channel d), YuDuanXuSchur.IsSchur Φ →
    YuDuanXuSchur.distToSet Φ (YuDuanXuSchur.MixedUnitary d) =
      YuDuanXuSchur.distToSet Φ (YuDuanXuSchur.SchurMixedUnitary d)
