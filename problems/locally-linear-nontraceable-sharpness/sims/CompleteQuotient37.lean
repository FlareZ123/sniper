import Std

/-- Three positive boundary lengths, none below six, total below twenty. -/
theorem triple_lengths (a b c : Nat) (ha : 6 ≤ a) (hab : a ≤ b)
    (hbc : b ≤ c) (hs : a+b+c < 20) : a = 6 ∧ b = 6 ∧ c ≤ 7 := by
  omega

/-- At most two tricolored triangles when the per-boundary double counts
    are bounded by 1,1,2. The graph-to-product injection is analytic. -/
theorem rainbow_bound (u v w R : Nat) (hu : u ≤ 1) (hv : v ≤ 1)
    (hw : w ≤ 2) (hR : R ≤ u*v*w) : R ≤ 2 := by
  have huv : u*v ≤ 1 := Nat.mul_le_mul hu hv
  have hprod : u*v*w ≤ 1*2 := Nat.mul_le_mul huv hw
  omega

/-- Triangle-edge double count, specialized to zero local surplus. -/
theorem no_high_surplus (n m ei ec ti tm R : Nat)
    (hi : ei = n+ti) (hm : m = ei+ec)
    (ht : 2*ei = n+3*ti+tm)
    (hc : 2*ec = 2*tm+3*R) (hR : R ≤ 2) : m ≤ 2*n+3 := by
  omega

#print axioms triple_lengths
#print axioms rainbow_bound
#print axioms no_high_surplus
