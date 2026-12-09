import Std

namespace ExactPrimary78

/-- Multiplication by m on the p-primary elementary-divisor list subtracts
v_p(m) from each positive exponent and removes the zero results. -/
def scaled (a : Nat) : List Nat → List Nat
  | [] => []
  | k::ks => if a<k then (k-a)::scaled a ks else scaled a ks

/-- An exact surviving elementary divisor, not merely an exponent bound,
lifts by adding the scalar's p-adic exponent. -/
theorem scaled_mem (a b : Nat) (hb : 0<b) (ks : List Nat) :
    b ∈ scaled a ks ↔ a+b ∈ ks := by
  induction ks with
  | nil => simp [scaled]
  | cons k ks ih =>
    by_cases h : a<k
    · simp [scaled,h,ih]
      constructor
      · intro hh
        rcases hh with hh | hh
        · left; omega
        · exact Or.inr hh
      · intro hh
        rcases hh with hh | hh
        · left; omega
        · exact Or.inr hh
    · simp [scaled,h,ih]
      omega

/-- For primes already in the lower summand use the exact lifted exponent;
for the remaining primes use the separately split scalar-order summand. -/
theorem exact_primary_lift (a b : Nat) (ks : List Nat)
    (hlower : 0<b → b∈scaled a ks)
    (hscalar : 0<a → a∈ks) (hpos : 0<a+b) :
    a+b∈ks := by
  by_cases hb : 0<b
  · exact (scaled_mem a b hb ks).mp (hlower hb)
  · have hb0 : b=0 := by omega
    subst b
    simpa using hscalar (by omega)

#print axioms scaled_mem
#print axioms exact_primary_lift
end ExactPrimary78
