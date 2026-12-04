import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_lending_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_lending_dashboardMint qmoosa_lending_dashboardInit 2 (2 * qmoosa_lending_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_lending_dashboardMint { qmoosa_lending_dashboardInit with locked := 2 } 1 qmoosa_lending_dashboardUnitCostWei = none := by decide
example : qmoosa_lending_dashboardAcceptOwner qmoosa_lending_dashboardInit 0 = none := by decide
end LeanVerify
