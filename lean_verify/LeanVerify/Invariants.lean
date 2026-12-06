import LeanVerify.Transitions
namespace LeanVerify
def zkpot_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkpot_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
