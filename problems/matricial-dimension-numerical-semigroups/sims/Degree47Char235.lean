import Std

namespace Degree47Char235
open Lean.Grind
variable {K : Type} [Field K]

-- Exact polynomial division over every field. The quotient is monic degree
-- four; its degree-two remainder contains the characteristic obstruction.
theorem cubic_remainder (x u rho : K) :
  x^7 = (x^3+u*x+u*rho)*(x^4-u*x^2-u*rho*x+u^2) +
    2*u^2*rho*x^2 + (u^2*rho^2-u^3)*x - u^3*rho := by grind

-- The three coefficients of the remainder of X^7-r at a common cubic.
-- No separability or enumeration of seventh roots is needed.
theorem cubic_divisibility_conditions (u rho r : K) (hu : u≠0) (hrho : rho≠0)
    (h2 : 2*u^2*rho=0) (h1 : u^2*rho^2-u^3=0) (h0 : -u^3*rho-r=0) :
    (2:K)=0 ∧ u=rho^2 ∧ r=rho^7 := by
  have hu2 : u^2≠0 := fun h => hu (Field.of_pow_eq_zero u 2 h)
  have hz : (2:K)=0 := by
    rcases Field.of_mul_eq_zero h2 with h | h
    · rcases Field.of_mul_eq_zero h with h | h
      · exact h
      · contradiction
    · contradiction
  have he : u^2*(rho^2-u)=0 := by grind
  have h : rho^2=u := by
    rcases Field.of_mul_eq_zero he with h | h
    · contradiction
    · grind
  have hchar : ∀ a : K, -a=a := by
    intro a
    have hz' : a+a=0 := by grind
    grind
  refine ⟨hz,h.symm,?_⟩
  rw [← h,hchar] at h0
  grind

-- t = rho^7. Over characteristic 2 the candidate parameter polynomial
-- factors into one quadratic and one cubic; their root sets have orders 3
-- and 7 respectively.
variable [IsCharP K 2]

theorem t_factor (t : K) : t^5+t+1=(t^2+t+1)*(t^3+t^2+1) := by grind

theorem quad_order (t : K) (h : t^2+t+1=0) : t^3=1 ∧ t≠1 ∧ t^7≠1 := by
  have h3 : t^3=1 := by grind
  have h1 : t≠1 := by intro h'; rw [h'] at h; grind
  refine ⟨h3,h1,?_⟩
  intro h7
  have h7' : t^7=t := by grind
  exact h1 (h7'.symm.trans h7)

theorem cubic_order (t : K) (h : t^3+t^2+1=0) : t^7=1 ∧ t≠1 := by
  have h7 : t^7=1 := by grind
  have h1 : t≠1 := by intro h'; rw [h'] at h; grind
  exact ⟨h7,h1⟩

theorem t_classification (t : K) (h : t^5+t+1=0) :
    (t^2+t+1=0 ∧ t^7≠1) ∨ (t^3+t^2+1=0 ∧ t^7=1) := by
  rw [t_factor] at h
  rcases Field.of_mul_eq_zero h with h | h
  · exact Or.inl ⟨h,(quad_order t h).2.2⟩
  · exact Or.inr ⟨h,(cubic_order t h).1⟩

-- P is divisible by X^8-rho, with exact quotient (characteristic 2).
def P47 (x b c rho : K) : K := 1+c*rho*x^39+b*x^40+c*x^47

def Q39 (x b c rho : K) : K :=
  b*(x^32+rho*x^24+rho^2*x^16+rho^3*x^8+rho^4)+c*x^39

theorem p_factor (x b c rho : K) (hb : b*rho^5=1) :
  P47 x b c rho=(x^8+rho)*Q39 x b c rho := by
  unfold P47 Q39
  grind

theorem q_at_overlap (x b c rho t : K) (hx8 : x^8=rho) (hx7 : x^7=t)
    (hbc : b+c*t=c) : Q39 x b c rho=c*rho^4 := by
  have h39 : x^39=t*rho^4 := by
    calc
      x^39 = x^7*(x^8)^4 := by grind
      _ = t*rho^4 := by rw [hx7,hx8]
  unfold Q39
  rw [h39]
  have h32 : x^32=rho^4 := by grind
  have h24 : x^24=rho^3 := by grind
  have h16 : x^16=rho^2 := by grind
  rw [h32,h24,h16,hx8]
  grind

