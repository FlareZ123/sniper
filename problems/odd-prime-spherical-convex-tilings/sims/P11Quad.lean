import Std

-- Euler's formula, the degree bound, and the non-edge-to-edge condition
-- restrict the number T of straight-angle vertices in an 11-tile
-- quadrilateral tiling to the following even values.
theorem p11QuadEulerT (v e t : Nat)
    (he : v + 11 = e + 2)
    (hc : 44 + t = 2 * e)
    (hd : 3 * v ≤ 2 * e)
    (ht : 0 < t) :
    t = 2 ∨ t = 4 ∨ t = 6 ∨ t = 8 ∨ t = 10 := by
  omega

-- For each of the four angle tuples produced by the exact row-basis census,
-- the only possible T-junction angle multiset is shown below. The variables
-- count the four labelled angle types; q=1 means the genuine angles at a
-- straight-angle vertex sum to pi, while q=2 means an ordinary vertex.

theorem q1TType (a b c d : Nat)
    (hn : 2 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 5)
    (h : 3*a + 4*b + 9*c + 10*d = 11) :
    a = 1 ∧ b = 2 ∧ c = 0 ∧ d = 0 := by omega

theorem q1OrdinaryTypes (a b c d : Nat)
    (hn : 3 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 10)
    (h : 3*a + 4*b + 9*c + 10*d = 22) :
    (a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 0) ∨
    (a = 1 ∧ b = 0 ∧ c = 1 ∧ d = 1) ∨
    (a = 0 ∧ b = 3 ∧ c = 0 ∧ d = 1) ∨
    (a = 3 ∧ b = 1 ∧ c = 1 ∧ d = 0) ∨
    (a = 4 ∧ b = 0 ∧ c = 0 ∧ d = 1) ∨
    (a = 2 ∧ b = 4 ∧ c = 0 ∧ d = 0) ∨
    (a = 6 ∧ b = 1 ∧ c = 0 ∧ d = 0) := by omega

theorem q2TType (a b c d : Nat)
    (hn : 2 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 5)
    (h : 4*a + 5*b + 7*c + 10*d = 11) :
    a = 1 ∧ b = 0 ∧ c = 1 ∧ d = 0 := by omega

theorem q2OrdinaryTypes (a b c d : Nat)
    (hn : 3 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 10)
    (h : 4*a + 5*b + 7*c + 10*d = 22) :
    (a = 0 ∧ b = 1 ∧ c = 1 ∧ d = 1) ∨
    (a = 0 ∧ b = 3 ∧ c = 1 ∧ d = 0) ∨
    (a = 2 ∧ b = 0 ∧ c = 2 ∧ d = 0) ∨
    (a = 3 ∧ b = 0 ∧ c = 0 ∧ d = 1) ∨
    (a = 3 ∧ b = 2 ∧ c = 0 ∧ d = 0) := by omega

theorem q3TType (a b c d : Nat)
    (hn : 2 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 5)
    (h : 4*a + 6*b + 7*c + 9*d = 11) :
    a = 1 ∧ b = 0 ∧ c = 1 ∧ d = 0 := by omega

theorem q3OrdinaryTypes (a b c d : Nat)
    (hn : 3 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 10)
    (h : 4*a + 6*b + 7*c + 9*d = 22) :
    (a = 0 ∧ b = 1 ∧ c = 1 ∧ d = 1) ∨
    (a = 1 ∧ b = 0 ∧ c = 0 ∧ d = 2) ∨
    (a = 1 ∧ b = 3 ∧ c = 0 ∧ d = 0) ∨
    (a = 2 ∧ b = 0 ∧ c = 2 ∧ d = 0) ∨
    (a = 4 ∧ b = 1 ∧ c = 0 ∧ d = 0) := by omega

theorem q4TType (a b c d : Nat)
    (hn : 2 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 5)
    (h : 5*a + 6*b + 7*c + 8*d = 11) :
    a = 1 ∧ b = 1 ∧ c = 0 ∧ d = 0 := by omega

theorem q4OrdinaryTypes (a b c d : Nat)
    (hn : 3 ≤ a + b + c + d) (hn' : a + b + c + d ≤ 10)
    (h : 5*a + 6*b + 7*c + 8*d = 22) :
    (a = 0 ∧ b = 0 ∧ c = 2 ∧ d = 1) ∨
    (a = 0 ∧ b = 1 ∧ c = 0 ∧ d = 2) ∨
    (a = 2 ∧ b = 2 ∧ c = 0 ∧ d = 0) ∨
    (a = 3 ∧ b = 0 ∧ c = 1 ∧ d = 0) := by omega

-- Multiplicity equations obtained by summing the vertex types over all
-- vertices and requiring exactly 11 occurrences of each tile-angle label.
-- The first variable t is the number of T-junctions; the remaining variables
-- count the ordinary vertex types in the order used above.

theorem q1TBound (t x1 x2 x3 x4 x5 x6 x7 : Nat)
    (ha : t + x2 + 3*x4 + 4*x5 + 2*x6 + 6*x7 = 11)
    (hb : 2*t + x1 + 3*x3 + x4 + 4*x6 + x7 = 11)
    (hc : 2*x1 + x2 + x4 = 11)
    (hd : x2 + x3 + x5 = 11)
    (hq : t + 2*(x1+x2+x3+x4+x5+x6+x7) = 26) :
    t ≤ 2 := by omega

theorem q2TBound (t x1 x2 x3 x4 x5 : Nat)
    (ha : t + 2*x3 + 3*x4 + 3*x5 = 11)
    (hb : x1 + 3*x2 + 2*x5 = 11)
    (hc : t + x1 + x2 + 2*x3 = 11)
    (hd : x1 + x4 = 11)
    (hq : t + 2*(x1+x2+x3+x4+x5) = 26) :
    t ≤ 2 := by omega

theorem q3TBound (t x1 x2 x3 x4 x5 : Nat)
    (ha : t + x2 + x3 + 2*x4 + 4*x5 = 11)
    (hb : x1 + 3*x3 + x5 = 11)
    (hc : t + x1 + 2*x4 = 11)
    (hd : x1 + 2*x2 = 11)
    (hq : t + 2*(x1+x2+x3+x4+x5) = 26) :
    t ≤ 6 := by omega

theorem q4TBound (t x1 x2 x3 x4 : Nat)
    (ha : t + 2*x3 + 3*x4 = 11)
    (hb : t + x2 + 2*x3 = 11)
    (hc : 2*x1 + x4 = 11)
    (hd : x1 + 2*x2 = 11)
    (hq : t + 2*(x1+x2+x3+x4) = 26) :
    t ≤ 8 := by omega
