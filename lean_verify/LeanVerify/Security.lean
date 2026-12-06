import LeanVerify.Invariants
namespace LeanVerify
theorem james_peebles_ai_curve_price_nonzero (supply : Nat) :
    james_peebles_aiCurvePrice supply > 0 := by
  unfold james_peebles_aiCurvePrice james_peebles_aiInitialPrice
  omega

theorem james_peebles_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : james_peebles_aiDisburse st caller amt = none := by
  simp [james_peebles_aiDisburse, hAuth]

theorem james_peebles_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : james_peebles_aiDisburse st caller amt = none := by
  unfold james_peebles_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
