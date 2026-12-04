import LeanVerify.Invariants
namespace LeanVerify
theorem calmx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : calmxMint st amt val = none := by
  simp [calmxMint, hLock]

theorem calmx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * calmxUnitCostWei) : calmxMint st amt val = none := by
  unfold calmxMint
  simp [Nat.not_le_of_lt hUnder]

theorem calmx_zero_owner_rejected (st : ContractState) :
    calmxAcceptOwner st 0 = none := by
  simp [calmxAcceptOwner]
end LeanVerify
