import LeanVerify.Correctness
namespace LeanVerify
def storxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (storxMint storxInit 2 (2 * storxUnitCostWei)).isSome = true := by decide
example : storxMint { storxInit with locked := 2 } 1 storxUnitCostWei = none := by decide
example : storxAcceptOwner storxInit 0 = none := by decide
end LeanVerify
