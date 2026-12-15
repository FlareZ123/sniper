import Std.Tactic

-- Cardinality reduction: the two incidence inequalities eliminate u.
theorem triple_support_bound (r j u : Nat)
    (h1 : 2*j ≤ 4*r+u) (h2 : 3*j+2*u ≤ 8*r) :
    7*j ≤ 16*r := by omega

theorem triple_incidence_bound (r u v w : Nat)
    (inc : u+2*v+3*w ≤ 4*r) (q : v+4*u ≤ 4*r) :
    7*(u+v+w) ≤ 16*r := by omega

theorem triple_increment (n d e b newRoots : Int)
    (hb : b = 2*n+e) (hn : newRoots ≥ b+4*d+2*e+1) :
    3*b+9-newRoots ≤ 4*(n-d)+8 := by omega

theorem three_distinct_heights (b d e s : Int)
    (dim : b ≥ 2*d+e) (h : s ≥ 3*b+1) :
    s ≥ b+4*d+2*e+1 := by omega

theorem two_distinct_heights (b d e s : Int)
    (dim : b ≥ 2*d+e) (h : s ≥ 2*b+2*d+e-2+3) :
    s ≥ b+4*d+2*e+1 := by omega

theorem one_height_collinear (b d e f s : Int)
    (hf : f ≥ 2*(d-1)+e) (h : s ≥ b+2*f+5) :
    s ≥ b+4*d+2*e+1 := by omega

theorem triangle_many_fibers (b d e f s : Int)
    (hf : f ≥ 2*(d-2)+e+2) (h : s ≥ b+2*f+6) :
    s ≥ b+4*d+2*e+1 := by omega

theorem triangle_minimal_fibers (b d e f s : Int)
    (hf : f ≥ 2*(d-2)+e) (h : s ≥ b+2*f+3+6) :
    s ≥ b+4*d+2*e+1 := by omega

theorem triangle_centerless_zero_fiber (b d f s : Int)
    (hf : f ≥ 2*(d-2)+1) (h : s ≥ b+2*f+1+6) :
    s ≥ b+4*d+1 := by omega

#print axioms triple_support_bound
#print axioms triple_incidence_bound
#print axioms triple_increment
#print axioms three_distinct_heights
#print axioms two_distinct_heights
#print axioms one_height_collinear
#print axioms triangle_many_fibers
#print axioms triangle_minimal_fibers
#print axioms triangle_centerless_zero_fiber
