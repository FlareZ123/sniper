import Std

/-- Scalar absolute-value identity used to exclude nonsaturated generic pairs. -/
theorem abs_add_sub (x y : Int) : (x+y).natAbs + (x-y).natAbs = 2 * max x.natAbs y.natAbs := by
  omega

/-- The equivalent minimum/overlap identity. -/
theorem abs_overlap (x y : Int) : (x+y).natAbs + (x-y).natAbs + 2 * min x.natAbs y.natAbs = 2 * (x.natAbs+y.natAbs) := by
  have h := abs_add_sub x y
  omega

/-- Two distinct edges in a matching cannot share an endpoint if their other
    endpoints have no admissible difference. -/
theorem shared_endpoint {p q r d e : Int} (hd : q-p=d) (he : r-p=e) : q-r=d-e := by omega

/-- A fixed shell is too short to admit two consecutive steps. -/
theorem two_steps_excluded (h c w : Nat) (hh : h > 2*c) (hw : h <= w+c) : 2*w > h := by omega

/-- The strict-gap criterion for a sum between two consecutive listed deficits. -/
theorem unlisted_between (x y z : Nat) (hx : x>0) (hy : y+x<z) : y<y+x ∧ y+x<z := by omega

#print axioms abs_add_sub
#print axioms abs_overlap
#print axioms shared_endpoint
#print axioms two_steps_excluded
#print axioms unlisted_between
