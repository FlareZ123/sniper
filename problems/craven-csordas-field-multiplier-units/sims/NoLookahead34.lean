import Std

/-! Agent 34: algebraic certificates for the exact finite-degree rigidity
and characteristic-zero sparse extension theorem. The field-density,
forward-complement, Lucas and polynomial splitting steps are prose. -/
namespace NoLookahead34
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

-- Extract the coefficient of t^a s^b in the row-zero translation
-- commutation relation, when the binomial coefficient is nonzero.
theorem digit_multiplicativity (x y z c : K)
    (hy : y ≠ 0) (hz : z ≠ 0) (hc : c ≠ 0)
    (h : c*(x/z)=c*(1/y)) : z=x*y := by
  have hy' := Field.mul_inv_cancel hy
  have hz' := Field.mul_inv_cancel hz
  grind

-- The coefficient identity for a digitwise product is the ordinary
-- distributive expansion; keeping digits abstract avoids relying on
-- a numerical test of Lucas' theorem.
def prodN (f : Nat → K) : Nat → K
  | 0 => 1
  | n+1 => prodN f n * f n

theorem prodN_congr (f g : Nat → K) (n : Nat)
    (h : ∀ i, i<n → f i=g i) : prodN f n=prodN g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [prodN,prodN,ih (fun i hi => h i (by omega)),h n (by omega)]

theorem prodN_one (n : Nat) : prodN (K:=K) (fun _=>1) n=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [prodN,ih]; grind

theorem prodN_zero (f : Nat → K) (n i : Nat) (hi : i<n) (hz : f i=0) :
    prodN f n=0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [prodN]
    by_cases h : i=n
    · subst i; rw [hz]; grind
    · rw [ih (by omega)]; grind

def digitPoly (w : Nat → K) (p : Nat) (r : K) (ds : Nat → Nat) (n : Nat) : K :=
  prodN (fun e => (w e - r^(p^e))^(ds e)) n

theorem digitPoly_vanish (w : Nat → K) (p : Nat) (r : K) (ds : Nat → Nat)
    (n e : Nat) (he : e<n) (hd : ds e>0) (hr : w e=r^(p^e)) :
    digitPoly w p r ds n=0 := by
  unfold digitPoly
  apply prodN_zero _ n e he
  rw [hr]
  have hsub : r^(p^e)-r^(p^e)=0 := by grind
  rw [hsub]
  obtain ⟨j,hj⟩ : ∃ j, ds e=j+1 := ⟨ds e-1,by omega⟩
  rw [hj,Semiring.pow_succ]
  grind

-- Test the pure digit p^e: its factor is exactly w_e-r^(p^e).
theorem digitPoly_single (w : Nat → K) (p : Nat) (r : K) (n e : Nat)
    (he : e<n) : digitPoly w p r (fun i => if i=e then 1 else 0) n =
      w e-r^(p^e) := by
  unfold digitPoly
  induction n with
  | zero => omega
  | succ n ih =>
    rw [prodN]
    by_cases h : e=n
    · subst e
      have hp : prodN (fun i => (w i-r^(p^i))^(if i=n then 1 else 0)) n=1 := by
        have hc := prodN_congr (fun i => (w i-r^(p^i))^(if i=n then 1 else 0)) (fun _=>1) n
          (fun i hi => by simp [show i≠n by omega,Semiring.pow_zero])
        rw [hc,prodN_one]
      rw [hp]
      simp [Semiring.pow_one]
      grind
    · rw [ih (by omega)]
      simp only [ite_eq_right (Ne.symm h),Semiring.pow_zero]
      grind

theorem power_mul (r : K) (m n : Nat) : (r^m)^n=r^(m*n) := by
  induction n with
  | zero => simp [Semiring.pow_zero]
  | succ n ih => rw [Semiring.pow_succ,ih,Nat.mul_succ,Semiring.pow_add]

theorem power_ne_zero (a : K) (ha : a≠0) (n : Nat) : a^n≠0 := by
  induction n with
  | zero => simp [Semiring.pow_zero]; grind
  | succ n ih => rw [Semiring.pow_succ]; intro h; exact (Field.of_mul_eq_zero h).elim ih ha

