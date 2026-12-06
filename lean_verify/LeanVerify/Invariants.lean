import LeanVerify.Transitions
namespace LeanVerify
def robert_boyle_aiCurvePrice (supply : Nat) : Nat :=
  robert_boyle_aiInitialPrice + robert_boyle_aiSlope * supply
end LeanVerify
