import Std

/-- The arithmetic consequence of the Part V five-sibling mass identity:
five disjoint arms of mass A plus a positive central core cannot fit in
the 726 units of internal mass when A>363. -/
theorem five_sibling_mass_bound (A c : Int)
    (hc : 0 < c)
    (h : c + 5 * A = 726) : A <= 145 := by
  omega

/-- The high-A five-sibling case in the Part V prose is impossible. The
central 121-block lower bound is included as stated there, although the
mass identity and positivity already suffice. -/
theorem five_sibling_mass_high_A (A c : Int)
    (hA : 363 < A)
    (hc : 0 < c)
    (h : c + 5 * A = 726)
    (_hblock : 121 <= c + 2 * A) : False := by
  omega
