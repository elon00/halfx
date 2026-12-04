-- Grounded in halfx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def halfxUnitCostWei : Nat := 1
def halfxMaxCap : Nat := 10000
def halfxDecimals : Nat := 9
inductive HalfxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
