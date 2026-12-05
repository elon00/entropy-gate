import LeanVerify.Correctness
namespace LeanVerify
def entropy_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (entropy_gateMint entropy_gateInit 2 (2 * entropy_gateUnitCostWei)).isSome = true := by decide
example : entropy_gateMint { entropy_gateInit with locked := 2 } 1 entropy_gateUnitCostWei = none := by decide
example : entropy_gateAcceptOwner entropy_gateInit 0 = none := by decide
end LeanVerify
