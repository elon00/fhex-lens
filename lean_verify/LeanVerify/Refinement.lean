import LeanVerify.Correctness
namespace LeanVerify
def fhex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhex_lensMint fhex_lensInit 2 (2 * fhex_lensUnitCostWei)).isSome = true := by decide
example : fhex_lensMint { fhex_lensInit with locked := 2 } 1 fhex_lensUnitCostWei = none := by decide
example : fhex_lensAcceptOwner fhex_lensInit 0 = none := by decide
end LeanVerify
