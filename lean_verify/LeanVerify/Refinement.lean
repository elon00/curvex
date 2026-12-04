import LeanVerify.Correctness
namespace LeanVerify
def curvexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curvexMint curvexInit 2 (2 * curvexUnitCostWei)).isSome = true := by decide
example : curvexMint { curvexInit with locked := 2 } 1 curvexUnitCostWei = none := by decide
example : curvexAcceptOwner curvexInit 0 = none := by decide
end LeanVerify
