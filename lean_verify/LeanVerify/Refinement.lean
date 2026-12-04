import LeanVerify.Correctness
namespace LeanVerify
def halfxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (halfxMint halfxInit 2 (2 * halfxUnitCostWei)).isSome = true := by decide
example : halfxMint { halfxInit with locked := 2 } 1 halfxUnitCostWei = none := by decide
example : halfxAcceptOwner halfxInit 0 = none := by decide
end LeanVerify
