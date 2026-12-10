import Std

set_option warningAsError true

namespace QuadricBeam42

/-- In a k-fold commutator with a constant-coefficient second-order
    operator, each step differentiates the coefficient either once
    (and leaves one derivative on the argument) or twice. -/
inductive Pattern : Nat → Nat → Nat → Prop where
  | zero : Pattern 0 0 0
  | one {k b d : Nat} : Pattern k b d → Pattern (k+1) (b+1) (d+1)
  | two {k b d : Nat} : Pattern k b d → Pattern (k+1) (b+2) d

theorem pattern_bounds {k b d : Nat} (h : Pattern k b d) :
    k ≤ b ∧ b ≤ 2*k ∧ d ≤ k ∧ b+d = 2*k := by
  induction h with
  | zero => omega
  | one _ ih => omega
  | two _ ih => omega

/-- A nonzero derivative of a degree-2j coefficient needs b≤2j.
    If a=j+t copies of the quadratic radius are to disappear under
    harmonic projection, at least a of the 2k derivatives must hit them. -/
theorem projected_term_bounds {k b d j t c : Nat}
    (h : Pattern k b d) (hb : b ≤ 2*j) (hc : c ≤ d)
    (ha : j+t ≤ b+c) :
    k ≤ 2*(j+t) ∧ j+t ≤ 2*k ∧
      d-c ≤ k ∧ d-c ≤ 2*k-(j+t) := by
  have hp := pattern_bounds h
  omega

/-- The crucial exponent inequality: after dividing by l^(3k/2)
    and weighting the grade drop a by R^(2a), with R<=l^(-1/4),
    the resulting l-exponent is nonpositive. This is the doubled,
    subtraction-free exponent inequality. -/
theorem radius_exponent {k a u : Nat} (hu : u ≤ k) (hau : a+u ≤ 2*k) :
    a+2*u ≤ 3*k := by omega

theorem projected_radius_exponent {k b d j t c : Nat}
    (h : Pattern k b d) (hb : b ≤ 2*j) (hc : c ≤ d)
    (ha : j+t ≤ b+c) : j+t+2*(d-c) ≤ 3*k := by
  have hp := projected_term_bounds h hb hc ha
  apply radius_exponent hp.2.2.1
  omega

/-- An offset a with k≤2a supplies at least epsilon*k extra decay
    when R<=l^(-1/4-epsilon). Integer-scaled exponent accounting. -/
theorem extra_decay (e : Nat) {a k : Nat} (h : k ≤ 2*a) :
    e*k ≤ e*(2*a) := Nat.mul_le_mul_left e h

/-- In the antipodal construction, a homogeneous moment of parity
    M-1 at degree M-1-2j becomes a polynomial of degree ≤2M-2
    after multiplying by the jth power of the radius quartic. -/
theorem parity_degree {M m j : Nat} (h : m+2*j+1 = M) :
    2*m+4*j+2 = 2*M := by omega

/-- The rational residue integrand for l=M+1+2j has no 1/t term
    at infinity: denominator degree is exactly numerator degree +2. -/
theorem residue_degree (M j : Nat) :
    4*(j+1)+2*M = 2*(M+1+2*j)+2 := by omega

/-- Four k-jets are independent in binary degree 2l once 2l+1≥4k. -/
theorem jet_degree_capacity {l k : Nat} (h : 2*k ≤ l) :
    4*k ≤ 2*l+1 := by omega

end QuadricBeam42

#print axioms QuadricBeam42.pattern_bounds
#print axioms QuadricBeam42.projected_term_bounds
#print axioms QuadricBeam42.radius_exponent
#print axioms QuadricBeam42.projected_radius_exponent
#print axioms QuadricBeam42.extra_decay
#print axioms QuadricBeam42.parity_degree
#print axioms QuadricBeam42.residue_degree
#print axioms QuadricBeam42.jet_degree_capacity
