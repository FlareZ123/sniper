import Std

/- Arithmetic and abstract bipartite-edge lemmas for the rank n+1
   signed-cube equality proof.  The real spectral argument is not
   formalized here. -/

theorem splitGap (m k j : Nat) (hm : 5 ≤ m) (hk : 3 ≤ k)
    (hj : 3 ≤ j) (hs : k+j = m+2) : 2*m < k*j := by
  let a := k-3
  let b := j-3
  have ha : k = a+3 := by omega
  have hb : j = b+3 := by omega
  have hab : a+b+4=m := by omega
  rw [ha,hb,Nat.add_mul,Nat.mul_add,Nat.mul_add]
  omega

theorem sharedLeft {A B : Type} (a : A) (b c : B) (e : A × B)
    (hbc : b ≠ c) (h1 : e.1 = a ∨ e.2 = b)
    (h2 : e.1 = a ∨ e.2 = c) : e.1 = a := by
  rcases h1 with h | h
  · exact h
  rcases h2 with h' | h'
  · exact h'
  exact False.elim (hbc (h.symm.trans h'))

theorem sharedRight {A B : Type} (a c : A) (b : B) (e : A × B)
    (hac : a ≠ c) (h1 : e.1 = a ∨ e.2 = b)
    (h2 : e.1 = c ∨ e.2 = b) : e.2 = b := by
  rcases h1 with h | h
  · rcases h2 with h' | h'
    · exact False.elim (hac (h.symm.trans h'))
    · exact h'
  · exact h

/-- Three distinct right endpoints cannot all lie in a two-point set. -/
theorem twoChoice {B : Type} (b c x y z : B)
    (hx : x = b ∨ x = c) (hy : y = b ∨ y = c)
    (hz : z = b ∨ z = c) : x = y ∨ x = z ∨ y = z := by
  rcases hx with h | h <;> rcases hy with h' | h' <;> rcases hz with h'' | h'' <;> simp_all

#print axioms splitGap
#print axioms sharedLeft
#print axioms sharedRight
#print axioms twoChoice
