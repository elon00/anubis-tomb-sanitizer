-- Grounded in anubis-tomb-sanitizer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anubis_tomb_sanitizerUnitCostWei : Nat := 100000
def anubis_tomb_sanitizerMaxCap : Nat := 10000
def anubis_tomb_sanitizerDecimals : Nat := 18
inductive AnubisTombSanitizerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
