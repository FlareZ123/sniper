import Lean

-- Newton identities underlying the additive exterior-cube certificate.
theorem tripleNewton2 (a b c : Int) :
    2 * (a*b+a*c+b*c) = (a+b+c)^2 - (a^2+b^2+c^2) := by
  grind

theorem tripleNewton3 (a b c : Int) :
    6 * (a*b*c) = (a+b+c)^3 - 3*(a+b+c)*(a^2+b^2+c^2) + 2*(a^3+b^3+c^3) := by
  grind

-- The rank-one Hessian at a square factor: diagonal vanishing forces mixed vanishing.
theorem rankOneZeroDiag (r a b : Int) (h : 2*r*a*a=0) : 2*r*a*b=0 := by
  have h1 : 2*r*a = 0 ∨ a=0 := Int.mul_eq_zero.mp h
  cases h1 with
  | inl h => rw [h, Int.zero_mul]
  | inr h => simp [h]

-- Local product rule obstruction for two factors specializing to a common zero.
theorem commonZeroJet (f g df dg : Int) (hf : f=0) (hg : g=0) : df*g+f*dg=0 := by
  simp [hf,hg]

#print axioms tripleNewton2
#print axioms tripleNewton3
#print axioms rankOneZeroDiag
#print axioms commonZeroJet
