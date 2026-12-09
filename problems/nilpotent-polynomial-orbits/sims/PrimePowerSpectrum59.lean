import Std

namespace PrimePowerSpectrum59

def geom (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => geom a n + a^n

theorem geom_identity (a : Int) (n : Nat) : (a-1)*geom a n = a^n-1 := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    simp only [geom, Int.pow_succ]
    grind

theorem affine_square_relation (p a : Int) (q : Nat)
    (h : p ∣ geom a q + 1) : p ∣ a^q + a - 2 := by
  obtain ⟨k,hk⟩ := h
  have hi := geom_identity a q
  refine ⟨(a-1)*k,?_⟩
  grind

theorem affine_square_two (p a : Int)
    (h1 : p ∣ a*a+1) (h2 : p ∣ a+2) : p ∣ (5:Int) := by
  obtain ⟨u,hu⟩ := h1
  obtain ⟨v,hv⟩ := h2
  refine ⟨u-v*(a-2),?_⟩
  grind

theorem affine_square_three (p y : Int)
    (h1 : p ∣ y*y+y+1) (h2 : p ∣ (2-y)^3-y) : p ∣ (381:Int) := by
  obtain ⟨u,hu⟩ := h1
  obtain ⟨v,hv⟩ := h2
  have hh : 1-19*y = p*(v+(y-7)*u) := by grind
  refine ⟨361*u+(v+(y-7)*u)*(19*y+20),?_⟩
  grind

#print axioms geom_identity
#print axioms affine_square_relation
#print axioms affine_square_two
#print axioms affine_square_three

end PrimePowerSpectrum59
