import LeanVerify.Correctness
namespace LeanVerify
def themis_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (themis_kitMint themis_kitInit 2 (2 * themis_kitUnitCostWei)).isSome = true := by decide
example : themis_kitMint { themis_kitInit with locked := 2 } 1 themis_kitUnitCostWei = none := by decide
example : themis_kitAcceptOwner themis_kitInit 0 = none := by decide
end LeanVerify
