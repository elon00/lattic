import LeanVerify.Invariants
namespace LeanVerify
theorem lattic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : latticMint st amt val = none := by
  simp [latticMint, hLock]

theorem lattic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * latticUnitCostWei) : latticMint st amt val = none := by
  unfold latticMint
  simp [Nat.not_le_of_lt hUnder]

theorem lattic_zero_owner_rejected (st : ContractState) :
    latticAcceptOwner st 0 = none := by
  simp [latticAcceptOwner]
end LeanVerify
