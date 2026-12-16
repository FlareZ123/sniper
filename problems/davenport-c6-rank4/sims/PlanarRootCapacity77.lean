import Std

namespace PlanarRootCapacity77

-- The positive and negative nonzero partial counts have union size
-- min(2*(n-1),p-1) in F_p. That exceeds the degree n at intermediate n.
theorem root_union (p n : Nat) (hn : 3 ≤ n) (hp : n+2 ≤ p) :
    n < min (2*(n-1)) (p-1) := by omega

theorem mixed_capacity_contradiction (p a b c d : Nat) (hp : 11 ≤ p)
    (ha : a = p-1) (hs : a+b+c+d = 2*p-2)
    (hb : b ≤ 2) (hc : c ≤ 2) (hd : d ≤ 2) : False := by omega

theorem no_second_saturated (p a b c d : Nat) (hp : 7 ≤ p)
    (ha : a = p-1) (hs : a+b+c+d = 2*p-2)
    (hc : 1 ≤ c) (hd : 1 ≤ d) : b < p-1 := by omega

theorem seven_residue_capacity (b c d : Nat) (hs : b+c+d = 6)
    (hb : b ≤ 2) (hc : c ≤ 2) (hd : d ≤ 2) : b = 2 ∧ c = 2 ∧ d = 2 := by omega

-- Saturated first direction fills every first coordinate, so a partial
-- representation in the one-dimensional quotient is enough to contradict
-- either the H-only zero rule or a required singleton target.
def partialTarget (y v : Nat) : Bool :=
  (List.range 3).any fun i => (List.range 3).any fun j =>
    (List.range 3).any fun k =>
      let r := (i+y*j+v*k)%7
      decide ((i=1 ∨ j=1 ∨ k=1) ∧ (r=0 ∨ r=2 ∨ r=(2*y)%7 ∨ r=(2*v)%7))

theorem seven_quotient : ∀ y v : Fin 7, y.val ≠ 0 → v.val ≠ 0 →
    partialTarget y.val v.val = true := by decide

-- At p=5 the saturated common group leaves capacities 2,1,1,
-- after reordering the three partners.
def partialTargetFive (y v : Nat) : Bool :=
  (List.range 2).any fun j => (List.range 2).any fun k =>
    let r := (1+y*j+v*k)%5
    decide (r=0 ∨ r=2 ∨ r=y ∨ r=v)

theorem five_quotient : ∀ y v : Fin 5, y.val ≠ 0 → v.val ≠ 0 →
    partialTargetFive y.val v.val = true := by decide

#print axioms five_quotient
#print axioms root_union
#print axioms mixed_capacity_contradiction
#print axioms no_second_saturated
#print axioms seven_residue_capacity
#print axioms seven_quotient
end PlanarRootCapacity77
