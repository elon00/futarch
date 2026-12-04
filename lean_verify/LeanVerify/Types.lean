-- Grounded in futarch (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def futarchUnitCostWei : Nat := 100000
def futarchMaxCap : Nat := 10000
def futarchDecimals : Nat := 18
inductive FutarchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
