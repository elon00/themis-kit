import LeanVerify.Invariants
namespace LeanVerify
theorem themis_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : themis_kitMint st amt val = none := by
  simp [themis_kitMint, hLock]

theorem themis_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * themis_kitUnitCostWei) : themis_kitMint st amt val = none := by
  unfold themis_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem themis_kit_zero_owner_rejected (st : ContractState) :
    themis_kitAcceptOwner st 0 = none := by
  simp [themis_kitAcceptOwner]
end LeanVerify
