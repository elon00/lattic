import LeanVerify.Correctness
namespace LeanVerify
def latticInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (latticMint latticInit 2 (2 * latticUnitCostWei)).isSome = true := by decide
example : latticMint { latticInit with locked := 2 } 1 latticUnitCostWei = none := by decide
example : latticAcceptOwner latticInit 0 = none := by decide
end LeanVerify
