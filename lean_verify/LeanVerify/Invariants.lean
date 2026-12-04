import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_lending_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_lending_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
