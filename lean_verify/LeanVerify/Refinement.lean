import LeanVerify.Correctness
namespace LeanVerify
def gaslessInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gaslessMint gaslessInit 2 (2 * gaslessUnitCostWei)).isSome = true := by decide
example : gaslessMint { gaslessInit with locked := 2 } 1 gaslessUnitCostWei = none := by decide
example : gaslessAcceptOwner gaslessInit 0 = none := by decide
end LeanVerify
