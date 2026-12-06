import LeanVerify.Invariants
namespace LeanVerify
theorem mockx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mockx_kitMint st amt val = none := by
  simp [mockx_kitMint, hLock]

theorem mockx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mockx_kitUnitCostWei) : mockx_kitMint st amt val = none := by
  unfold mockx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem mockx_kit_zero_owner_rejected (st : ContractState) :
    mockx_kitAcceptOwner st 0 = none := by
  simp [mockx_kitAcceptOwner]
end LeanVerify
