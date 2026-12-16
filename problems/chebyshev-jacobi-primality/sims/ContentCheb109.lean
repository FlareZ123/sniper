import Std

namespace ContentCheb109

-- A passing local congruence implies divisibility of the integer
-- content, independent of how the Chebyshev coefficients were found.
theorem content_dvd (q a b s : Int) (ha : q ∣ a - 1) (hb : q ∣ b - s) :
    q.natAbs ∣ (a - 1).natAbs.gcd (b - s).natAbs := by
  exact Nat.dvd_gcd (Int.natAbs_dvd_natAbs.mpr ha) (Int.natAbs_dvd_natAbs.mpr hb)

-- If k*q is a unit modulo d, each multiplicand is coprime to d.
theorem unit_factor_coprime (k q d v : Nat) (hv : (k*q*v) % d = 1 % d) :
    Nat.Coprime k d := by
  rw [Nat.coprime_iff_gcd_eq_one]
  have h1 : k.gcd d ∣ k*q*v := Nat.dvd_trans (Nat.gcd_dvd_left k d) (by exact Nat.dvd_mul_right_of_dvd (Nat.dvd_mul_right k q) v)
  have h2 : k.gcd d ∣ d := Nat.gcd_dvd_right k d
  have h4 : k.gcd d ∣ 1 % d := by rw [← hv]; exact (Nat.dvd_mod_iff h2).mpr h1
  exact Nat.dvd_one.mp ((Nat.dvd_mod_iff h2).mp h4)

-- CRT prefilter soundness: any common q gives pairwise gcd compatibility.
theorem crt_necessary (q r t d e : Nat) (h1 : q % d = r % d) (h2 : q % e = t % e) :
    r % (d.gcd e) = t % (d.gcd e) := by
  have a := Nat.mod_mod_of_dvd q (Nat.gcd_dvd_left d e)
  have b := Nat.mod_mod_of_dvd q (Nat.gcd_dvd_right d e)
  rw [h1, Nat.mod_mod_of_dvd r (Nat.gcd_dvd_left d e)] at a
  rw [h2, Nat.mod_mod_of_dvd t (Nat.gcd_dvd_right d e)] at b
  exact a.trans b.symm

-- Modular recurrence calculation for the explicit non-minimal parameter
-- example; the arithmetic is checked by reduction, not an external oracle.
abbrev R := Nat × Nat

def mul (c m : Nat) (a b : R) : R :=
  ((a.1*b.1+c*a.2*b.2)%m, (a.1*b.2+a.2*b.1)%m)

def twiceMinus (m : Nat) (a b : R) : R :=
  ((2*a.1+m-b.1)%m, (2*a.2+m-b.2)%m)

def chebPair (c m : Nat) : Nat → R × R
  | 0 => ((1,0),(1,1))
  | n+1 =>
    let (a,b) := chebPair c m n
    (b, twiceMinus m (mul c m (1,1) b) a)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
theorem nonminimal707 : (chebPair 47 707 707).1 = (1,706) := by decide

#print axioms content_dvd
#print axioms unit_factor_coprime
#print axioms crt_necessary
#print axioms nonminimal707
end ContentCheb109
