import Std

namespace DesaiFiniteRigidity12

/-- The factorisation of z(s)-z(t), after clearing denominators. -/
theorem z_difference (s t : Int) :
    s*(1+t)*(1+t)-t*(1+s)*(1+s) = (s-t)*(1-s*t) := by
  grind

/-- A nonnegative divided difference has the exact elementary factorisation. -/
def geom (s t : Int) : Nat → Int
  | 0 => 0
  | n+1 => s^n + t*geom s t n

theorem geom_factor (s t : Int) (n : Nat) :
    (s-t)*geom s t n = s^n-t^n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    simp only [geom, Int.pow_succ]
    calc
      (s-t)*(s^n+t*geom s t n) = (s-t)*s^n+t*((s-t)*geom s t n) := by grind
      _ = (s-t)*s^n+t*(s^n-t^n) := by rw [ih]
      _ = s^n*s-t^n*t := by grind

/-- Exact normalised determinant ratio at h=L+d, d>=2, with no division. -/
theorem divided_difference (s t : Int) (L p : Nat) :
    (s^(L+p+1)*t^(L+1)-s^(L+1)*t^(L+p+1)) =
      (s^L*t^L*(s-t))*(s*t*geom s t p) := by
  rw [show L+p+1 = (L+1)+p by omega]
  simp only [Int.pow_add, Int.pow_one]
  have h := geom_factor s t p
  grind

/-- Vandermonde moment expression: a sum of squares plus first differences. -/
theorem beta_variance_numerator (r a b c : Int) :
    a*b-2*a*r+r*c = (a-r)^2+a*(b-a)+r*(c-r) := by grind

/-- The exceptional 3+3 offset case cannot have both A offsets even and
    all three B offsets odd if the sums coincide. -/
theorem triple_parity (a b c d e : Nat) (ha : a%2=0) (hb : b%2=0)
    (hc : c%2=1) (hd : d%2=1) (he : e%2=1) : a+b ≠ c+d+e := by omega

/-- If the four maximal positive divided differences occur, the fifth
    offset is necessarily seven (and has the opposite sign). -/
theorem exceptional_offset (a : Nat) (h : 2+a = 3+3+3) : a=7 := by omega

theorem other_exception_impossible (b : Nat) : 2+2 ≠ 3+3+b := by omega

#print axioms z_difference
#print axioms geom_factor
#print axioms divided_difference
#print axioms beta_variance_numerator
#print axioms triple_parity
#print axioms exceptional_offset
#print axioms other_exception_impossible
end DesaiFiniteRigidity12
