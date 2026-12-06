import LeanVerify.Invariants
namespace LeanVerify
theorem zkpot_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkpot_runMint st amt val = none := by
  simp [zkpot_runMint, hLock]

theorem zkpot_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkpot_runUnitCostWei) : zkpot_runMint st amt val = none := by
  unfold zkpot_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkpot_run_zero_owner_rejected (st : ContractState) :
    zkpot_runAcceptOwner st 0 = none := by
  simp [zkpot_runAcceptOwner]
end LeanVerify
