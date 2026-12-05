import LeanVerify.Security
namespace LeanVerify
theorem actorx_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : actorx_kitMint st amt val = some st') :
    st'.totalSupply <= actorx_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold actorx_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem actorx_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : actorx_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold actorx_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
