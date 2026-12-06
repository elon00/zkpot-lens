import LeanVerify.Transitions
namespace LeanVerify
def zkpot_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkpot_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
