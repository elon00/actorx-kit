-- Grounded in actorx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def actorx_kitUnitCostWei : Nat := 100000
def actorx_kitMaxCap : Nat := 10000
def actorx_kitDecimals : Nat := 18
inductive ActorxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
