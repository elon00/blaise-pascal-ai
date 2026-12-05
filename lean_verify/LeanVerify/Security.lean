import LeanVerify.Invariants
namespace LeanVerify
theorem blaise_pascal_ai_curve_price_nonzero (supply : Nat) :
    blaise_pascal_aiCurvePrice supply > 0 := by
  unfold blaise_pascal_aiCurvePrice blaise_pascal_aiInitialPrice
  omega

theorem blaise_pascal_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : blaise_pascal_aiDisburse st caller amt = none := by
  simp [blaise_pascal_aiDisburse, hAuth]

theorem blaise_pascal_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : blaise_pascal_aiDisburse st caller amt = none := by
  unfold blaise_pascal_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
