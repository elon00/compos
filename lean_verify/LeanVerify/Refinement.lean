import LeanVerify.Correctness
namespace LeanVerify
def composInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (composMint composInit 2 (2 * composUnitCostWei)).isSome = true := by decide
example : composMint { composInit with locked := 2 } 1 composUnitCostWei = none := by decide
example : composAcceptOwner composInit 0 = none := by decide
end LeanVerify