-- The base-p place weights determine the geometric sequence, since
-- exponent multiplication and addition combine the digit contributions.
def digitValue (p : Nat) (ds : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => digitValue p ds n + p^n * ds n

theorem geometric_digits (w : Nat → K) (p : Nat) (r : K)
    (ds : Nat → Nat) (n : Nat) (h : ∀ e, e<n → w e=r^(p^e)) :
    prodN (fun e => (w e)^(ds e)) n=r^(digitValue p ds n) := by
  induction n with
  | zero => simp [prodN,digitValue,Semiring.pow_zero]
  | succ n ih =>
    rw [prodN,digitValue,ih (fun i hi => h i (by omega)),h n (by omega)]
    rw [Semiring.pow_add,power_mul]

-- If the previous retained exponent has nonzero binomial coefficient,
-- translation of a polynomial with nonzero top allows its coefficient
-- to be made nonzero. Abstract the actual b^gap as q; distinct q's suffice.
theorem last_two_move (a c t q₁ q₂ : K)
    (hc : c≠0) (ht : t≠0) (hq : q₁≠q₂) :
    a-c*q₁*t ≠ 0 ∨ a-c*q₂*t ≠ 0 := by
  by_cases h : a-c*q₁*t=0
  · apply Or.inr
    intro h2
    have hz : c*(q₁-q₂)*t=0 := by grind
    rcases Field.of_mul_eq_zero hz with h1|h2
    · rcases Field.of_mul_eq_zero h1 with h3|h4
      · exact hc h3
      · exact hq (by grind)
    · exact ht h2
  · exact Or.inl h

-- Chain recursion: if z_i=A f_i+f_(i+1), the Horner numerator
-- for the last predecessor is A^L f_0. The order here is backwards
-- from the top predecessor, with the absent predecessor set to zero.
def alternatingHorner (A : K) (z : Nat → K) : Nat → Nat → K
  | 0,_ => 0
  | n+1,i => z i*A^n - alternatingHorner A z n (i+1)

theorem chain_horner (A : K) (z f : Nat → K) (n i : Nat)
    (hz : ∀ j, i≤j → j<i+n → z j=A*f j+f (j+1))
    (hend : f (i+n)=0) : alternatingHorner A z n i=A^n*f i := by
  induction n generalizing i with
  | zero =>
    simp [alternatingHorner,Semiring.pow_zero] at *
    grind
  | succ n ih =>
    have he : f (i+1+n)=0 := by
      have hidx : i+1+n=i+(n+1) := by omega
      rw [hidx,hend]
    have htail := ih (i+1) (fun j hj hj' => hz j (by omega) (by omega)) he
    rw [alternatingHorner,htail,hz i (by omega) (by omega),Semiring.pow_succ]
    grind

-- The exact top equation is equivalent to the vanishing of the
-- cleared parameter polynomial whenever A is nonzero.
theorem chain_top (A top : K) (z f : Nat → K) (n : Nat)
    (hA : A≠0) (hz : ∀ j, j<n → z j=A*f j+f (j+1))
    (hend : f n=0) :
    A^n*top-alternatingHorner A z n 0=0 ↔ top=f 0 := by
  have hh := chain_horner A z f n 0 (fun j _ hj=>hz j (by omega)) (by simpa using hend)
  rw [hh]
  have hn := power_ne_zero A hA n
  constructor
  · intro h
    have h0 : A^n*(top-f 0)=0 := by grind
    rcases Field.of_mul_eq_zero h0 with e|e
    · exact False.elim (hn e)
    · grind
  · intro h; rw [h]; grind

-- Coefficients of A^L top minus the alternating predecessor sum.
noncomputable def parameterCoeff (L : Nat) (top : K) (z : Nat → K) (j : Nat) : K :=
  if j=L then top else if j<L then -( (-1:K)^(L-1-j) * z (L-1-j)) else 0

theorem parameter_two_terms (L : Nat) (top : K) (z : Nat → K)
    (hL : L>0) (ht : top≠0) (hz : z 0≠0) :
    parameterCoeff L top z L=top ∧
    parameterCoeff L top z (L-1)= -z 0 ∧
    parameterCoeff L top z L≠0 ∧
    parameterCoeff L top z (L-1)≠0 := by
  have hlt : L-1<L := by omega
  have hne : L-1≠L := by omega
  have h0 : L-1-(L-1)=0 := by omega
  simp [parameterCoeff,hlt,hne,h0,Semiring.pow_zero]
  grind

theorem parameter_degree_bound (L : Nat) (top : K) (z : Nat → K) (j : Nat)
    (hj : L<j) : parameterCoeff L top z j=0 := by
  have hne : j≠L := by omega
  have hn : ¬ j<L := by omega
  simp [parameterCoeff,hne,hn]

#print axioms digit_multiplicativity
#print axioms prodN_zero
#print axioms digitPoly_vanish
#print axioms digitPoly_single
#print axioms geometric_digits
#print axioms last_two_move
#print axioms chain_horner
#print axioms chain_top
#print axioms parameter_two_terms
#print axioms parameter_degree_bound
end NoLookahead34
