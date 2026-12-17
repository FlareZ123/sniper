import Lean

namespace DirectionalResultant140

theorem correction_identity (r ell e s Q a F : Int)
    (hF : F = r*r-ell*Q) (ha : a = F-s*(r-ell)) :
    8*(F-e*s)-s*(8*r-ell-2*s) = 2*s*s-8*e*s+8*a-7*s*ell := by
  grind

theorem square_identity (r ell e s : Int) :
    (ell+2*s)^2-64*e*s = 64*(r*r-e*s)-(8*r-ell-2*s)*(8*r+ell+2*s) := by
  grind

theorem resultant_identity (ell e s a T : Int)
    (hT : T = 2*s*s-8*e*s+8*a) :
    64*((s*(2*s-e)+a)^2-49*e*s^3) =
       (7*s)^2*((ell+2*s)^2-64*e*s)+(T-7*s*ell)*(T+7*s*ell+28*s*s) := by
  grind

theorem raw_resultant (q ell e s a T : Int)
    (hT : T = 2*s*s-8*e*s+8*a)
    (h₁ : q ∣ (ell+2*s)^2-64*e*s)
    (h₂ : q ∣ T-7*s*ell) :
    q ∣ 64*((s*(2*s-e)+a)^2-49*e*s^3) := by
  obtain ⟨u, hu⟩ := h₁
  obtain ⟨v, hv⟩ := h₂
  refine ⟨(7*s)^2*u+v*(T+7*s*ell+28*s*s), ?_⟩
  have hh := resultant_identity ell e s a T hT
  rw [hu, hv] at hh
  grind

theorem zero_resultant_linear (ell e s a m : Int)
    (h : s*(2*s-e)+a = 7*s*e*m) :
    7*s*(ell+2*s-8*e*m) = -(2*s*s-8*e*s+8*a-7*s*ell) := by
  grind

#print axioms correction_identity
#print axioms square_identity
#print axioms resultant_identity
#print axioms raw_resultant
#print axioms zero_resultant_linear

end DirectionalResultant140