theorem no_overlap (x rho t : K) (hrho : rho≠0) (ht : t=rho^7)
    (hx8 : x^8=rho) (hx7 : x^7=t) : t^7=1 := by
  have h56 : (x^8)^7=(x^7)^8 := by grind
  rw [hx8,hx7,← ht] at h56
  have ht0 : t≠0 := by rw [ht]; exact fun h => hrho (Field.of_pow_eq_zero rho 7 h)
  have h : t*(t^7-1)=0 := by grind
  rcases Field.of_mul_eq_zero h with h | h
  · contradiction
  · grind

theorem overlap_exists (rho t : K) (ht : t=rho^7) (h7 : t^7=1) :
    ∃ x : K, x^8=rho ∧ x^7=t := by
  have ht0 : t≠0 := by intro h; rw [h] at h7; grind
  refine ⟨rho*t⁻¹,?_⟩
  rw [CommSemiring.mul_pow,CommSemiring.mul_pow,← Field.inv_pow,← Field.inv_pow,h7]
  have ht8 : t^8=t := by grind
  rw [ht8]
  constructor
  · have h : rho^8=rho*t := by rw [ht]; grind
    rw [h,Semiring.mul_assoc,Field.mul_inv_cancel ht0,Semiring.mul_one]
  · rw [← ht]
    grind

-- Algebra of the normalized numerator and first block in the surviving
-- branch; r=1+b/c is encoded without division.
def N47 (x b rho : K) : K := 1+x^7+b*rho*x^39+b*x^40

def W1 (x c rho r : K) : K := c*(x^7+r)*(x^8+rho)

theorem block_identity (x b c rho r : K) (hr : b+c*r+c=0) :
  N47 x b rho=(1+x^7)*P47 x b c rho+x^39*W1 x c rho r := by
  unfold N47 P47 W1
  grind

-- At a seventh-root r the original P equation reduces to the cubic.
theorem at_seventh_root (x b c rho r : K) (hx : x^7=r) (hr : b+c*r+c=0) :
  x^3*P47 x b c rho=x^3+c*r^6*x+c*r^6*rho := by
  unfold P47
  have h42 : x^42=r^6 := by grind
  have h43 : x^43=r^6*x := by grind
  have h50 : x^50=r^7*x := by grind
  have h : x^3*(1+c*rho*x^39+b*x^40+c*x^47)=x^3+c*rho*x^42+b*x^43+c*x^50 := by grind
  rw [h,h42,h43,h50]
  grind

-- Elementary power/cancellation helpers to keep proof search small.
omit [IsCharP K 2] in
theorem pow_mul35 (a : K) (m n : Nat) : (a^m)^n=a^(m*n) := by
  induction n with
  | zero => rw [Nat.mul_zero,Semiring.pow_zero,Semiring.pow_zero]
  | succ n ih => rw [Semiring.pow_succ,ih,Nat.mul_succ,Semiring.pow_add]

omit [IsCharP K 2] in
theorem cancel_left35 (a b c : K) (ha : a≠0) (h : a*b=a*c) : b=c := by
  have he := congrArg (fun x : K => a⁻¹*x) h
  rw [← Semiring.mul_assoc,← Semiring.mul_assoc,Field.inv_mul_cancel ha,Semiring.one_mul,Semiring.one_mul] at he
  exact he

omit [IsCharP K 2] in
theorem pow_product35 (rho c : K) (m n : Nat) :
  rho^m*(c*rho^n)=c*rho^(m+n) := by
  rw [Semiring.pow_add]
  grind

