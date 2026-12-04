import LeanVerify.Invariants
namespace LeanVerify
theorem halfx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : halfxMint st amt val = none := by
  simp [halfxMint, hLock]

theorem halfx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * halfxUnitCostWei) : halfxMint st amt val = none := by
  unfold halfxMint
  simp [Nat.not_le_of_lt hUnder]

theorem halfx_zero_owner_rejected (st : ContractState) :
    halfxAcceptOwner st 0 = none := by
  simp [halfxAcceptOwner]
end LeanVerify
