import LeanVerify.Correctness
namespace LeanVerify
def rwagate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rwagate_gateMint rwagate_gateInit 2 (2 * rwagate_gateUnitCostWei)).isSome = true := by decide
example : rwagate_gateMint { rwagate_gateInit with locked := 2 } 1 rwagate_gateUnitCostWei = none := by decide
example : rwagate_gateAcceptOwner rwagate_gateInit 0 = none := by decide
end LeanVerify
