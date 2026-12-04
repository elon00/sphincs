import LeanVerify.Correctness
namespace LeanVerify
def sphincsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sphincsMint sphincsInit 2 (2 * sphincsUnitCostWei)).isSome = true := by decide
example : sphincsMint { sphincsInit with locked := 2 } 1 sphincsUnitCostWei = none := by decide
example : sphincsAcceptOwner sphincsInit 0 = none := by decide
end LeanVerify
