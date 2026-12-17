import Lean

/-
Arithmetic core of the crossing-three-cut argument for Chu--Fujita
Problem 5.2. The graph-theoretic cut identities are proved in the
accompanying Markdown note; this file checks the consequences of those
identities without claiming a formalization of graph connectivity.
-/

theorem crossing_min_cut_arithmetic
    (a b c d m ad bc : Nat)
    (ha : 3 <= a) (hb : 3 <= b) (hc : 3 <= c) (hd : 3 <= d)
    (hfour : a + b + c + d = 2 * m)
    (htwo : 6 = m + ad + bc) :
    m = 6 /\ ad = 0 /\ bc = 0 /\ a = 3 /\ b = 3 /\ c = 3 /\ d = 3 := by
  omega

theorem crossing_cut_matching_capacity
    (ab ac bd cd : Nat)
    (hA : ab + ac <= 1)
    (hD : bd + cd <= 1) :
    ab + ac + bd + cd <= 2 := by
  omega
