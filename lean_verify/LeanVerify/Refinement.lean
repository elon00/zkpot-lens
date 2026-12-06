import LeanVerify.Correctness
namespace LeanVerify
def zkpot_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkpot_lensMint zkpot_lensInit 2 (2 * zkpot_lensUnitCostWei)).isSome = true := by decide
example : zkpot_lensMint { zkpot_lensInit with locked := 2 } 1 zkpot_lensUnitCostWei = none := by decide
example : zkpot_lensAcceptOwner zkpot_lensInit 0 = none := by decide
end LeanVerify
