import LeanVerify.Invariants
namespace LeanVerify
theorem anubis_tomb_sanitizer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anubis_tomb_sanitizerMint st amt val = none := by
  simp [anubis_tomb_sanitizerMint, hLock]

theorem anubis_tomb_sanitizer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anubis_tomb_sanitizerUnitCostWei) : anubis_tomb_sanitizerMint st amt val = none := by
  unfold anubis_tomb_sanitizerMint
  simp [Nat.not_le_of_lt hUnder]

theorem anubis_tomb_sanitizer_zero_owner_rejected (st : ContractState) :
    anubis_tomb_sanitizerAcceptOwner st 0 = none := by
  simp [anubis_tomb_sanitizerAcceptOwner]
end LeanVerify
