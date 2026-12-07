import LeanVerify.State
namespace LeanVerify
def anubis_tomb_sanitizerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * anubis_tomb_sanitizerUnitCostWei then none
  else if st.totalSupply + amount > anubis_tomb_sanitizerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def anubis_tomb_sanitizerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
