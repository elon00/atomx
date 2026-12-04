-- Grounded in atomx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def atomxUnitCostWei : Nat := 1
def atomxMaxCap : Nat := 10000
def atomxDecimals : Nat := 9
inductive AtomxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
