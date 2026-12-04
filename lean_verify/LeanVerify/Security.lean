import LeanVerify.Invariants
namespace LeanVerify
theorem storx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : storxMint st amt val = none := by
  simp [storxMint, hLock]

theorem storx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * storxUnitCostWei) : storxMint st amt val = none := by
  unfold storxMint
  simp [Nat.not_le_of_lt hUnder]

theorem storx_zero_owner_rejected (st : ContractState) :
    storxAcceptOwner st 0 = none := by
  simp [storxAcceptOwner]
end LeanVerify
