import Std

/-! Exact rational algebra for the centered Jacobi degree-four collision.
The ODE and polynomial coefficient interpretation are proved in the manuscript. -/
namespace JacobiCollision36

-- At the zero r of the linear seed, write q(r+y) = sum c_i y^i.
-- Three coefficient equations of the Jacobi ODE for the quartic seed.
def odeCoeffs (s r c0 c2 c3 c4 : Rat) : Prop :=
  2 * (1-r*r) * c2 + 4*(s+3)*c0 = 0 ∧
  12*(1-r*r)*c4 - 12*r*c3 + 2*(s+5)*c2 = 0 ∧
  (s+6)*c3 - 24*r*c4 = 0

theorem collision_necessity (s r c0 c2 c3 c4 : Rat)
    (hr : 1-r*r ≠ 0) (h4 : c4 ≠ 0)
    (h : odeCoeffs s r c0 c2 c3 c4) (h0 : c0 = 0) :
    (s+30)*r*r = s+6 := by
  obtain ⟨h0e,h2e,h3e⟩ := h
  have hz : c2 = 0 := by grind
  have h1 : (1-r*r)*c4 = r*c3 := by grind
  have h2 : ((s+6)*(1-r*r)-24*r*r)*c4 = 0 := by grind
  have h3 : (s+6)*(1-r*r)-24*r*r = 0 := by grind
  grind

theorem collision_sufficiency (s r c0 c2 c3 c4 : Rat)
    (hs3 : s+3 ≠ 0) (hs5 : s+5 ≠ 0) (hs6 : s+6 ≠ 0)
    (h : odeCoeffs s r c0 c2 c3 c4)
    (hc : (s+30)*r*r = s+6) : c0 = 0 ∧ c2 = 0 := by
  obtain ⟨h0e,h2e,h3e⟩ := h
  have hf : (s+6)*(1-r*r) = 24*r*r := by grind
  have he : (s+6)*((1-r*r)*c4-r*c3) = 0 := by grind
  have h1 : (1-r*r)*c4-r*c3 = 0 := by grind
  have h2 : c2 = 0 := by grind
  grind

theorem centered_cubic_factor (r c3 c4 y : Rat)
    (h : (1-r*r)*c4 = r*c3) :
    r*(-2*c3*y*y*y - 3*c4*y*y*y*y) =
      -c4*y*y*y*(3*r*y+2*(1-r*r)) := by grind

-- Locus implies s is strictly below -30 when r lies outside [-1,1].
theorem locus_negative (s r : Rat) (hr : 1 < r*r)
    (h : (s+30)*r*r = s+6) : s < -30 := by
  have h1 : (s+30)*(r*r-1) = -24 := by grind
  by_cases hn : s < -30
  · exact hn
  · have hs : 0 ≤ s+30 := by grind
    have hp := Rat.mul_nonneg hs (Rat.le_of_lt (show 0 < r*r-1 by grind))
    grind

-- Reflection of the prior mixed type-I/type-II example and canonical shift.
theorem reflected_shift : (12 - 2 : Int) = 10 ∧ (65 + 2 : Int) = 67 ∧
    (12 - 65 + 2 : Int) < -2 ∧ (-12 + 65 + 1 : Int) > 0 := by decide

-- HST 2013, section 5.2, discriminant factor, transported to the
-- reflected and canonically shifted Bonneux coordinates s,d.
def hstDiscriminant (g h : Rat) : Rat :=
  4*g*g*h-4*g*h*h-30*g*g-56*g*h-26*h*h+69*g+43*h-12

theorem prior_curve_identity (s d g h : Rat)
    (hg : 2*g = -s-d-1) (hh : 2*h = s-d+3) :
    hstDiscriminant g h = s*s*s+6*s*s-(s+30)*d*d := by
  unfold hstDiscriminant
  grind

theorem prior_curve_at_linear_root (s d r g h : Rat)
    (hs : s ≠ 0) (hd : d = s*r)
    (hg : 2*g = -s-d-1) (hh : 2*h = s-d+3) :
    hstDiscriminant g h = 0 ↔ (s+30)*r*r = s+6 := by
  have he := prior_curve_identity s d g h hg hh
  have hfact : hstDiscriminant g h = s*s*(s+6-(s+30)*r*r) := by grind
  constructor <;> intro hc <;> grind

#print axioms prior_curve_identity
#print axioms prior_curve_at_linear_root
#print axioms collision_necessity
#print axioms collision_sufficiency
#print axioms centered_cubic_factor
#print axioms locus_negative
#print axioms reflected_shift
end JacobiCollision36
