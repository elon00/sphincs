import LeanVerify.Invariants
namespace LeanVerify
theorem sphincs_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sphincsMint st amt val = none := by
  simp [sphincsMint, hLock]

theorem sphincs_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sphincsUnitCostWei) : sphincsMint st amt val = none := by
  unfold sphincsMint
  simp [Nat.not_le_of_lt hUnder]

theorem sphincs_zero_owner_rejected (st : ContractState) :
    sphincsAcceptOwner st 0 = none := by
  simp [sphincsAcceptOwner]
end LeanVerify
