import LeanVerify.Invariants
namespace LeanVerify
theorem sift_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : siftMint st amt val = none := by
  simp [siftMint, hLock]

theorem sift_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * siftUnitCostWei) : siftMint st amt val = none := by
  unfold siftMint
  simp [Nat.not_le_of_lt hUnder]

theorem sift_zero_owner_rejected (st : ContractState) :
    siftAcceptOwner st 0 = none := by
  simp [siftAcceptOwner]
end LeanVerify
