import LeanVerify.Security
namespace LeanVerify
theorem lattic_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : latticMint st amt val = some st') :
    st'.totalSupply <= latticMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold latticMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem lattic_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : latticMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold latticMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
