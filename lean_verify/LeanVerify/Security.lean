import LeanVerify.Invariants
namespace LeanVerify
theorem gasless_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gaslessMint st amt val = none := by
  simp [gaslessMint, hLock]

theorem gasless_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gaslessUnitCostWei) : gaslessMint st amt val = none := by
  unfold gaslessMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasless_zero_owner_rejected (st : ContractState) :
    gaslessAcceptOwner st 0 = none := by
  simp [gaslessAcceptOwner]
end LeanVerify
