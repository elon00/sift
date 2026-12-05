import LeanVerify.Correctness
namespace LeanVerify
def siftInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (siftMint siftInit 2 (2 * siftUnitCostWei)).isSome = true := by decide
example : siftMint { siftInit with locked := 2 } 1 siftUnitCostWei = none := by decide
example : siftAcceptOwner siftInit 0 = none := by decide
end LeanVerify
