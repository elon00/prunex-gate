-- Grounded in prunex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prunex_gateUnitCostWei : Nat := 100000
def prunex_gateMaxCap : Nat := 10000
def prunex_gateDecimals : Nat := 18
inductive PrunexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
