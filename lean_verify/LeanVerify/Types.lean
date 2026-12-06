-- Grounded in mockx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mockx_kitUnitCostWei : Nat := 100000
def mockx_kitMaxCap : Nat := 10000
def mockx_kitDecimals : Nat := 18
inductive MockxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
