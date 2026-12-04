import LeanVerify.Security
namespace LeanVerify
theorem futarch_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : futarchMint st amt val = some st') :
    st'.totalSupply <= futarchMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold futarchMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem futarch_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : futarchMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold futarchMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
