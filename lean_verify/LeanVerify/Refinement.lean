import LeanVerify.Correctness
namespace LeanVerify
def anubis_tomb_sanitizerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anubis_tomb_sanitizerMint anubis_tomb_sanitizerInit 2 (2 * anubis_tomb_sanitizerUnitCostWei)).isSome = true := by decide
example : anubis_tomb_sanitizerMint { anubis_tomb_sanitizerInit with locked := 2 } 1 anubis_tomb_sanitizerUnitCostWei = none := by decide
example : anubis_tomb_sanitizerAcceptOwner anubis_tomb_sanitizerInit 0 = none := by decide
end LeanVerify
