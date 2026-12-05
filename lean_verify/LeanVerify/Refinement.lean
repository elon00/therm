import LeanVerify.Correctness
namespace LeanVerify
def thermInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thermMint thermInit 2 (2 * thermUnitCostWei)).isSome = true := by decide
example : thermMint { thermInit with locked := 2 } 1 thermUnitCostWei = none := by decide
example : thermAcceptOwner thermInit 0 = none := by decide
end LeanVerify
