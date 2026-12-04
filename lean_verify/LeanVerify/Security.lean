import LeanVerify.Invariants
namespace LeanVerify
theorem peakm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : peakmMint st amt val = none := by
  simp [peakmMint, hLock]

theorem peakm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * peakmUnitCostWei) : peakmMint st amt val = none := by
  unfold peakmMint
  simp [Nat.not_le_of_lt hUnder]

theorem peakm_zero_owner_rejected (st : ContractState) :
    peakmAcceptOwner st 0 = none := by
  simp [peakmAcceptOwner]
end LeanVerify
