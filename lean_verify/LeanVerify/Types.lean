-- Grounded in themis-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def themis_kitUnitCostWei : Nat := 100000
def themis_kitMaxCap : Nat := 10000
def themis_kitDecimals : Nat := 18
inductive ThemisKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
