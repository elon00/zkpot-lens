-- Grounded in zkpot-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkpot_lensUnitCostWei : Nat := 100000
def zkpot_lensMaxCap : Nat := 10000
def zkpot_lensDecimals : Nat := 18
inductive ZkpotLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
