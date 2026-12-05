-- Grounded in cloakx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cloakx_runUnitCostWei : Nat := 100000
def cloakx_runMaxCap : Nat := 10000
def cloakx_runDecimals : Nat := 18
inductive CloakxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
