import Std

namespace RandomDirectedMPFOrbit20

def affinePair (d₁ d₂ c : Bool) : Bool × Bool :=
  (xor c d₁, xor c d₂)

def validPair (d₁ d₂ : Bool) (p : Bool × Bool) : Prop :=
  ∃ c : Bool, p = affinePair d₁ d₂ c

theorem nonexceptional_orbit_has_at_most_two
    (d₁ d₂ : Bool) :
    (Finset.univ.filter (validPair d₁ d₂)).card ≤ 2 := by decide

theorem shared_variable_relation
    (d₁ d₂ c x y : Bool)
    (hx : x = xor c d₁) (hy : y = xor c d₂) :
    xor x d₁ = xor y d₂ := by
  cases c <;> cases d₁ <;> cases d₂ <;> simp_all [Bool.xor]

theorem pair_range_square (w : Fin 3) :
    w.val * w.val ≤ 2 * w.val := by omega

theorem one_free_bit_on_fixed_orbit (d : Bool) :
    (Finset.univ.filter (fun x : Bool => x = d)).card ≤ 1 := by decide

#print axioms nonexceptional_orbit_has_at_most_two
#print axioms shared_variable_relation
#print axioms pair_range_square
#print axioms one_free_bit_on_fixed_orbit

end RandomDirectedMPFOrbit20
