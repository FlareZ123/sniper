import Std

/-! Finite dimension, root-count and atom-count obligations in the
quadratic-relation descent. Real moment cones, projective Bezout,
and binary interpolation are proved in the accompanying manuscript. -/
namespace QuadraticRelation35

theorem graph_descent (m : Nat) (hm : 1 <= m) (hm4 : m <= 4) :
    m - 1 + 6 <= 9 ∧ m - 1 + 6 < 15 := by omega

theorem conic_descent (m : Nat) (hm : m <= 4) :
    m + 5 <= 9 ∧ m + 5 < 1 + 5 + 9 := by omega

theorem collapsed_budget (n s : Nat) (hn : n <= 9) (hs : 2 <= s) (hsn : s <= n) :
    2*n-s <= 16 := by omega

theorem graph_zero_support_budget (m b s : Nat) (hm : m <= 4) (hb : b <= 4)
    (hs : s <= 1) : m - 1 + b + s <= 8 := by omega

theorem relation_budget (m b : Nat) (hm : m <= 4) (hb : b <= 5) :
    m - 1 + b <= 8 := by omega

theorem relation_free_budget (m b : Nat) (hm : m <= 4) (hb : b <= 4) :
    m + b <= 8 := by omega

theorem octic_roots (n : Nat) (h : 2*n <= 8) : n <= 4 := by omega
theorem quartic_roots (n : Nat) (h : 2*n <= 4) : n <= 2 := by omega

-- A nonzero binary quartic negative at one point cannot have two
-- distinct locally nonnegative double zeros: degree budget then forces
-- the quartic to be a constant times two squares. This checks only
-- the degree bound, not that real factorization argument.
theorem two_even_roots_exhaust_quartic (n : Nat) (h1 : n >= 2) (h2 : 2*n <= 4) :
    n = 2 := by omega

-- Two line components with nonzero B have at most one mixed zero;
-- otherwise nonzero D gives at most two. If the total can exceed
-- three, both restrictions of B must vanish identically.
theorem two_line_case (a b : Nat) (ba bb : Bool)
    (ha : a <= if ba then 1 else 2) (hb : b <= if bb then 1 else 2)
    (h : 3 < a+b) :
    ba = false ∧ bb = false ∧ a = 2 ∧ b = 2 := by
  cases ba <;> cases bb <;> simp_all <;> omega

theorem free_line_budget (b s : Nat) (hb : b <= 3) (hs : s <= 1) :
    4 + b + s <= 8 := by omega

theorem conic_interpolation_budget (b s : Nat) (hb : b <= 4) (hs : s <= 1) :
    b+s <= 5 := by omega

-- Elementary Bezout contradiction arithmetic for four singular
-- quartic points plus one more point on a conic.
theorem quartic_singularity_budget : 2*4+1 > 4*2 := by decide
theorem cubic_singularity_budget : 2*2 > 3*1 := by decide

#print axioms graph_descent
#print axioms conic_descent
#print axioms collapsed_budget
#print axioms graph_zero_support_budget
#print axioms relation_budget
#print axioms relation_free_budget
#print axioms octic_roots
#print axioms quartic_roots
#print axioms two_even_roots_exhaust_quartic
#print axioms two_line_case
#print axioms free_line_budget
#print axioms conic_interpolation_budget
#print axioms quartic_singularity_budget
#print axioms cubic_singularity_budget
end QuadraticRelation35
