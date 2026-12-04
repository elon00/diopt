import LeanVerify.Correctness
namespace LeanVerify
def dioptInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dioptMint dioptInit 2 (2 * dioptUnitCostWei)).isSome = true := by decide
example : dioptMint { dioptInit with locked := 2 } 1 dioptUnitCostWei = none := by decide
example : dioptAcceptOwner dioptInit 0 = none := by decide
end LeanVerify
