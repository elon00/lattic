-- Grounded in lattic (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def latticUnitCostWei : Nat := 1
def latticMaxCap : Nat := 10000
def latticDecimals : Nat := 9
inductive LatticErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
