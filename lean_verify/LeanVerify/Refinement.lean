import LeanVerify.Correctness
namespace LeanVerify
def jennifer_doudna_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jennifer_doudna_aiDisburse jennifer_doudna_aiInitReserve 7 200).isSome = true := by decide
example : jennifer_doudna_aiDisburse jennifer_doudna_aiInitReserve 9 200 = none := by decide
example : jennifer_doudna_aiDisburse jennifer_doudna_aiInitReserve 7 600 = none := by decide
end LeanVerify
