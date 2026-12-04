import LeanVerify.Correctness
namespace LeanVerify
def atomxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (atomxMint atomxInit 2 (2 * atomxUnitCostWei)).isSome = true := by decide
example : atomxMint { atomxInit with locked := 2 } 1 atomxUnitCostWei = none := by decide
example : atomxAcceptOwner atomxInit 0 = none := by decide
end LeanVerify
