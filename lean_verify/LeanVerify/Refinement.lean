import LeanVerify.Correctness
namespace LeanVerify
def relaypor_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (relaypor_gateMint relaypor_gateInit 2 (2 * relaypor_gateUnitCostWei)).isSome = true := by decide
example : relaypor_gateMint { relaypor_gateInit with locked := 2 } 1 relaypor_gateUnitCostWei = none := by decide
example : relaypor_gateAcceptOwner relaypor_gateInit 0 = none := by decide
end LeanVerify
