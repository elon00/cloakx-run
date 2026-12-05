import LeanVerify.Invariants
namespace LeanVerify
theorem cloakx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cloakx_runMint st amt val = none := by
  simp [cloakx_runMint, hLock]

theorem cloakx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cloakx_runUnitCostWei) : cloakx_runMint st amt val = none := by
  unfold cloakx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem cloakx_run_zero_owner_rejected (st : ContractState) :
    cloakx_runAcceptOwner st 0 = none := by
  simp [cloakx_runAcceptOwner]
end LeanVerify
