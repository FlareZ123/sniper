import Lean

namespace EulerWeylCritic

local instance : Std.Associative (fun a b : Rat => a * b) := ⟨Rat.mul_assoc⟩
local instance : Std.Commutative (fun a b : Rat => a * b) := ⟨Rat.mul_comm⟩

-- If A,B are the affine left/right multiplier factors of an order-one
-- word, A*B=x forces these coefficient identities. A*B' is the zeroth
-- order coefficient. No assumption of positivity is needed.
theorem affine_word_constant (a0 a1 b0 b1 c : Rat)
    (h0 : a0*b0 = 0) (h2 : a1*b1 = 0)
    (h1 : a0*b1 + a1*b0 = 1) (hc : c = a0*b1) :
    c = 0 ∨ c = 1 := by
  have hz : (a0*b1)*(a1*b0) = 0 := by
    calc
      _ = (a0*b0)*(a1*b1) := by ac_rfl
      _ = 0 := by simp [h0, h2]
  rcases Rat.mul_eq_zero.mp hz with h | h
  · exact Or.inl (hc.trans h)
  · exact Or.inr (hc.trans (by simpa [h, Rat.add_zero] using h1))

-- Thus the fixed universal witness E+2 cannot be such a word.
theorem euler_two_no_affine_word (a0 a1 b0 b1 : Rat)
    (h0 : a0*b0 = 0) (h2 : a1*b1 = 0)
    (h1 : a0*b1 + a1*b0 = 1) : a0*b1 ≠ 2 := by
  intro h
  have hbad := affine_word_constant a0 a1 b0 b1 2 h0 h2 h1 h.symm
  rcases hbad with hbad | hbad <;> contradiction

-- Algebraic derivative/division bridge on every monomial degree:
-- D[x^2 f]/x = x f' + 2 f. The coefficient on x^n is (n+2)a.
theorem quotient_coefficient (n a : Rat) :
    (n+2)*a = n*a + 2*a := Rat.add_mul _ _ _

-- E+c on an affine input f=x-r, evaluated at a candidate root x.
def affineEuler (c r x : Rat) : Rat := (c+1)*x-c*r

theorem affine_root (c r x : Rat) (h : c+1 ≠ 0) :
    affineEuler c r x = 0 ↔ x = (c*r)/(c+1) := by
  unfold affineEuler
  constructor
  · intro hz
    have he : (c+1)*x = c*r := by
      have hh := congrArg (fun z : Rat => z + c*r) hz
      simpa [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.neg_add_cancel, Rat.add_zero, Rat.zero_add] using hh
    calc
      x = ((c+1)*x)/(c+1) := by rw [Rat.mul_comm (c+1) x, Rat.mul_div_cancel h]
      _ = (c*r)/(c+1) := by rw [he]
  · intro hx
    rw [hx, Rat.mul_comm (c+1) _, Rat.div_mul_cancel h]
    exact Rat.sub_self

-- The c=-1 affine degree collapse does not rescue universal preservation:
-- applying E-1 to (x-r)^2 gives x^2-r^2, so x=-r is a root.
theorem exceptional_minus_one (r x : Rat) :
    x*(2*(x-r)) - (x-r)*(x-r) = (x-r)*(x+r) := by
  grind

#print axioms affine_word_constant
#print axioms euler_two_no_affine_word
#print axioms quotient_coefficient
#print axioms affine_root
#print axioms exceptional_minus_one

end EulerWeylCritic
