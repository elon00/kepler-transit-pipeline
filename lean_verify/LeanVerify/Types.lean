-- Grounded in kepler-transit-pipeline (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kepler_transit_pipelineUnitCostWei : Nat := 100000
def kepler_transit_pipelineMaxCap : Nat := 10000
def kepler_transit_pipelineDecimals : Nat := 18
inductive KeplerTransitPipelineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
