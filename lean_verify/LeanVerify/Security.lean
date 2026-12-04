import LeanVerify.Invariants
namespace LeanVerify
theorem futarch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : futarchMint st amt val = none := by
  simp [futarchMint, hLock]

theorem futarch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * futarchUnitCostWei) : futarchMint st amt val = none := by
  unfold futarchMint
  simp [Nat.not_le_of_lt hUnder]

theorem futarch_zero_owner_rejected (st : ContractState) :
    futarchAcceptOwner st 0 = none := by
  simp [futarchAcceptOwner]
end LeanVerify
