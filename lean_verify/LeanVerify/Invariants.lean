import LeanVerify.Transitions
namespace LeanVerify
def anders_celsius_aiCurvePrice (supply : Nat) : Nat :=
  anders_celsius_aiInitialPrice + anders_celsius_aiSlope * supply
end LeanVerify
