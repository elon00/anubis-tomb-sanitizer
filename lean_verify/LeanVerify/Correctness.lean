import LeanVerify.Security
namespace LeanVerify
theorem anubis_tomb_sanitizer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : anubis_tomb_sanitizerMint st amt val = some st') :
    st'.totalSupply <= anubis_tomb_sanitizerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold anubis_tomb_sanitizerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem anubis_tomb_sanitizer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : anubis_tomb_sanitizerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold anubis_tomb_sanitizerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
