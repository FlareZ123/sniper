import Std

namespace PrefixGrid92

/-- The two endpoint errors are interpolated, not added. The recurrence
    e = (1-y)*d0+y*d1+p*previous therefore has a depth-independent 2*s bound. -/
theorem prefixStep (s y p d0 d1 prev : Rat)
    (hs : 0 ≤ s) (hy0 : 0 ≤ y) (hy1 : y ≤ 1)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1/2)
    (h0 : -s ≤ d0 ∧ d0 ≤ s) (h1 : -s ≤ d1 ∧ d1 ≤ s)
    (he : -(2*s) ≤ prev ∧ prev ≤ 2*s) :
    -(2*s) ≤ (1-y)*d0+y*d1+p*prev ∧
      (1-y)*d0+y*d1+p*prev ≤ 2*s := by
  have hy : 0 ≤ 1-y := by grind
  have h00 := Rat.mul_le_mul_of_nonneg_left h0.1 hy
  have h01 := Rat.mul_le_mul_of_nonneg_left h0.2 hy
  have h10 := Rat.mul_le_mul_of_nonneg_left h1.1 hy0
  have h11 := Rat.mul_le_mul_of_nonneg_left h1.2 hy0
  have he0 := Rat.mul_le_mul_of_nonneg_left he.1 hp0
  have he1 := Rat.mul_le_mul_of_nonneg_left he.2 hp0
  have hs2 : 0 ≤ 2*s := by grind
  have hpn := Rat.mul_le_mul_of_nonneg_right hp1 hs2
  grind

/-- A coarse-cell prefix or suffix has absolute normalized error at most 2*s;
    at most two such errors occur. The exact length t is at least one. -/
theorem twoErrors (s t u v : Rat)
    (hu : -(2*s) ≤ u ∧ u ≤ 2*s) (hv : -(2*s) ≤ v ∧ v ≤ 2*s) :
    t-4*s ≤ t+u+v ∧ t+u+v ≤ t+4*s := by grind

/-- Arithmetic bound used to compare the block masses. No logarithms or
    floating point are needed. -/
theorem coefficientBound (s eta : Rat)
    (hs : 0 ≤ s) (he : 0 < eta) (he1 : eta ≤ 1)
    (hb : 64*s ≤ 3*eta) :
    (1+s)^3*(1+4*s) < (1+eta)*(1-4*s) := by
  have hs1 : s ≤ 1/16 := by grind
  have hs2 : 0 ≤ s*s := Rat.mul_nonneg hs hs
  have hsq := Rat.mul_le_mul_of_nonneg_left hs1 hs
  have hcub := Rat.mul_le_mul_of_nonneg_left hs1 hs2
  have hs3 : 0 ≤ s*s*s := Rat.mul_nonneg hs2 hs
  have hfour := Rat.mul_le_mul_of_nonneg_left hs1 hs3
  have hmix := Rat.mul_le_mul_of_nonneg_left he1 hs
  grind

/-- Exact choice of the largest complete prefix on a radix grid. -/
theorem gridPrefix (n L m : Nat) (hL : 0 < L) (hn : L ≤ n)
    (hmax : n < m*L) :
    1 ≤ n/L ∧ n/L < m ∧ n/L*L ≤ n ∧ n < 2*(n/L*L) := by
  have ht := Nat.div_pos hn hL
  have hr := Nat.mod_lt n hL
  have hsum := Nat.div_add_mod n L
  rw [Nat.mul_comm L (n/L)] at hsum
  have hmul := Nat.mul_le_mul_right L (show 1 ≤ n/L by omega)
  rw [Nat.one_mul] at hmul
  have htm : n/L < m := (Nat.div_lt_iff_lt_mul hL).2 hmax
  omega

/-- Algebra behind the lower-bound Hellinger chord, stated for positive square
    roots represented by rationals. For a ≤ x ≤ b, the chord numerator is
    x^2+a*b ≤ (a+b)*x. This is equivalent to (x-a)*(b-x)≥0. -/
theorem chord (a b x : Rat) (h1 : a ≤ x) (h2 : x ≤ b) :
    x*x+a*b ≤ (a+b)*x := by
  have h3 : 0 ≤ x-a := by grind
  have h4 : 0 ≤ b-x := by grind
  have h := Rat.mul_nonneg h3 h4
  grind

#print axioms prefixStep
#print axioms twoErrors
#print axioms coefficientBound
#print axioms gridPrefix
#print axioms chord
end PrefixGrid92
