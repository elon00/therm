-- Grounded in therm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thermUnitCostWei : Nat := 1
def thermMaxCap : Nat := 10000
def thermDecimals : Nat := 9
inductive ThermErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
