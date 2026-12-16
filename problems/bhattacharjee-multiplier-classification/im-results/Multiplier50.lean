import Std
set_option warningAsError true
namespace Multiplier50
open Lean.Grind
variable {R : Type} [CommRing R]

-- Polynomial identity, valid in every commutative ring.
-- In Z[X], norm of u+vX in Z[X]/(X^2+bX+c) is u^2-buv+cv^2.
theorem quadratic_conjugate (x b c u v : R) :
    (u+v*x)*(u-b*v-v*x) =
      (u^2-b*u*v+c*v^2)-v^2*(x^2+b*x+c) := by
  grind

-- C = Phi*q + U, V = conjugate(U), and U has norm one.
-- The inverse of Phi modulo C is the explicit D = v^2 - V*q.
theorem inverse_bezout (x b c u v q : R)
    (hn : u^2-b*u*v+c*v^2=1) :
    (x^2+b*x+c)*(v^2-(u-b*v-v*x)*q) +
      (u-b*v-v*x)*((x^2+b*x+c)*q+u+v*x) = 1 := by
  grind

-- Abstract Bezout identity lifts to every power with an actual multiple witness.
theorem inverse_pow (phi D C V : R) (h : phi*D+V*C=1) (m : Nat) :
    ∃ w : R, phi^m*D^m+C*w=1 := by
  induction m with
  | zero =>
    refine ⟨0, ?_⟩
    simp [Semiring.pow_zero, Semiring.one_mul, Semiring.mul_zero, Semiring.add_zero]
  | succ m ih =>
    obtain ⟨w, hw⟩ := ih
    refine ⟨w*phi*D+V, ?_⟩
    rw [Semiring.pow_succ, Semiring.pow_succ]
    calc
      _ = (phi^m*D^m+C*w)*(phi*D)+C*V := by grind
      _ = 1 := by rw [hw]; grind

-- The exact equivalence behind the classification, not just one direction.
-- Here D^m = r + C*s is monic remainder division in Z[X].
theorem multiplier_equiv (phi D C V A P r s : R) (m : Nat)
    (h : phi*D+V*C=1) (hr : D^m=r+C*s) :
    (∃ hq : R, A*phi^m+P=C*hq) ↔
    (∃ q : R, A=C*q-P*r) := by
  obtain ⟨w, hw⟩ := inverse_pow phi D C V h m
  constructor
  · rintro ⟨hq, hhq⟩
    refine ⟨hq*D^m+A*w-P*s, ?_⟩
    calc
      A = A*(phi^m*D^m+C*w) := by rw [hw]; grind
      _ = (A*phi^m+P)*D^m+A*C*w-P*(r+C*s) := by rw [← hr]; grind
      _ = C*(hq*D^m+A*w-P*s)-P*r := by rw [hhq]; grind
  · rintro ⟨q,hq⟩
    refine ⟨q*phi^m+P*(s*phi^m+w), ?_⟩
    calc
      A*phi^m+P = (C*q-P*r)*phi^m+P := by rw [hq]
      _ = (C*q-P*r)*phi^m+P*(phi^m*D^m+C*w) := by rw [hw]; grind
      _ = C*(q*phi^m+P*(s*phi^m+w)) := by rw [hr]; grind

-- Exact companion-column recurrences (multiply by X and remove leading term).
def eval3 (x : R) (a : R × R × R) : R := a.1 + a.2.1*x + a.2.2*x^2

def shift3 (c : R × R × R) (a : R × R × R) : R × R × R :=
  (-c.1*a.2.2, a.1-c.2.1*a.2.2, a.2.1-c.2.2*a.2.2)

theorem shift3_correct (x : R) (c a : R × R × R) :
    eval3 x (shift3 c a) = x*eval3 x a-a.2.2*(x^3+eval3 x c) := by
  simp [eval3, shift3]
  grind

def eval4 (x : R) (a : R × R × R × R) : R :=
  a.1+a.2.1*x+a.2.2.1*x^2+a.2.2.2*x^3

