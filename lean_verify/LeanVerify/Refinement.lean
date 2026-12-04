import LeanVerify.Correctness
namespace LeanVerify
def futarchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (futarchMint futarchInit 2 (2 * futarchUnitCostWei)).isSome = true := by decide
example : futarchMint { futarchInit with locked := 2 } 1 futarchUnitCostWei = none := by decide
example : futarchAcceptOwner futarchInit 0 = none := by decide
end LeanVerify
