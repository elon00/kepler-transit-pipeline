import LeanVerify.Correctness
namespace LeanVerify
def kepler_transit_pipelineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kepler_transit_pipelineMint kepler_transit_pipelineInit 2 (2 * kepler_transit_pipelineUnitCostWei)).isSome = true := by decide
example : kepler_transit_pipelineMint { kepler_transit_pipelineInit with locked := 2 } 1 kepler_transit_pipelineUnitCostWei = none := by decide
example : kepler_transit_pipelineAcceptOwner kepler_transit_pipelineInit 0 = none := by decide
end LeanVerify
