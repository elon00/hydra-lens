-- Grounded in hydra-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hydra_lensUnitCostWei : Nat := 100000
def hydra_lensMaxCap : Nat := 10000
def hydra_lensDecimals : Nat := 18
inductive HydraLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
