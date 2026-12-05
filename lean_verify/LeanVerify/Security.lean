import LeanVerify.Invariants
namespace LeanVerify
theorem fran_oise_barre_sinoussi_ai_curve_price_nonzero (supply : Nat) :
    fran_oise_barre_sinoussi_aiCurvePrice supply > 0 := by
  unfold fran_oise_barre_sinoussi_aiCurvePrice fran_oise_barre_sinoussi_aiInitialPrice
  omega

theorem fran_oise_barre_sinoussi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : fran_oise_barre_sinoussi_aiDisburse st caller amt = none := by
  simp [fran_oise_barre_sinoussi_aiDisburse, hAuth]

theorem fran_oise_barre_sinoussi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : fran_oise_barre_sinoussi_aiDisburse st caller amt = none := by
  unfold fran_oise_barre_sinoussi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
