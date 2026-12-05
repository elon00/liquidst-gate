-- Grounded in liquidst-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def liquidst_gateUnitCostWei : Nat := 100000
def liquidst_gateMaxCap : Nat := 10000
def liquidst_gateDecimals : Nat := 18
inductive LiquidstGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