def shift4 (c : R × R × R × R) (a : R × R × R × R) : R × R × R × R :=
  (-c.1*a.2.2.2,a.1-c.2.1*a.2.2.2,a.2.1-c.2.2.1*a.2.2.2,a.2.2.1-c.2.2.2*a.2.2.2)

theorem shift4_correct (x : R) (c a : R × R × R × R) :
    eval4 x (shift4 c a) = x*eval4 x a-a.2.2.2*(x^4+eval4 x c) := by
  simp [eval4,shift4]
  grind

-- Gaussian cubic and quartic inverse coefficients, with no division.
theorem gaussian_cubic_inverse (x a u v : R) :
    v^2-(u-v*x)*(x+a) = (v^2-u*a)+(v*a-u)*x+v*x^2 := by grind

theorem gaussian_quartic_inverse (x a b u v : R) :
    v^2-(u-v*x)*(x^2+a*x+b) =
      (v^2-u*b)+(v*b-u*a)*x+(v*a-u)*x^2+v*x^3 := by grind

-- Norm-one unit enumeration reduces to a nonnegative sum of squares in Z.
theorem discriminant_unit_identity (b c u v : Int) :
    4*(u^2-b*u*v+c*v^2) = (2*u-b*v)^2+(4*c-b^2)*v^2 := by grind

theorem unit_large_discriminant (b c u v : Int)
    (hn : u^2-b*u*v+c*v^2=1) (hd : 4*c-b^2>4) :
    v=0 ∧ (u=1 ∨ u = -1) := by
  have hi := discriminant_unit_identity b c u v
  have hs := Int.sq_nonneg (2*u-b*v)
  by_cases hv : v=0
  · subst v
    simp at hn
    have hmul : (u-1)*(u+1)=0 := by grind
    rcases Int.mul_eq_zero.mp hmul with h | h <;> omega
  · have hnn := Int.sq_nonneg v
    have hne : v^2 ≠ 0 := by
      intro hz
      have hm : v*v=0 := by simpa [Int.pow_succ] using hz
      exact hv ((Int.mul_eq_zero.mp hm).elim id id)
    have hv' : 1 ≤ v^2 := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hv' (show 0 ≤ 4*c-b^2 by omega)
    rw [Int.mul_one] at hp
    omega

-- Companion recurrences in the quotient C(X)=0, at an arbitrary X in a ring.
def add3 (a b : R × R × R) : R × R × R := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def smul3 (k : R) (a : R × R × R) : R × R × R := (k*a.1,k*a.2.1,k*a.2.2)
def mul3 (c d a : R × R × R) : R × R × R :=
  add3 (add3 (smul3 d.1 a) (smul3 d.2.1 (shift3 c a))) (smul3 d.2.2 (shift3 c (shift3 c a)))

theorem eval3_add (x : R) (a b : R × R × R) : eval3 x (add3 a b) = eval3 x a + eval3 x b := by
  simp [eval3, add3]; grind

theorem eval3_smul (x k : R) (a : R × R × R) : eval3 x (smul3 k a) = k*eval3 x a := by
  simp [eval3, smul3]; grind

theorem mul3_correct (x : R) (c d a : R × R × R) (h : x^3+eval3 x c=0) :
    eval3 x (mul3 c d a) = eval3 x d * eval3 x a := by
  simp only [mul3, eval3_add, eval3_smul, shift3_correct, h, Semiring.mul_zero]
  simp [eval3]; grind

def pow3 (c d : R × R × R) : Nat → R × R × R
  | 0 => (1,0,0)
  | n+1 => mul3 c d (pow3 c d n)

theorem pow3_correct (x : R) (c d : R × R × R) (h : x^3+eval3 x c=0) (m : Nat) :
    eval3 x (pow3 c d m) = (eval3 x d)^m := by
  induction m with
  | zero => simp [pow3, eval3, Semiring.pow_zero, Semiring.zero_mul, Semiring.add_zero]
  | succ m ih => rw [pow3, mul3_correct x c d _ h, ih, Semiring.pow_succ]; grind

