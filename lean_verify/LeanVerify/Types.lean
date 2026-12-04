-- Grounded in calmx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def calmxUnitCostWei : Nat := 1
def calmxMaxCap : Nat := 10000
def calmxDecimals : Nat := 9
inductive CalmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
