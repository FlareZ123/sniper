import Std

/-- Unnormalised Bernstein coefficients of a product of positive-endpoint
linear forms `a*(1-u)+b*u`. Degree elevation appends `(1,1)`. -/
def bernCoeff : List (Nat × Nat) → Nat → Nat
  | [], i => if i = 0 then 1 else 0
  | (a,b)::xs, 0 => a * bernCoeff xs 0
  | (a,b)::xs, i+1 => a * bernCoeff xs (i+1) + b * bernCoeff xs i

theorem bernCoeff_pos (xs : List (Nat × Nat))
    (h : ∀ ab ∈ xs, 0 < ab.1 ∧ 0 < ab.2)
    (i : Nat) (hi : i ≤ xs.length) : 0 < bernCoeff xs i := by
  induction xs generalizing i with
  | nil =>
    simp at hi
    subst i
    simp [bernCoeff]
  | cons ab xs ih =>
    have hp := h ab (by simp)
    have ht : ∀ ab ∈ xs, 0 < ab.1 ∧ 0 < ab.2 := by
      intro ab ha
      exact h ab (by simp [ha])
    cases i with
    | zero =>
      simpa [bernCoeff] using Nat.mul_pos hp.1 (ih ht 0 (Nat.zero_le _))
    | succ i =>
      have hi' : i ≤ xs.length := by simpa using hi
      have hm := Nat.mul_pos hp.2 (ih ht i hi')
      simp only [bernCoeff]
      omega

theorem adjacent_counts (n0 n1 n2 n3 : Nat)
    (h : n0+n1+n2+n3=4) (hL : 2≤n0+n1) (hR : 2≤n2+n3)
    (h1 : n1>0) (he : n1%2=0) (hout : 1≤n0+n3) :
    n0=0 ∧ n1=2 ∧ n2+n3=2 ∧ n2≤1 := by omega

theorem nonadjacent_counts (n0 n1 n2 n3 : Nat)
    (h : n0+n1+n2+n3=4) (h0 : n0≤1) (h3 : n3≤1)
    (ho : (n1+n2)%2=1) : n0+n3=1 ∧ n1+n2=3 := by omega

theorem adjacent_gap (w c k : Nat) (h : 2*c=w+2*k) (hc : c<w) (hk : k>0) :
    k<c ∧ 2*k<w := by omega

theorem nonadjacent_gap (w b k : Nat) (h : w=2*(k+b)) (hk : k>0)
    (x : Nat) (hx : x≤b) : k<w-x := by omega

theorem n1_three_forced (u a b c k : Nat)
    (ha : a=k) (h : 2*(a+b+c)=3*u+2*k) (hbc : b≤c) (hc : c<u) :
    2*b+2*c=3*u ∧ u<2*b ∧ u<2*c ∧ b<u := by omega

#print axioms bernCoeff_pos
#print axioms adjacent_counts
#print axioms nonadjacent_counts
#print axioms adjacent_gap
#print axioms nonadjacent_gap
#print axioms n1_three_forced
