import LeanVerify.Correctness
namespace LeanVerify
def hydra_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hydra_lensMint hydra_lensInit 2 (2 * hydra_lensUnitCostWei)).isSome = true := by decide
example : hydra_lensMint { hydra_lensInit with locked := 2 } 1 hydra_lensUnitCostWei = none := by decide
example : hydra_lensAcceptOwner hydra_lensInit 0 = none := by decide
end LeanVerify
