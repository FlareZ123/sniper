import Std

namespace CofiniteSharpCaps52

open Lean.Grind

section RingCore
variable {R : Type} [CommRing R]

/-- The endomorphism identity U^(q+1)=WU, with q=p-1, implies
    U^(q(e+1))=W^e U^q.  Work in the commutative subring generated
    by scalar multiplication and U. -/
theorem power_iteration (U W : R) (q e : Nat) (hq : 0 < q)
    (hstep : U^(q+1) = W*U) : U^(q*(e+1)) = W^e*U^q := by
  have hdouble : U^q * U^q = W * U^q := by
    rw [← Semiring.pow_add]
    have he : q+q=(q+1)+(q-1) := by omega
    rw [he, Semiring.pow_add, hstep, Semiring.mul_assoc]
    have hu : U * U^(q-1)=U^q := by
      rw [CommSemiring.mul_comm, ← Semiring.pow_succ]
      congr 1
      omega
    rw [hu]
  induction e with
  | zero => simp [Semiring.pow_zero, Semiring.one_mul]
  | succ e ih =>
    rw [show q*(e+1+1)=q*(e+1)+q by rw [Nat.mul_add, Nat.mul_one]]
    rw [Semiring.pow_add, ih, Semiring.pow_succ, Semiring.mul_assoc, hdouble]
    rw [Semiring.mul_assoc]

/-- If the class bound makes U^(q(e+1)) zero, the p^e-multiple
    of the norm agrees with p^(e+1) times a unit.  Here e is one
    less than the exponent height in the manuscript. -/
theorem norm_under_class_cap (U V N P J : R) (q e : Nat)
    (hq : 0 < q) (hunit : (-V)*J=1)
    (hstep : U^(q+1)=((-V)*P)*U)
    (hN : N=P*V+U^q) (hcap : U^(q*(e+1))=0) :
    P^e*N=P^(e+1)*V := by
  have hi := power_iteration U ((-V)*P) q e hq hstep
  rw [hcap, CommSemiring.mul_pow] at hi
  have h0 : ((-V)^e)*(P^e*U^q)=0 := by
    rw [← Semiring.mul_assoc, ← hi]
  have hj : (-V)^e*J^e=1 := by
    rw [← CommSemiring.mul_pow, hunit, Semiring.one_pow]
  have hz : P^e*U^q=0 := by
    calc
      P^e*U^q = 1*(P^e*U^q) := by rw [Semiring.one_mul]
      _ = ((-V)^e*J^e)*(P^e*U^q) := by rw [hj]
      _ = J^e*((-V)^e*(P^e*U^q)) := by
        rw [CommSemiring.mul_comm ((-V)^e) (J^e), Semiring.mul_assoc]
      _ = 0 := by rw [h0, Semiring.mul_zero]
  rw [hN, Semiring.left_distrib, hz, Semiring.add_zero,
      Semiring.pow_succ, Semiring.mul_assoc]

/-- Conversely the exponent cap forces the sharp class bound. -/
theorem class_under_exponent_cap (U V N P : R) (q e : Nat)
    (hq : 0 < q) (hstep : U^(q+1)=((-V)*P)*U)
    (hN : N=P*V+U^q) (hA : P^(e+1)=0) (hActor : P^e*N=0) :
    U^(q*(e+1))=0 := by
  have hh : P^e*U^q=0 := by
    rw [hN, Semiring.left_distrib, ← Semiring.mul_assoc,
        ← Semiring.pow_succ, hA, Semiring.zero_mul] at hActor
    simpa [Semiring.add_comm, Semiring.add_zero] using hActor
  rw [power_iteration U ((-V)*P) q e hq hstep,
      CommSemiring.mul_pow, Semiring.mul_assoc, hh, Semiring.mul_zero]

end RingCore

/-- A fixed number alpha of cyclotomic blocks permits every remainder
    0 <= s < alpha, while the strict minimum regular slope beats the
    inactive fiber. The easy threshold M=k+alpha avoids division. -/
