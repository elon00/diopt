-- Grounded in diopt (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dioptUnitCostWei : Nat := 1
def dioptMaxCap : Nat := 10000
def dioptDecimals : Nat := 9
inductive DioptErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
