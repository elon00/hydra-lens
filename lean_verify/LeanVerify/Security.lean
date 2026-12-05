import LeanVerify.Invariants
namespace LeanVerify
theorem hydra_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hydra_lensMint st amt val = none := by
  simp [hydra_lensMint, hLock]

theorem hydra_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hydra_lensUnitCostWei) : hydra_lensMint st amt val = none := by
  unfold hydra_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem hydra_lens_zero_owner_rejected (st : ContractState) :
    hydra_lensAcceptOwner st 0 = none := by
  simp [hydra_lensAcceptOwner]
end LeanVerify
