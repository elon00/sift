-- Grounded in sift (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def siftUnitCostWei : Nat := 1
def siftMaxCap : Nat := 10000
def siftDecimals : Nat := 9
inductive SiftErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
