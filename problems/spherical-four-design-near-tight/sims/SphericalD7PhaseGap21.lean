import Std

/- The lattice exclusion used by the d=7 phase-gap certificate. -/
theorem negative_lattice (C T : Int) (h : T = -17 + 4*C)
    (lo : -13 < T) (hi : T < -9) : False := by omega

theorem positive_lattice (C T : Int) (h : T = -21 + 4*C)
    (lo : 7 < T) (hi : T < 11) : False := by omega

/- The common-negative count C determines the number of opposite signs
   when both negative sets have size 14-e on a 35-element universe. -/
theorem sign_count (e C bothPos onlyX onlyY T : Int)
    (hx : C + onlyX = 14-e) (hy : C + onlyY = 14-e)
    (hn : C + bothPos + onlyX + onlyY = 35)
    (ht : T = C + bothPos - onlyX - onlyY) :
    T = -21 + 4*e + 4*C := by omega

#print axioms negative_lattice
#print axioms positive_lattice
#print axioms sign_count
