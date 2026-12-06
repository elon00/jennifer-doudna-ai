import LeanVerify.Transitions
namespace LeanVerify
def jennifer_doudna_aiCurvePrice (supply : Nat) : Nat :=
  jennifer_doudna_aiInitialPrice + jennifer_doudna_aiSlope * supply
end LeanVerify
