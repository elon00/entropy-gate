-- Grounded in entropy-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def entropy_gateUnitCostWei : Nat := 100000
def entropy_gateMaxCap : Nat := 10000
def entropy_gateDecimals : Nat := 18
inductive EntropyGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
