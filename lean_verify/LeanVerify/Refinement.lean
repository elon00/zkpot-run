import LeanVerify.Correctness
namespace LeanVerify
def zkpot_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkpot_runMint zkpot_runInit 2 (2 * zkpot_runUnitCostWei)).isSome = true := by decide
example : zkpot_runMint { zkpot_runInit with locked := 2 } 1 zkpot_runUnitCostWei = none := by decide
example : zkpot_runAcceptOwner zkpot_runInit 0 = none := by decide
end LeanVerify
