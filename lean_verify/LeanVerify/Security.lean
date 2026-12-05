import LeanVerify.Invariants
namespace LeanVerify
theorem fhex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhex_lensMint st amt val = none := by
  simp [fhex_lensMint, hLock]

theorem fhex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhex_lensUnitCostWei) : fhex_lensMint st amt val = none := by
  unfold fhex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhex_lens_zero_owner_rejected (st : ContractState) :
    fhex_lensAcceptOwner st 0 = none := by
  simp [fhex_lensAcceptOwner]
end LeanVerify
