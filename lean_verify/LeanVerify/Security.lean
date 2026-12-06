import LeanVerify.Invariants
namespace LeanVerify
theorem robert_boyle_ai_curve_price_nonzero (supply : Nat) :
    robert_boyle_aiCurvePrice supply > 0 := by
  unfold robert_boyle_aiCurvePrice robert_boyle_aiInitialPrice
  omega

theorem robert_boyle_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : robert_boyle_aiDisburse st caller amt = none := by
  simp [robert_boyle_aiDisburse, hAuth]

theorem robert_boyle_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : robert_boyle_aiDisburse st caller amt = none := by
  unfold robert_boyle_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
