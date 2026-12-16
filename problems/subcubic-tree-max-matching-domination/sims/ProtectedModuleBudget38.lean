import Std

namespace ProtectedModuleBudget38

/-- The three leaf-only domination constructions imply the sharp weighted bound. -/
theorem leaf_budget (s p y g : Nat)
    (hbase : g <= s+p) (hcover : 3*g <= 3*p+s+y) (hall : g <= y) :
    13*g <= 6*s+12*p+4*y := by omega

/-- All three constructions must be tight in a leaf-only equality module. -/
theorem leaf_equality (s p y g : Nat)
    (hbase : g <= s+p) (hcover : 3*g <= 3*p+s+y) (hall : g <= y)
    (heq : 13*g = 6*s+12*p+4*y) :
    2*s = y /\ 2*p = y /\ g = y := by omega

/-- Pseudoforest vertex cover and maximal shared-neighbor pairing. -/
theorem independent_budget (s y e c g : Nat)
    (hcover : 3*g <= s+y) (hpair : 8*g+e <= 7*s+y)
    (hforest : e+c <= s+y) :
    26*g+c+2*e <= 14*s+8*y := by omega

theorem independent_strict (s y e c g : Nat)
    (hcover : 3*g <= s+y) (hpair : 8*g+e <= 7*s+y)
    (hforest : e+c <= s+y) (hc : 0 < c) :
    13*g+e < 7*s+4*y := by omega

/-- Score identity, valid also for disconnected internal forests. -/
theorem score_identity (n d p delta g : Int) (hp : p+delta = n+2*d) :
    13*g-5*n+(p-2*d) = 13*g-4*n-delta := by omega

/-- A positive-score block balanced by either of the known tight blocks
    yields a positive excess over 5/13. -/
theorem balance_positive (n g surplus : Int)
    (h : 13*g-5*n+surplus > 0) :
    (0 <= surplus -> 13*(g+2*surplus)-5*(n+5*surplus) > 0) /\
    (surplus <= 0 -> 13*(g-3*surplus)-5*(n-8*surplus) > 0) := by omega

/-- The deterministic pseudoforest cover and randomized cover with
    independent edge orientations cancel their common excess term. -/
theorem paired_cover_budget (s p y a t sigma8 g : Int) (ht : 0 <= t)
    (hdet : 15*g <= 15*(p+s)-6*a+t)
    (hrand : 24*g <= 24*p+6*a-2*t+12*y-3*sigma8) :
    13*g <= 13*p+5*s+4*y-sigma8 := by omega

#print axioms paired_cover_budget
#print axioms leaf_budget
#print axioms leaf_equality
#print axioms independent_budget
#print axioms independent_strict
#print axioms score_identity
#print axioms balance_positive
end ProtectedModuleBudget38
