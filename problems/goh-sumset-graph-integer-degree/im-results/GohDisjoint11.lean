import Std

set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- Only arithmetic lemmas: no formalization of additive combinatorics here.
theorem highCap (p b c d g : Nat) (hg : g + d = c)
    (h : 2 * (b+c) + 2*c <= p+1+4*g) : 2*b+4*d <= p+1 := by omega

theorem lowCap (p b c d s u : Nat) (hs : s+2 >= 3*b+c)
    (hp : p=s+u) (hl : 3*d <= u+c) : 3*(b+d) <= p+2 := by omega

theorem packingSlack (p b c d g : Nat) (hg : g+d=c)
    (h : 2*b+4*c <= p+6*g) : 2*b+4*d <= p+2*g := by omega

theorem largeCutoff (p : Nat) (hp : p >= 1000) :
    119*(p+2)*(6*p+35) < 720*p*p := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hp
  subst p
  simp only [Nat.mul_add, Nat.add_mul]
  have he1 : 119*n*(6*n) = 714*(n*n) := by grind
  have he2 : 720*n*n = 720*(n*n) := by grind
  omega

#print axioms highCap
#print axioms lowCap
#print axioms packingSlack
#print axioms largeCutoff
