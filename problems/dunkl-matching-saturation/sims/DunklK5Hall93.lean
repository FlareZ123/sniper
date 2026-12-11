import Lean

/- The four-set Hall taxonomy in the compatible degree-five lift.
   Each field counts the corresponding nonempty Venn atom. The arithmetic
   is universal in the counts; the graph and Hall bridges are analytic. -/
set_option autoImplicit false
structure Venn4 where
  a : Nat
  b : Nat
  ab : Nat
  c : Nat
  ac : Nat
  bc : Nat
  abc : Nat
  d : Nat
  ad : Nat
  bd : Nat
  abd : Nat
  cd : Nat
  acd : Nat
  bcd : Nat
  abcd : Nat

def Venn4.u (v : Venn4) (m : Nat) : Nat :=
  (if m &&& 1 != 0 then v.a else 0) +
  (if m &&& 2 != 0 then v.b else 0) +
  (if m &&& 3 != 0 then v.ab else 0) +
  (if m &&& 4 != 0 then v.c else 0) +
  (if m &&& 5 != 0 then v.ac else 0) +
  (if m &&& 6 != 0 then v.bc else 0) +
  (if m &&& 7 != 0 then v.abc else 0) +
  (if m &&& 8 != 0 then v.d else 0) +
  (if m &&& 9 != 0 then v.ad else 0) +
  (if m &&& 10 != 0 then v.bd else 0) +
  (if m &&& 11 != 0 then v.abd else 0) +
  (if m &&& 12 != 0 then v.cd else 0) +
  (if m &&& 13 != 0 then v.acd else 0) +
  (if m &&& 14 != 0 then v.bcd else 0) +
  (if m &&& 15 != 0 then v.abcd else 0)

-- A,C and A,D cannot both be identical triples if C union D has >=4.
theorem no_overlapping_equal_triples (v : Venn4)
    (ha : 3 <= v.u 1) (hac : v.u 5 = 3) (had : v.u 9 = 3)
    (hcd : 4 <= v.u 12) : False := by
  simp [Venn4.u] at *
  omega

-- Two disjoint pairs of equal triples have disjoint support if the total
-- union has size at least 6. Every triple union then has size 6.
theorem two_equal_pairs (v : Venn4)
    (ha : 3 <= v.u 1) (hb : 3 <= v.u 2)
    (hc : 3 <= v.u 4) (hd : 3 <= v.u 8)
    (hac : v.u 5 = 3) (hbd : v.u 10 = 3)
    (ht : 6 <= v.u 15) :
    v.u 15 = 6 ∧ v.u 7 = 6 ∧ v.u 11 = 6 ∧
      v.u 13 = 6 ∧ v.u 14 = 6 := by
  simp [Venn4.u] at *
  omega

-- Two four-element triple unions containing the same equal pair
-- would put the total union inside 5 vertices.
theorem equal_pair_two_small_triples (v : Venn4)
    (hac : v.u 5 = 3) (habc : v.u 7 = 4) (hacd : v.u 13 = 4)
    (ht : 6 <= v.u 15) : False := by
  simp [Venn4.u] at *
  omega

-- A triple omitting one member of an equal pair still contains the
-- total union, because the two members are the same three vertices.
theorem equal_pair_other_triple (v : Venn4)
    (ha : 3 <= v.u 1) (hc : 3 <= v.u 4) (hac : v.u 5 = 3) :
    v.u 11 = v.u 15 ∧ v.u 14 = v.u 15 := by
  simp [Venn4.u] at *
  omega

-- Two small triple unions sharing a pair of size at least 4 are
-- impossible when the full union has size >=6.
theorem no_two_small_triples (v : Venn4)
    (hab : 4 <= v.u 3) (habc : v.u 7 = 4) (habd : v.u 11 = 4)
    (ht : 6 <= v.u 15) : False := by
  simp [Venn4.u] at *
  omega

-- Excluding a two-endpoint edge preserves Hall for a subfamily
-- with at least two units of initial union surplus.
theorem hall_two_deleted (u r t : Nat)
    (hu : r + 2 <= u) (ht : u <= t + 2) : r <= t := by omega

theorem hall_one_deleted (u r t : Nat)
    (hu : r + 1 <= u) (ht : u <= t + 1) : r <= t := by omega

-- On the two-disjoint-triple branch, a component with outside vertices
-- must consume >=5 of the six centers. Any other such component is
-- impossible, and a remaining singleton center can have only 2 neighbors.
theorem six_centers_remaining (a b : Nat)
    (ha : 5 <= a) (hab : a + b <= 6) : b <= 1 := by omega

-- If a single forbidden 4-set separates a 3-connected graph, a component
-- containing outside vertices uses >=3 of its vertices. Only one remains.
theorem four_centers_remaining (a b : Nat)
    (ha : 3 <= a) (hab : a + b <= 4) (hb : 1 <= b) : a = 3 ∧ b = 1 := by omega

#print axioms no_overlapping_equal_triples
#print axioms two_equal_pairs
#print axioms equal_pair_two_small_triples
#print axioms equal_pair_other_triple
#print axioms no_two_small_triples
#print axioms hall_two_deleted
#print axioms hall_one_deleted
#print axioms six_centers_remaining
#print axioms four_centers_remaining