def add4 (a b : R × R × R × R) : R × R × R × R :=
  (a.1+b.1,a.2.1+b.2.1,a.2.2.1+b.2.2.1,a.2.2.2+b.2.2.2)
def smul4 (k : R) (a : R × R × R × R) : R × R × R × R :=
  (k*a.1,k*a.2.1,k*a.2.2.1,k*a.2.2.2)
def mul4 (c d a : R × R × R × R) : R × R × R × R :=
  add4 (add4 (add4 (smul4 d.1 a) (smul4 d.2.1 (shift4 c a)))
    (smul4 d.2.2.1 (shift4 c (shift4 c a)))) (smul4 d.2.2.2 (shift4 c (shift4 c (shift4 c a))))

theorem eval4_add (x : R) (a b : R × R × R × R) : eval4 x (add4 a b) = eval4 x a + eval4 x b := by
  simp [eval4, add4]; grind

theorem eval4_smul (x k : R) (a : R × R × R × R) : eval4 x (smul4 k a) = k*eval4 x a := by
  simp [eval4, smul4]; grind

theorem mul4_correct (x : R) (c d a : R × R × R × R) (h : x^4+eval4 x c=0) :
    eval4 x (mul4 c d a) = eval4 x d * eval4 x a := by
  simp only [mul4, eval4_add, eval4_smul, shift4_correct, h, Semiring.mul_zero]
  simp [eval4]; grind

def pow4 (c d : R × R × R × R) : Nat → R × R × R × R
  | 0 => (1,0,0,0)
  | n+1 => mul4 c d (pow4 c d n)

theorem pow4_correct (x : R) (c d : R × R × R × R) (h : x^4+eval4 x c=0) (m : Nat) :
    eval4 x (pow4 c d m) = (eval4 x d)^m := by
  induction m with
  | zero => simp [pow4, eval4, Semiring.pow_zero, Semiring.zero_mul, Semiring.add_zero]
  | succ m ih => rw [pow4, mul4_correct x c d _ h, ih, Semiring.pow_succ]; grind

private theorem sq_nonzero (z : Int) (h : z ≠ 0) : 1 ≤ z^2 := by
  have hz := Int.sq_nonneg z
  have hn : z^2 ≠ 0 := by
    intro h0
    have hm : z*z=0 := by simpa [Int.pow_succ] using h0
    exact h ((Int.mul_eq_zero.mp hm).elim id id)
  omega

private theorem sq_one (z : Int) (h : z^2=1) : z=1 ∨ z= -1 := by
  have hm : (z-1)*(z+1)=0 := by grind
  rcases Int.mul_eq_zero.mp hm with hm | hm <;> omega

private theorem sq_zero (z : Int) (h : z^2=0) : z=0 := by
  have hm : z*z=0 := by simpa [Int.pow_succ] using h
  exact (Int.mul_eq_zero.mp hm).elim id id

private theorem sq_ge_four (z : Int) (h : z≥2 ∨ z≤ -2) : z^2≥4 := by
  rcases h with hp | hn
  · have h := Int.mul_self_le_mul_self (show (0:Int)≤2 by decide) hp
    simpa [Int.pow_succ] using h
  · have h := Int.mul_self_le_mul_self (show (0:Int)≤2 by decide) (show 2≤ -z by omega)
    have he : (-z)*(-z)=z*z := by grind
    rw [he] at h
    simpa [Int.pow_succ] using h

-- All unit representatives in the Gaussian and Eisenstein canonical bases.
theorem gaussian_units (u v : Int) (h : u^2+v^2=1) :
    (u=1 ∧ v=0) ∨ (u= -1 ∧ v=0) ∨ (u=0 ∧ v=1) ∨ (u=0 ∧ v= -1) := by
  by_cases hv : v=0
  · subst v; have hu : u^2=1 := by omega
    rcases sq_one u hu with h | h <;> omega
  · have h1 := sq_nonzero v hv
    have h2 := Int.sq_nonneg u
    have hu := sq_zero u (by omega)
    rcases sq_one v (by omega) with h | h <;> omega

