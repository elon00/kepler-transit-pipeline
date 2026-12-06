import LeanVerify.Transitions
namespace LeanVerify
def kepler_transit_pipelineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kepler_transit_pipelineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
