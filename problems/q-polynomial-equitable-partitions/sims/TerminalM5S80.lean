import Std.Tactic

namespace Agent80S

-- Unordered pairs are compared with multiplicity.
def pairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem adjacent (a b c : Nat) (h : pairEq a b b c) : a = c := by
  unfold pairEq at h
  rcases h with h | h <;> omega

theorem pairEq_trans (a b c d e f : Nat)
    (h : pairEq a b c d) (k : pairEq c d e f) : pairEq a b e f := by
  unfold pairEq at *
  rcases h with h | h <;> rcases k with k | k <;> omega

-- The arbitrary gap-one/gap-two early pairs cannot coexist with a collapsed
-- (4,5,6) residue tail unless every label collapses.
theorem tail_noncollapse (f1 f2 f3 f4 f5 f6 : Nat)
    (h45 : pairEq f4 f5 f5 f6)
    (h3 : pairEq f3 f4 f5 f6 ∨ pairEq f3 f5 f5 f6)
    (h2 : pairEq f2 f3 f4 f5 ∨ pairEq f2 f4 f4 f5)
    (h1 : pairEq f1 f2 f3 f4 ∨ pairEq f1 f3 f3 f4)
    (nonconstant : ¬(f1=f2 ∧ f2=f3 ∧ f3=f4 ∧ f4=f5 ∧ f5=f6)) :
    f4 ≠ f5 := by
  intro h
  have h46 := adjacent f4 f5 f6 h45
  unfold pairEq at h3 h2 h1
  rcases h3 with h3 | h3 <;> rcases h2 with h2 | h2 <;> rcases h1 with h1 | h1 <;> omega

-- Once every selected factor upgrades, the step-two insertions and one
-- adjacent insertion determine the complete parity residue partition.
theorem parity_transport (f1 f2 f3 f4 f5 f6 : Nat)
    (h13 : pairEq f1 f2 f3 f4)
    (h24 : pairEq f2 f3 f4 f5)
    (h35 : pairEq f3 f4 f5 f6)
    (h45 : pairEq f4 f5 f5 f6)
    (hne : f4 ≠ f5) :
    f1=f3 ∧ f3=f5 ∧ f2=f4 ∧ f4=f6 ∧ f1≠f2 := by
  have h46 := adjacent f4 f5 f6 h45
  have h34 : pairEq f3 f4 f4 f5 := pairEq_trans _ _ _ _ _ _ h35 (by
    unfold pairEq at h45 ⊢
    rcases h45 with h | h <;> omega)
  have h35' := adjacent f3 f4 f5 h34
  unfold pairEq at h24 h13
  omega

-- Two high-coordinate missing exact witnesses exceed projection budget five.
theorem high_cost (a b c d : Nat) (ha : a=2) (hb : b>=1) (hc : c>=1)
    (hd : d>=1) (budget : a+b+c+d<=5) : b=1 ∧ c=1 ∧ d=1 := by omega

-- Two non-good singleton indices would each be the unique larger cross-rank
-- contributor at their common omitted coordinate.
theorem unique_cross (x y z : Nat) (hx : x > max y z) (hy : y > max x z) : False := by omega

-- At a good prime the first residue is forced into one of two nonidentical
-- classes. This gives exactly odd/even or 1246/35.
theorem two_types (f1 f2 f3 f4 f5 f6 : Nat)
    (h24 : f2=f4) (h46 : f4=f6) (h35 : f3=f5)
    (h1 : f1=f2 ∨ f1=f3)
    (nonconstant : ¬(f1=f2 ∧ f2=f3 ∧ f3=f4 ∧ f4=f5 ∧ f5=f6)) :
    f2≠f3 ∧ ((f1=f3) ∨ (f1=f2)) := by omega

-- With a fixed odd/even prime and at least two good primes of these two
-- types, some distinct pair shares a type.
theorem repeated_type (a b : Bool) : a = false ∨ b = false ∨ a = b := by decide +revert

#print axioms adjacent
#print axioms pairEq_trans
#print axioms tail_noncollapse
#print axioms parity_transport
#print axioms high_cost
#print axioms unique_cross
#print axioms two_types
#print axioms repeated_type
end Agent80S
