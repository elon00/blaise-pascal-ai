import LeanVerify.Correctness
namespace LeanVerify
def blaise_pascal_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (blaise_pascal_aiDisburse blaise_pascal_aiInitReserve 7 200).isSome = true := by decide
example : blaise_pascal_aiDisburse blaise_pascal_aiInitReserve 9 200 = none := by decide
example : blaise_pascal_aiDisburse blaise_pascal_aiInitReserve 7 600 = none := by decide
end LeanVerify
