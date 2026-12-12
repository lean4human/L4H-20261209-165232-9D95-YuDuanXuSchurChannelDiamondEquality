-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumChannels.SchurChannelMixedUnitaryDistance

open D5.S3.Quantum.Foundation.FiniteStateChannel
open D5.S3.Quantum.Foundation.FiniteDiamondDistance
open D5.S3.QuantumChannels.SchurChannelMixedUnitaryDistance

private def toUpstreamSchurChannel {d : ℕ} (Φ : YuDuanXuSchur.Channel d) :
    QuantumChannel (Fin d) (Fin d) :=
  ⟨Φ.1, Φ.2⟩

private theorem schurDiamondDistance_eq {d : ℕ} (Φ Ψ : YuDuanXuSchur.Channel d) :
    YuDuanXuSchur.diamondDistance Φ Ψ =
      diamondDistance (toUpstreamSchurChannel Φ) (toUpstreamSchurChannel Ψ) := by
  rfl

private theorem schurDistanceToSet_eq {d : ℕ} (Φ : YuDuanXuSchur.Channel d)
    (S : Set (YuDuanXuSchur.Channel d)) (T : Set (QuantumChannel (Fin d) (Fin d)))
    (hmem : ∀ Ψ, Ψ ∈ S ↔ toUpstreamSchurChannel Ψ ∈ T) :
    YuDuanXuSchur.distToSet Φ S = distToSet (toUpstreamSchurChannel Φ) T := by
  unfold YuDuanXuSchur.distToSet distToSet
  apply congrArg (sInf : Set ℝ → ℝ)
  apply Set.ext
  intro x
  constructor
  · rintro ⟨Ψ, hΨ, hdist⟩
    exact ⟨toUpstreamSchurChannel Ψ, (hmem Ψ).mp hΨ,
      (schurDiamondDistance_eq Φ Ψ).symm.trans hdist⟩
  · rintro ⟨⟨F, hF⟩, hΨ, hdist⟩
    let Ψ : YuDuanXuSchur.Channel d := ⟨F, hF⟩
    exact ⟨Ψ, (hmem Ψ).mpr hΨ, (schurDiamondDistance_eq Φ Ψ).trans hdist⟩

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro d Φ hΦ
  have upstreamResult : claim :=
    D5.S3.QuantumChannels.SchurChannelMixedUnitaryDistance.result
  calc
    YuDuanXuSchur.distToSet Φ (YuDuanXuSchur.MixedUnitary d) =
        distToSet (toUpstreamSchurChannel Φ) (MixedUnitary d) :=
      schurDistanceToSet_eq Φ _ _ (fun _ => Iff.rfl)
    _ = distToSet (toUpstreamSchurChannel Φ) (SchurMixedUnitary d) :=
      upstreamResult d (toUpstreamSchurChannel Φ) hΦ
    _ = YuDuanXuSchur.distToSet Φ (YuDuanXuSchur.SchurMixedUnitary d) :=
      (schurDistanceToSet_eq Φ (YuDuanXuSchur.SchurMixedUnitary d)
        (SchurMixedUnitary d) (fun _ => Iff.rfl)).symm