-- Recover the exact parameter polynomial from the normalized noncoprime
-- branch. This eliminates the need for any search over extension fields.
omit [IsCharP K 2] in
theorem parameter_equations (rho b c t : K) (hrho : rho≠0) (hc : c≠0)
    (ht : t=rho^7) (hb : b*rho^5=1) (hu : c*t^6=rho^2)
    (hr : b+c*t+c=0) : c*rho^40=1 ∧ b=c*t^5 ∧ t^5+t+1=0 := by
  have hr2 : rho^2≠0 := fun h => hrho (Field.of_pow_eq_zero rho 2 h)
  have hr5 : rho^5≠0 := fun h => hrho (Field.of_pow_eq_zero rho 5 h)
  have h42 : c*rho^42=rho^2 := by rw [ht,pow_mul35] at hu; exact hu
  have hc40 : c*rho^40=1 := by
    apply cancel_left35 (rho^2) _ _ hr2
    rw [pow_product35,Semiring.mul_one]
    exact h42
  have hb' : b=c*t^5 := by
    apply cancel_left35 (rho^5) _ _ hr5
    rw [CommSemiring.mul_comm (rho^5) b,hb,ht,pow_mul35,pow_product35]
    exact hc40.symm
  have hg : c*(t^5+t+1)=0 := by rw [Semiring.left_distrib,Semiring.left_distrib,Semiring.mul_one,← hb']; exact hr
  rcases Field.of_mul_eq_zero hg with h | h
  · contradiction
  · exact ⟨hc40,hb',h⟩

-- Conversely, the primitive cubic-root condition produces the required
-- noncoprime parameters in any characteristic-two extension.
theorem construct_parameters (rho : K) (hrho : rho≠0)
    (ht : (rho^7)^2+rho^7+1=0) :
    ∃ b c : K, b≠0 ∧ c≠0 ∧ b*rho^5=1 ∧ c*(rho^7)^6=rho^2 ∧
      b+c*rho^7+c=0 := by
  have hr5 : rho^5≠0 := fun h => hrho (Field.of_pow_eq_zero rho 5 h)
  have hr40 : rho^40≠0 := fun h => hrho (Field.of_pow_eq_zero rho 40 h)
  let b := (rho^5)⁻¹
  let c := (rho^40)⁻¹
  have hb : b*rho^5=1 := Field.inv_mul_cancel hr5
  have hc : c*rho^40=1 := Field.inv_mul_cancel hr40
  have hb0 : b≠0 := by intro h; rw [h,Semiring.zero_mul] at hb; grind
  have hc0 : c≠0 := by intro h; rw [h,Semiring.zero_mul] at hc; grind
  have hu : c*(rho^7)^6=rho^2 := by
    rw [pow_mul35]
    change c*rho^(2+40)=rho^2
    rw [← pow_product35,hc,Semiring.mul_one]
  have ht5 : (rho^7)^5+rho^7+1=0 := by rw [t_factor,ht,Semiring.zero_mul]
  have hb' : b=c*(rho^7)^5 := by
    apply cancel_left35 (rho^5) _ _ hr5
    rw [CommSemiring.mul_comm (rho^5) b,hb,pow_mul35,pow_product35]
    exact hc.symm
  have hr : b+c*rho^7+c=0 := by
    have he := congrArg (fun z : K => c*z) ht5
    rw [Semiring.left_distrib,Semiring.left_distrib,Semiring.mul_one,Semiring.mul_zero] at he
    rw [hb']
    exact he
  exact ⟨b,c,hb0,hc0,hb,hu,hr⟩

-- An explicit degree-36 residue-field separator over F4 is obtained by
-- taking rho to be a primitive cube root of unity; this checks its parameters.
theorem F4_parameters (rho : K) (h : rho^2+rho+1=0) :
    rho≠0 ∧ rho^3=1 ∧ rho*rho^5=1 ∧ rho^2*(rho^7)^6=rho^2 ∧
    rho+rho^2*rho^7+rho^2=0 := by
  have h0 : rho≠0 := by intro hz; rw [hz] at h; grind
  have h3 := (quad_order rho h).1
  refine ⟨h0,h3,?_,?_,?_⟩ <;> grind

#print axioms parameter_equations
#print axioms construct_parameters
#print axioms F4_parameters
#print axioms cubic_remainder
#print axioms cubic_divisibility_conditions
#print axioms t_classification
#print axioms p_factor
#print axioms q_at_overlap
#print axioms no_overlap
#print axioms overlap_exists
#print axioms block_identity
#print axioms at_seventh_root
end Degree47Char235
