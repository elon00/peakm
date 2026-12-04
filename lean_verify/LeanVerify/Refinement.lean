import LeanVerify.Correctness
namespace LeanVerify
def peakmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (peakmMint peakmInit 2 (2 * peakmUnitCostWei)).isSome = true := by decide
example : peakmMint { peakmInit with locked := 2 } 1 peakmUnitCostWei = none := by decide
example : peakmAcceptOwner peakmInit 0 = none := by decide
end LeanVerify