theorem eisenstein_units (u v : Int) (h : u^2-u*v+v^2=1) :
    (u=1 ∧ v=0) ∨ (u= -1 ∧ v=0) ∨ (u=0 ∧ v=1) ∨ (u=0 ∧ v= -1) ∨
    (u=1 ∧ v=1) ∨ (u= -1 ∧ v= -1) := by
  have hi := discriminant_unit_identity 1 1 u v
  have he : (2*u-v)^2+3*v^2=4 := by grind
  have hs := Int.sq_nonneg (2*u-v)
  have hv : ¬(v≥2 ∨ v≤ -2) := by
    intro hh
    have h4 := sq_ge_four v hh
    omega
  have hv3 : v=0 ∨ v=1 ∨ v= -1 := by omega
  rcases hv3 with hv0 | hv1 | hvn1
  · subst v
    have hu : u^2=1 := by grind
    rcases sq_one u hu with hu | hu <;> omega
  · subst v
    have hu : (2*u-1)^2=1 := by omega
    rcases sq_one (2*u-1) hu with hu | hu <;> omega
  · subst v
    have hu : (2*u-(-1))^2=1 := by omega
    rcases sq_one (2*u-(-1)) hu with hu | hu <;> omega

-- The only possible quartic split of the even degree-eight cyclotomic
-- composites is G(X)G(-X). These are its exact coefficients.
theorem even_quartic_product (x a b c d : R) :
  (x^4+a*x^3+b*x^2+c*x+d)*(x^4-a*x^3+b*x^2-c*x+d) =
  x^8+(2*b-a^2)*x^6+(b^2+2*d-2*a*c)*x^4+(2*b*d-c^2)*x^2+d^2 := by grind

private theorem sq_mod4 (z : Int) : z^2%4=0 ∨ z^2%4=1 := by
  have h := Int.mul_emod z z 4
  have hz : z^2%4=(z%4*(z%4))%4 := by simpa [Int.pow_succ] using h
  have hlo := Int.emod_nonneg z (by decide : (4:Int)≠0)
  have hhi := Int.emod_lt_of_pos z (by decide : (0:Int)<4)
  have hcases : z%4=0 ∨ z%4=1 ∨ z%4=2 ∨ z%4=3 := by omega
  rcases hcases with h0 | h1 | h2 | h3 <;> rw [hz] <;> simp [*]

-- Exclude both Phi_10(X^2+1) and Phi_12(X^2+1) quartic splits.
theorem no_cyclotomic_quartic_split (a b c d : Int) (L : Int)
    (hl : L=3 ∨ L=4) (h1 : 2*b-a^2=L) (h2 : 2*b*d-c^2=2) (h3 : d^2=1) : False := by
  have ha := Int.sq_nonneg a
  have hc := Int.sq_nonneg c
  have hb : b≥2 := by omega
  rcases sq_one d h3 with hd | hd
  · subst d
    have he : c^2=a^2+L-2 := by omega
    have hpar : a^2%2=L%2 := by omega
    have hs := sq_mod4 a
    have ht := sq_mod4 c
    rcases hl with hL | hL <;> subst L
    · have hA : a^2%4=1 := by omega
      have hC : c^2%4=2 := by omega
      omega
    · have hA : a^2%4=0 := by omega
      have hC : c^2%4=2 := by omega
      omega
  · subst d
    have hh : 2*b*(-1)=-2*b := by grind
    rw [hh] at h2
    omega

#print axioms quadratic_conjugate
#print axioms inverse_bezout
#print axioms inverse_pow
#print axioms multiplier_equiv
#print axioms shift3_correct
#print axioms shift4_correct
#print axioms gaussian_cubic_inverse
#print axioms gaussian_quartic_inverse
#print axioms discriminant_unit_identity
#print axioms unit_large_discriminant
#print axioms pow3_correct
#print axioms pow4_correct
#print axioms gaussian_units
#print axioms eisenstein_units
#print axioms even_quartic_product
#print axioms no_cyclotomic_quartic_split
end Multiplier50
