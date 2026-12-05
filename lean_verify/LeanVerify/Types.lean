-- Grounded in fhex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhex_lensUnitCostWei : Nat := 100000
def fhex_lensMaxCap : Nat := 10000
def fhex_lensDecimals : Nat := 18
inductive FhexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
