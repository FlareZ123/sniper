import Lean

-- Only scalar reductions. Geometric premises are proved in accompanying note.
theorem e9_impossible (J S F H6 E : Int)
    (hJ : J ≤ 18) (hS : 0 ≤ S) (hF : F ≤ 19)
    (hmark : 2*H6 ≤ S) (hlower : 369 - 36*F - 6*H6 ≤ E)
    (henergy : E = 948 - 187*9 + 17*(J-S)) : False := by omega

theorem e6_impossible (J S I E : Int)
    (hJ : J ≤ 18) (hS : 0 ≤ S) (hI : 30 ≤ I)
    (hIenergy : 5*I ≤ E) (henergy : E = 948 - 187*6 + 17*(J-S)) : False := by omega

theorem e5_boundary (J S H6 E : Int)
    (hJ : J ≤ 18) (hJeven : J % 2 = 0) (hSeven : S % 2 = 0)
    (hS : 0 ≤ S) (hH6 : 0 ≤ H6) (hmark : 2*H6 ≤ S)
    (hlower : 301 - 6*H6 ≤ E)
    (henergy : E = 948 - 187*5 + 17*(J-S)) : J = 18 ∧ S = 0 ∧ H6 = 0 ∧ E = 319 := by omega

theorem e5_low_types (H1 H2 H3 H4 : Int)
    (a : 0 ≤ H1) (b : 0 ≤ H2) (c : 0 ≤ H3) (d : 0 ≤ H4)
    (h : 4*H1 + 6*H2 + 6*H3 + 4*H4 = 18) : H1+H2+H3+H4 ≤ 4 := by omega

theorem e5_pencil (n t : Int) (ht : 0 ≤ t) (h : 5*n = 12 + 17*t) : 4 ≤ t := by omega

theorem e5_cover_impossible (I N T : Int)
    (hI : I ≤ 4) (hN : 307 - 18*I ≤ N) (hT : 4*N ≤ T) (hTotal : T = 102) : False := by omega

theorem e2_bound (J V E D : Int) (hj : J ≤ 18) (hv : V % 2 = 0)
    (he : 170 ≤ E) (heq : E = 608 - 17*V) (hd : D = J+V) : V ≤ 24 ∧ D ≤ 42 := by omega

theorem bad_normal_rechart (b w : Int) (hb : b = 2 ∨ b = 3) (hw : w = 2 ∨ w = 3) :
    w + (18-b-w)*(11-w) > 36 := by
  rcases hb with rfl | rfl <;> rcases hw with rfl | rfl <;> decide

theorem bad_pair_rechart (b : Int) (hb : b = 2 ∨ b = 3) : 142 - 11*b > 36 ∧ 138 - 11*b > 36 := by omega

#print axioms e9_impossible
#print axioms e6_impossible
#print axioms e5_boundary
#print axioms e5_low_types
#print axioms e5_pencil
#print axioms e5_cover_impossible
#print axioms e2_bound
#print axioms bad_normal_rechart
#print axioms bad_pair_rechart
