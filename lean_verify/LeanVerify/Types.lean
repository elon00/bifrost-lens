-- Grounded in bifrost-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bifrost_lensUnitCostWei : Nat := 100000
def bifrost_lensMaxCap : Nat := 10000
def bifrost_lensDecimals : Nat := 18
inductive BifrostLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
