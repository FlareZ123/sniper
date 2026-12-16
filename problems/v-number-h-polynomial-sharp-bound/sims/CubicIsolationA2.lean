import Lean
set_option linter.unusedVariables false

-- Scalar part of the local three-colour improvement argument.
-- The graph lemmas are proved in the accompanying manuscript.

theorem singleton_defects (n m z t : Int)
    (hm : 0 ≤ m) (hz : 0 ≤ z) (ht : 0 ≤ t)
    (harrows : n-m ≥ n-z+t) : m ≤ z ∧ t ≤ z-m := by omega

theorem defect_neighbourhood (m z r t b : Int)
    (hm : 0 ≤ m) (hmz : m ≤ z) (ht : t ≤ z-m)
    (hpack : z ≤ 7*r)
    (hb : b ≤ 94*m + 94*r + 46*(z+t) + 22) :
    b ≤ 1074*r + 22 := by omega

theorem local_gain_count (n b c r q : Int)
    (hc : 0 ≤ c) (hq : 0 ≤ q)
    (hcover : n ≤ b+10*c) (hb : b ≤ 1074*r+22)
    (hpack : c ≤ 94*q) : n ≤ 1074*(r+q)+22 := by omega

theorem cubic_density (n v r q : Int)
    (hs : 3*v ≤ n+1-(r+q)) (hn : n ≤ 1074*(r+q)+22) :
    3222*v ≤ 1073*n+1096 := by omega

theorem cubic_neighbourhood_bound (n h v w : Int)
    (hn : h ≤ n-4) (hw : 3*w ≤ h+1) (hv : v ≤ 1+w) :
    3*v ≤ n := by omega

#print axioms singleton_defects
#print axioms defect_neighbourhood
#print axioms local_gain_count
#print axioms cubic_density
#print axioms cubic_neighbourhood_bound
