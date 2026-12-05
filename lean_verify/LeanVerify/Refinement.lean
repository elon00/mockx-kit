import LeanVerify.Correctness
namespace LeanVerify
def mockx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mockx_kitMint mockx_kitInit 2 (2 * mockx_kitUnitCostWei)).isSome = true := by decide
example : mockx_kitMint { mockx_kitInit with locked := 2 } 1 mockx_kitUnitCostWei = none := by decide
example : mockx_kitAcceptOwner mockx_kitInit 0 = none := by decide
end LeanVerify
