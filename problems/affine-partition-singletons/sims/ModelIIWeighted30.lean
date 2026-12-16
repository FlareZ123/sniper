import Std

/- Arithmetic cores of the weighted nonsecant obstruction. The geometry,
   finite-field character counts and Lagrange identities are analytic. -/

theorem weight_classes_at_most_three (r t rho n k : Nat)
    (ht : 0 < t) (hband : 6*t ≤ r+8) (hrho : 1 ≤ rho)
    (hk : k = 3*r+t) (hn : r+rho+1 ≤ n+t) : k < 4*n := by
  omega

theorem dependent_three_excluded (r t d n b : Nat)
    (ht : 0 < t) (hband : 6*t ≤ r+8)
    (hd : r+1 ≤ d) (hd' : d+1 ≤ r+t)
    (hn : 3*n ≤ 3*r+t) (hb : b+2*r+1 = d+n)
    (hcover : d ≤ 3*b) : False := by omega

theorem independent_three_excluded (r t d n b : Nat)
    (hband : 6*t ≤ r+8) (hd' : d+1 ≤ r+t)
    (hn : 3*n ≤ 3*r+t) (hb : b+2*r+1 = d+n)
    (hcover : 2*d ≤ r+6*b) : False := by omega

theorem two_types_excluded (r t d n b : Nat)
    (hband : 6*t ≤ r+8) (hd' : d+1 ≤ r+t)
    (hn : 3*n ≤ 3*r+t) (hb : b+2*r+1 = d+n)
    (hsize : 2*r+2 ≤ n+2*b) : False := by omega

#print axioms weight_classes_at_most_three
#print axioms dependent_three_excluded
#print axioms independent_three_excluded
#print axioms two_types_excluded
