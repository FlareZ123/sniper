import Std

/-! Scalar inequalities for the independent-mask interpolation theorem. -/
theorem occupied_unit_budget (d t u a : Nat) (hd : d≤3)
    (ht : t+d=15) (hu : u+2*d=15) (ha : a+9=t) : u=2*a+3 ∧ a≤6 := by omega

theorem type_counts_impossible (u a n1 n2 : Nat)
    (hu : u=2*a+3) (hn : n1+n2≤u)
    (h1 : u-n1≤a) (h2 : u-n2≤a) : False := by omega

theorem common_extra_uniform (d t u j : Nat)
    (ht : t+d=15) (hu : u+2*d=15) (hj : d≤j) (hj' : j<t) : t-1-j<u := by omega

theorem repeated_unit_ray (d n a : Nat) (hd : d≤3) (ha : a≤2)
    (hn : n≤15) (hcount : 15-2*d≤n) (hmod : (a+8*n)%17=0) : False := by
  have hn2 : n=2*a := by omega
  omega

#print axioms occupied_unit_budget
#print axioms type_counts_impossible
#print axioms common_extra_uniform
#print axioms repeated_unit_ray
