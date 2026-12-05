import LeanVerify.Invariants
namespace LeanVerify
theorem jennifer_doudna_ai_curve_price_nonzero (supply : Nat) :
    jennifer_doudna_aiCurvePrice supply > 0 := by
  unfold jennifer_doudna_aiCurvePrice jennifer_doudna_aiInitialPrice
  omega

theorem jennifer_doudna_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jennifer_doudna_aiDisburse st caller amt = none := by
  simp [jennifer_doudna_aiDisburse, hAuth]

theorem jennifer_doudna_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jennifer_doudna_aiDisburse st caller amt = none := by
  unfold jennifer_doudna_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
