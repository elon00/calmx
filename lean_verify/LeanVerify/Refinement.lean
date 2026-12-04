import LeanVerify.Correctness
namespace LeanVerify
def calmxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (calmxMint calmxInit 2 (2 * calmxUnitCostWei)).isSome = true := by decide
example : calmxMint { calmxInit with locked := 2 } 1 calmxUnitCostWei = none := by decide
example : calmxAcceptOwner calmxInit 0 = none := by decide
end LeanVerify
