import LeanVerify.Invariants
namespace LeanVerify
theorem atomx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : atomxMint st amt val = none := by
  simp [atomxMint, hLock]

theorem atomx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * atomxUnitCostWei) : atomxMint st amt val = none := by
  unfold atomxMint
  simp [Nat.not_le_of_lt hUnder]

theorem atomx_zero_owner_rejected (st : ContractState) :
    atomxAcceptOwner st 0 = none := by
  simp [atomxAcceptOwner]
end LeanVerify
