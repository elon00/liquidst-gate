import LeanVerify.Correctness
namespace LeanVerify
def liquidst_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (liquidst_gateMint liquidst_gateInit 2 (2 * liquidst_gateUnitCostWei)).isSome = true := by decide
example : liquidst_gateMint { liquidst_gateInit with locked := 2 } 1 liquidst_gateUnitCostWei = none := by decide
example : liquidst_gateAcceptOwner liquidst_gateInit 0 = none := by decide
end LeanVerify
