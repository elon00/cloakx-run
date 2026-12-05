import LeanVerify.Correctness
namespace LeanVerify
def cloakx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cloakx_runMint cloakx_runInit 2 (2 * cloakx_runUnitCostWei)).isSome = true := by decide
example : cloakx_runMint { cloakx_runInit with locked := 2 } 1 cloakx_runUnitCostWei = none := by decide
example : cloakx_runAcceptOwner cloakx_runInit 0 = none := by decide
end LeanVerify
