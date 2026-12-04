import LeanVerify.Invariants
namespace LeanVerify
theorem diopt_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dioptMint st amt val = none := by
  simp [dioptMint, hLock]

theorem diopt_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dioptUnitCostWei) : dioptMint st amt val = none := by
  unfold dioptMint
  simp [Nat.not_le_of_lt hUnder]

theorem diopt_zero_owner_rejected (st : ContractState) :
    dioptAcceptOwner st 0 = none := by
  simp [dioptAcceptOwner]
end LeanVerify
