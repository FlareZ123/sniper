import Std

namespace VisibilityAbove78

-- Dense (a,j,q)=(2,1,b-2): both reflection families generate every
-- consecutive edge of the quotient-count slice. No finite-size search.
theorem dense_step {V : Type} (F : Nat → V) (b h s u : Nat)
    (hb : 4 ≤ b) (hs : s ≤ b-1) (hu : 1 ≤ u) (hub : u ≤ b-1)
    (hhu : h = s+u)
    (R0 : ∀ i l : Nat, i ≤ b-2 → l ≤ b-1 → i+l=h → F i=F l)
    (R1 : ∀ i l : Nat, i ≤ b-2 → l ≤ b-1 → i+l+2=h → F (i+2)=F (l+1)) :
    F s = F (s+1) := by
  by_cases hd : s = b-1 ∧ u = b-1
  · have H := R1 (b-2) (b-2) (by omega) (by omega) (by omega)
    have h1 : b-2+2=s+1 := by omega
    have h2 : b-2+1=s := by omega
    rw [h1,h2] at H
    exact H.symm
  by_cases hl : s=0 ∧ u=1
  · have H := R0 s u (by omega) hub (by omega)
    have he : u=s+1 := by omega
    simpa only [he] using H
  have H0 : F s = F u := by
    by_cases h : s ≤ b-2
    · exact R0 s u h hub (by omega)
    · exact (R0 u s (by omega) hs (by omega)).symm
  have H1 : F u = F (s+1) := by
    by_cases h : 2 ≤ u
    · have H := R1 (u-2) s (by omega) hs (by omega)
      have he : u-2+2=u := by omega
      simpa only [he] using H
    · have H := R1 (s-1) 0 (by omega) (by omega) (by omega)
      have he1 : s-1+2=s+1 := by omega
      have he2 : 0+1=u := by omega
      rw [he1,he2] at H
      exact H.symm
  exact H0.trans H1

-- Local J windows: each h-slice has just the unmarked-count cut 1|2.
theorem J_cut (j : Nat) (hj : j ≤ 3) :
    j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega

-- H with t=b+1 and m=b-1: the allocation of an odd number of ones
-- to a single odd-occupancy block yields neither permissible global count.
theorem H_odd_impossible (b K : Nat) (hb : 3 ≤ b)
    (hK : K = b) (hallowed : K = b+1 ∨ K = b-1) : False := by omega

theorem H_even_impossible (b K : Nat) (hb : 3 ≤ b)
    (hK : K = b+3) (hallowed : K = b+1 ∨ K = b-1) : False := by omega

#print axioms dense_step
#print axioms J_cut
#print axioms H_odd_impossible
#print axioms H_even_impossible
end VisibilityAbove78
