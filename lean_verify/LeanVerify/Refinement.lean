import LeanVerify.Correctness
namespace LeanVerify
def anders_celsius_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (anders_celsius_aiDisburse anders_celsius_aiInitReserve 7 200).isSome = true := by decide
example : anders_celsius_aiDisburse anders_celsius_aiInitReserve 9 200 = none := by decide
example : anders_celsius_aiDisburse anders_celsius_aiInitReserve 7 600 = none := by decide
end LeanVerify
