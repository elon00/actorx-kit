import LeanVerify.Correctness
namespace LeanVerify
def actorx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (actorx_kitMint actorx_kitInit 2 (2 * actorx_kitUnitCostWei)).isSome = true := by decide
example : actorx_kitMint { actorx_kitInit with locked := 2 } 1 actorx_kitUnitCostWei = none := by decide
example : actorx_kitAcceptOwner actorx_kitInit 0 = none := by decide
end LeanVerify
