import LeanVerify.Transitions
namespace LeanVerify
def james_peebles_aiCurvePrice (supply : Nat) : Nat :=
  james_peebles_aiInitialPrice + james_peebles_aiSlope * supply
end LeanVerify