theorem fixed_length_shift (alpha beta k z c v : Nat) (ha : 0 < alpha)
    (hb : alpha < beta) (hk : c < k) (hv : k+alpha*(k+alpha) ≤ v) :
    ∃ m s : Nat, c < m ∧ s < alpha ∧ v=k+alpha*m+s ∧ v<z+beta*m := by
  let M := k+alpha
  let n := v-(k+alpha*M)
  let q := n/alpha
  let s := n%alpha
  let m := M+q
  have hs : s<alpha := Nat.mod_lt n ha
  have hn : n=s+alpha*q := (Nat.mod_add_div n alpha).symm
  have hm : M≤m := Nat.le_add_right _ _
  have hvm : v=k+alpha*m+s := by
    dsimp [m]
    rw [Nat.mul_add]
    dsimp [n,M] at hn ⊢
    omega
  have hgap : alpha+1≤beta := by omega
  have hmul := Nat.mul_le_mul_right m hgap
  rw [Nat.add_mul, Nat.one_mul] at hmul
  exact ⟨m,s,by dsimp [M] at hm; omega,hs,hvm,by dsimp [M] at hm; omega⟩

/-- Exact stable p-layer, independent of prime testing.  The caller
    supplies the unit condition (prime for the p-adic application). -/
theorem exact_stable_layer (p k u r : Nat) (hp : 0 < p) (hu : ¬ p ∣ u) :
    p^k ∣ p^k*u+p^(k+1)*r ∧ ¬ p^(k+1) ∣ p^k*u+p^(k+1)*r := by
  have he : p^k*u+p^(k+1)*r=p^k*(u+p*r) := by
    rw [Nat.pow_succ, Nat.mul_add, Nat.mul_assoc]
  rw [he]
  constructor
  · exact Nat.dvd_mul_right _ _
  · intro h
    rw [Nat.pow_succ] at h
    have hc := (Nat.mul_dvd_mul_iff_left (Nat.pow_pos hp)).mp h
    exact hu ((Nat.dvd_add_iff_left (m := u) (Nat.dvd_mul_right p r)).mpr hc)

/-- The universal class cap is a+1=e(p-1)+1; the regular module is no worse. -/
theorem class_cap (p b e : Nat) (h : b ≤ e) :
    1+b*(p-1) ≤ e*(p-1)+1 := by
  have h' := Nat.mul_le_mul_right (p-1) h
  omega

/-- Cubic coarse conductor bound from alpha < p*t and k <= alpha*(p*t-1)+t-1.
    We use A=p*t as a parameter. -/
theorem cubic_conductor (A t alpha k : Nat) (ht : 0<t) (htA : t≤A)
    (ha : alpha<A) (hk : k≤alpha*(A-1)+t-1) :
    k+alpha*(k+alpha) ≤ A^3 := by
  have hA : 0<A := by omega
  have hα : alpha≤A-1 := by omega
  have h1 := Nat.mul_le_mul_right (A-1) hα
  have hk' : k≤(A-1)*(A-1)+t-1 := by omega
  have hk'' : k≤A*(A-1) := by
    have h := Nat.mul_succ (A-1) (A-1)
    have hsucc : A-1+1=A := by omega
    rw [Nat.succ_eq_add_one, hsucc, Nat.mul_comm (A-1) A] at h
    omega
  have h2 := Nat.mul_le_mul_right k (show alpha+1≤A by omega)
  have h3 := Nat.mul_le_mul_left A hk''
  have h4 := Nat.mul_le_mul hα hα
  have h5 : (A-1)*(A-1) ≤ A*A := Nat.mul_le_mul (by omega) (by omega)
  have h6 : A*(A*(A-1))+A*A=A^3 := by
    rw [← Nat.mul_add, ← Nat.mul_succ, Nat.succ_eq_add_one, show A-1+1=A by omega]
    rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_one, Nat.mul_assoc]
  rw [Nat.add_mul, Nat.one_mul] at h2
  rw [Nat.mul_add]
  omega

/-- Free-source tuple count is a pure p-power with exponent divisible by d. -/
theorem tuple_power (p u d : Nat) : (p^u)^d=p^(u*d) := by
  rw [Nat.pow_mul]

end CofiniteSharpCaps52

#print axioms CofiniteSharpCaps52.power_iteration
#print axioms CofiniteSharpCaps52.norm_under_class_cap
#print axioms CofiniteSharpCaps52.class_under_exponent_cap
#print axioms CofiniteSharpCaps52.fixed_length_shift
#print axioms CofiniteSharpCaps52.exact_stable_layer
#print axioms CofiniteSharpCaps52.class_cap
#print axioms CofiniteSharpCaps52.cubic_conductor
#print axioms CofiniteSharpCaps52.tuple_power
