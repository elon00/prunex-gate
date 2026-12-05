import LeanVerify.Correctness
namespace LeanVerify
def prunex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prunex_gateMint prunex_gateInit 2 (2 * prunex_gateUnitCostWei)).isSome = true := by decide
example : prunex_gateMint { prunex_gateInit with locked := 2 } 1 prunex_gateUnitCostWei = none := by decide
example : prunex_gateAcceptOwner prunex_gateInit 0 = none := by decide
end LeanVerify
