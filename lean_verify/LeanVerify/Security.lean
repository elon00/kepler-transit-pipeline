import LeanVerify.Invariants
namespace LeanVerify
theorem kepler_transit_pipeline_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kepler_transit_pipelineMint st amt val = none := by
  simp [kepler_transit_pipelineMint, hLock]

theorem kepler_transit_pipeline_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kepler_transit_pipelineUnitCostWei) : kepler_transit_pipelineMint st amt val = none := by
  unfold kepler_transit_pipelineMint
  simp [Nat.not_le_of_lt hUnder]

theorem kepler_transit_pipeline_zero_owner_rejected (st : ContractState) :
    kepler_transit_pipelineAcceptOwner st 0 = none := by
  simp [kepler_transit_pipelineAcceptOwner]
end LeanVerify
