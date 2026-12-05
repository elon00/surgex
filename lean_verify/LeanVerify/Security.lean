import LeanVerify.Invariants
namespace LeanVerify
theorem surgex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : surgexMint st amt val = none := by
  simp [surgexMint, hLock]

theorem surgex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * surgexUnitCostWei) : surgexMint st amt val = none := by
  unfold surgexMint
  simp [Nat.not_le_of_lt hUnder]

theorem surgex_zero_owner_rejected (st : ContractState) :
    surgexAcceptOwner st 0 = none := by
  simp [surgexAcceptOwner]
end LeanVerify
