import Std

namespace ThreadKernel121

-- A path whose length exceeds its net BFS height by one has exactly one
-- horizontal step and no descending steps.
theorem one_horizontal (a b c L h : Nat)
    (hl : L = a + b + c) (hh : a = h + b) (hs : L = h + 1) :
    b = 0 ∧ c = 1 := by omega

-- A slack-one support inequality rules out a positive uniform offset.
theorem offset_impossible (a b c d D j : Nat)
    (ha : a = c + j) (hb : b = d + j)
    (support : a + b ≤ D + 1) (triangle : D ≤ c + d) : j = 0 := by omega

-- The degree sum and cyclomatic identity bound the number of kernel vertices.
theorem kernel_vertices (n m c : Nat)
    (hc : m + 1 = n + c) (deg : 3*n ≤ 2*m) : n + 2 ≤ 2*c := by omega

theorem kernel_edges (n m c : Nat)
    (hc : m + 1 = n + c) (deg : 3*n ≤ 2*m) : m + 3 ≤ 3*c := by omega

-- Parent surplus plus horizontal edges is exactly the cycle rank.
theorem parent_budget (n m c V H P : Nat)
    (hc : m + 1 = n + c) (split : m = V + H)
    (tree : V + 1 = n + P) : P + H = c := by omega

-- Integer membership of a slope-one or minus-one rank-one intersection.
theorem rank_one_plus (l r L R t b : Int) :
    (l ≤ t ∧ t ≤ r ∧ L ≤ t+b ∧ t+b ≤ R) ↔
    max l (L-b) ≤ t ∧ t ≤ min r (R-b) := by omega

theorem rank_one_minus (l r L R t b : Int) :
    (l ≤ t ∧ t ≤ r ∧ L ≤ b-t ∧ b-t ≤ R) ↔
    max l (b-R) ≤ t ∧ t ≤ min r (b-L) := by omega

-- Rank-two consistency is characterized by the two determinant identities.
theorem cramer_t (a b c d e f t u : Int)
    (h1 : a*t+b*u=c) (h2 : d*t+e*u=f) :
    (a*e-b*d)*t=c*e-b*f := by
  calc
    (a*e-b*d)*t = (a*t+b*u)*e-b*(d*t+e*u) := by grind
    _ = c*e-b*f := by rw [h1,h2]

theorem cramer_u (a b c d e f t u : Int)
    (h1 : a*t+b*u=c) (h2 : d*t+e*u=f) :
    (a*e-b*d)*u=a*f-c*d := by
  calc
    (a*e-b*d)*u = a*(d*t+e*u)-(a*t+b*u)*d := by grind
    _ = a*f-c*d := by rw [h1,h2]

end ThreadKernel121
#print axioms ThreadKernel121.one_horizontal
#print axioms ThreadKernel121.offset_impossible
#print axioms ThreadKernel121.kernel_vertices
#print axioms ThreadKernel121.kernel_edges
#print axioms ThreadKernel121.parent_budget
#print axioms ThreadKernel121.rank_one_plus
#print axioms ThreadKernel121.rank_one_minus
#print axioms ThreadKernel121.cramer_t
#print axioms ThreadKernel121.cramer_u
