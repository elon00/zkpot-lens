import LeanVerify.Invariants
namespace LeanVerify
theorem zkpot_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkpot_lensMint st amt val = none := by
  simp [zkpot_lensMint, hLock]

theorem zkpot_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkpot_lensUnitCostWei) : zkpot_lensMint st amt val = none := by
  unfold zkpot_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkpot_lens_zero_owner_rejected (st : ContractState) :
    zkpot_lensAcceptOwner st 0 = none := by
  simp [zkpot_lensAcceptOwner]
end LeanVerify
