-- Grounded in sphincs (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sphincsUnitCostWei : Nat := 100000
def sphincsMaxCap : Nat := 10000
def sphincsDecimals : Nat := 18
inductive SphincsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
