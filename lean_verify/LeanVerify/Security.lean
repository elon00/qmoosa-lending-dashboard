import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_lending_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_lending_dashboardMint st amt val = none := by
  simp [qmoosa_lending_dashboardMint, hLock]

theorem qmoosa_lending_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_lending_dashboardUnitCostWei) : qmoosa_lending_dashboardMint st amt val = none := by
  unfold qmoosa_lending_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_lending_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_lending_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_lending_dashboardAcceptOwner]
end LeanVerify
