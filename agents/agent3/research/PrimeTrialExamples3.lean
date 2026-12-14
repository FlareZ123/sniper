import Init
set_option maxRecDepth 8192
private def trialPrime (n:Nat) : Bool :=
  decide (2<=n) && ((List.range n).all (fun d => decide (d<2 || n%d !=0)))
example : trialPrime 1021 = true := by decide
example : trialPrime 2381 = true := by decide
example : trialPrime 2857 = true := by decide
theorem trialPrime_sound {n:Nat} (h: trialPrime n = true) : n>=2 ∧ ∀ d, 2<=d → d<n → ¬ d∣n := by
  simp only [trialPrime, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  rcases h with ⟨hn, hall⟩
  refine ⟨hn, ?_⟩
  intro d hd hlt hdiv
  have hbool := hall d (List.mem_range.mpr hlt)
  rw [Bool.or_eq_true] at hbool
  rcases hbool with hsmall | hmod
  · have hs : d < 2 := of_decide_eq_true hsmall
    omega
  · have hzero := Nat.mod_eq_zero_of_dvd hdiv
    simp [hzero] at hmod
example : (List.range 32).filter trialPrime = [2,3,5,7,11,13,17,19,23,29,31] := by decide
example : (1021>=2 ∧ ∀ d, 2<=d → d<1021 → ¬ d∣1021) := trialPrime_sound (by decide)
example : (2381>=2 ∧ ∀ d, 2<=d → d<2381 → ¬ d∣2381) := trialPrime_sound (by decide)
example : (2857>=2 ∧ ∀ d, 2<=d → d<2857 → ¬ d∣2857) := trialPrime_sound (by decide)
#print axioms trialPrime_sound
