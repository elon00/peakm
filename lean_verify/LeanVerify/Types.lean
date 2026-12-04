-- Grounded in peakm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def peakmUnitCostWei : Nat := 1
def peakmMaxCap : Nat := 10000
def peakmDecimals : Nat := 9
inductive PeakmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
