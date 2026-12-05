import LeanVerify.Invariants
namespace LeanVerify
theorem anders_celsius_ai_curve_price_nonzero (supply : Nat) :
    anders_celsius_aiCurvePrice supply > 0 := by
  unfold anders_celsius_aiCurvePrice anders_celsius_aiInitialPrice
  omega

theorem anders_celsius_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : anders_celsius_aiDisburse st caller amt = none := by
  simp [anders_celsius_aiDisburse, hAuth]

theorem anders_celsius_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : anders_celsius_aiDisburse st caller amt = none := by
  unfold anders_celsius_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
