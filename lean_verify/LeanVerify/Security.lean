import LeanVerify.Invariants
namespace LeanVerify
theorem compos_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : composMint st amt val = none := by
  simp [composMint, hLock]

theorem compos_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * composUnitCostWei) : composMint st amt val = none := by
  unfold composMint
  simp [Nat.not_le_of_lt hUnder]

theorem compos_zero_owner_rejected (st : ContractState) :
    composAcceptOwner st 0 = none := by
  simp [composAcceptOwner]
end LeanVerify
