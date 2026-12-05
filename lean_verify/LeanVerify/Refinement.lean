import LeanVerify.Correctness
namespace LeanVerify
def fran_oise_barre_sinoussi_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (fran_oise_barre_sinoussi_aiDisburse fran_oise_barre_sinoussi_aiInitReserve 7 200).isSome = true := by decide
example : fran_oise_barre_sinoussi_aiDisburse fran_oise_barre_sinoussi_aiInitReserve 9 200 = none := by decide
example : fran_oise_barre_sinoussi_aiDisburse fran_oise_barre_sinoussi_aiInitReserve 7 600 = none := by decide
end LeanVerify
