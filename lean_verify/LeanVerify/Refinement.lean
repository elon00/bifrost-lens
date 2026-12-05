import LeanVerify.Correctness
namespace LeanVerify
def bifrost_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bifrost_lensMint bifrost_lensInit 2 (2 * bifrost_lensUnitCostWei)).isSome = true := by decide
example : bifrost_lensMint { bifrost_lensInit with locked := 2 } 1 bifrost_lensUnitCostWei = none := by decide
example : bifrost_lensAcceptOwner bifrost_lensInit 0 = none := by decide
end LeanVerify
