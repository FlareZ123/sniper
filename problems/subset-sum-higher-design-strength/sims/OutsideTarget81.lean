import Std
namespace Outside81

/-- Arithmetic consequence of full top-fiber periodicity. The hypotheses
are the prime-divisibility alternatives for the lower and upper unit residues.
The Fourier-to-counting and prime factorization arguments are external. -/
theorem residue_sieve (p A S r : Int)
    (hp : 3 ≤ p) (hA : 3 ≤ A) (hpa : p ∣ A)
    (hr : 0 ≤ r ∧ r < A)
    (hlo : ∀ t : Int, 1 ≤ t → t ≤ r → ¬ p ∣ t →
       p ∣ S + 1 ∨ p ∣ r - t + 1)
    (hhi : ∀ t : Int, r < t → t < A → ¬ p ∣ t →
       p ∣ S ∨ p ∣ r - t + 1) :
    (r = 0 ∧ p ∣ S) ∨ ((r = A-2 ∨ r = A-1) ∧ p ∣ S+1) := by
  have hn1 : ¬ p ∣ (1 : Int) := by
    intro h
    have := Int.le_of_dvd (by decide : (0 : Int) < 1) h
    omega
  have hn2 : ¬ p ∣ (2 : Int) := by
    intro h
    have := Int.le_of_dvd (by decide : (0 : Int) < 2) h
    omega
  have hnA1 : ¬ p ∣ A-1 := by
    intro h
    apply hn1
    have z := Int.dvd_sub hpa h
    exact (show p ∣ _ from by simpa only [show A - (A - 1) = 1 by omega] using z)
  have hnA2 : ¬ p ∣ A-2 := by
    intro h
    apply hn2
    have z := Int.dvd_sub hpa h
    rw [show A - (A - 2) = 2 by omega] at z
    exact z
  have low : ¬ p ∣ S+1 → r=0 := by
    intro hs
    by_cases he : r=0
    · exact he
    exfalso
    have h1 := (hlo 1 (by decide) (by omega) hn1).resolve_left hs
    by_cases h : r=1
    · apply hn1
      rw [show r - 1 + 1 = 1 by omega] at h1
      exact h1
    · have h2 := (hlo 2 (by decide) (by omega) hn2).resolve_left hs
      apply hn1
      have z := Int.dvd_sub h1 h2
      rw [show (r - 1 + 1) - (r - 2 + 1) = 1 by omega] at z
      exact z
  have high : ¬ p ∣ S → A-2 ≤ r := by
    intro hs
    by_cases he : A-2 ≤ r
    · exact he
    exfalso
    have h1 := (hhi (A-1) (by omega) (by omega) hnA1).resolve_left hs
    have h2 := (hhi (A-2) (by omega) (by omega) hnA2).resolve_left hs
    apply hn1
    have z := Int.dvd_sub h2 h1
    rw [show (r - (A-2) + 1) - (r - (A-1) + 1) = 1 by omega] at z
    exact z
  by_cases hs : p ∣ S
  · left
    refine ⟨low ?_, hs⟩
    intro ht
    apply hn1
    have z := Int.dvd_sub ht hs
    rw [show S + 1 - S = 1 by omega] at z
    exact z
  · right
    have rh := high hs
    refine ⟨by omega, ?_⟩
    by_cases ht : p ∣ S+1
    · exact ht
    · have := low ht
      omega

/-- Removing the summand divisible by p from the doubled fiber count. -/
theorem remove_multiple (p A S K V : Int) (hp : p ∣ A)
    (hV : 2*V = (S+1)*(2*K-A*S)) (hd : p ∣ V) :
    p ∣ 2*((S+1)*K) := by
  have h1 : p ∣ 2*V := by exact Int.dvd_mul_of_dvd_right hd
  have h2 : p ∣ (S+1)*(A*S) := by
    exact Int.dvd_mul_of_dvd_right (Int.dvd_mul_of_dvd_left hp)
  have z := Int.dvd_add h1 h2
  rw [hV, Int.mul_sub] at z
  have zz : (S+1)*(2*K) - (S+1)*(A*S) + (S+1)*(A*S) = 2*((S+1)*K) := by
    rw [Int.sub_add_cancel, Int.mul_left_comm]
  rwa [zz] at z

#print axioms residue_sieve
#print axioms remove_multiple
end Outside81
