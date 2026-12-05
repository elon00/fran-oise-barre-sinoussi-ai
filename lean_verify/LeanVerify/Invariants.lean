import LeanVerify.Transitions
namespace LeanVerify
def fran_oise_barre_sinoussi_aiCurvePrice (supply : Nat) : Nat :=
  fran_oise_barre_sinoussi_aiInitialPrice + fran_oise_barre_sinoussi_aiSlope * supply
end LeanVerify
