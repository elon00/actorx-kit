import LeanVerify.Invariants
namespace LeanVerify
theorem actorx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : actorx_kitMint st amt val = none := by
  simp [actorx_kitMint, hLock]

theorem actorx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * actorx_kitUnitCostWei) : actorx_kitMint st amt val = none := by
  unfold actorx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem actorx_kit_zero_owner_rejected (st : ContractState) :
    actorx_kitAcceptOwner st 0 = none := by
  simp [actorx_kitAcceptOwner]
end LeanVerify
