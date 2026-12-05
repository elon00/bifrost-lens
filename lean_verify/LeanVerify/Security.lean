import LeanVerify.Invariants
namespace LeanVerify
theorem bifrost_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bifrost_lensMint st amt val = none := by
  simp [bifrost_lensMint, hLock]

theorem bifrost_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bifrost_lensUnitCostWei) : bifrost_lensMint st amt val = none := by
  unfold bifrost_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem bifrost_lens_zero_owner_rejected (st : ContractState) :
    bifrost_lensAcceptOwner st 0 = none := by
  simp [bifrost_lensAcceptOwner]
end LeanVerify
