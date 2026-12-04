-- Grounded in qmoosa-lending-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_lending_dashboardUnitCostWei : Nat := 100000
def qmoosa_lending_dashboardMaxCap : Nat := 10000
def qmoosa_lending_dashboardDecimals : Nat := 18
inductive QmoosaLendingDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
