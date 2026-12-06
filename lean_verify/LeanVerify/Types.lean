-- Grounded in rwagate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rwagate_gateUnitCostWei : Nat := 100000
def rwagate_gateMaxCap : Nat := 10000
def rwagate_gateDecimals : Nat := 18
inductive RwagateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
