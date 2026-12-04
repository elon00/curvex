-- Grounded in curvex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curvexUnitCostWei : Nat := 1
def curvexMaxCap : Nat := 10000
def curvexDecimals : Nat := 9
inductive CurvexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
