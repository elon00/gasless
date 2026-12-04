-- Grounded in gasless (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gaslessUnitCostWei : Nat := 100000
def gaslessMaxCap : Nat := 10000
def gaslessDecimals : Nat := 18
inductive GaslessErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
