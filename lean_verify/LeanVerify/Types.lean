-- Grounded in surgex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def surgexUnitCostWei : Nat := 1
def surgexMaxCap : Nat := 10000
def surgexDecimals : Nat := 9
inductive SurgexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
