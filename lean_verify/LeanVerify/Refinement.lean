import LeanVerify.Correctness
namespace LeanVerify
def surgexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (surgexMint surgexInit 2 (2 * surgexUnitCostWei)).isSome = true := by decide
example : surgexMint { surgexInit with locked := 2 } 1 surgexUnitCostWei = none := by decide
example : surgexAcceptOwner surgexInit 0 = none := by decide
end LeanVerify
