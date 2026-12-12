import Std

namespace CurveClassification118

/-- The arithmetic cancellation in the rational-root denominator bound. -/
theorem denominatorCancellation (u v A d : Nat) (hc : Nat.Coprime v u)
    (hd : v ∣ A * u^d) : v ∣ A := by
  exact (hc.pow_right d).dvd_of_dvd_mul_right hd

theorem mulCongr (x y a b m : Int) (hx : x%m = a%m) (hy : y%m = b%m) :
    (x*y)%m = (a*b)%m := by
  calc
    _ = ((x%m)*(y%m))%m := Int.mul_emod x y m
    _ = ((a%m)*(b%m))%m := by rw [hx,hy]
    _ = _ := (Int.mul_emod a b m).symm

theorem addCongr (x y a b m : Int) (hx : x%m = a%m) (hy : y%m = b%m) :
    (x+y)%m = (a+b)%m := by
  calc
    _ = ((x%m)+(y%m))%m := Int.add_emod x y m
    _ = ((a%m)+(b%m))%m := by rw [hx,hy]
    _ = _ := (Int.add_emod a b m).symm

theorem powCongr (x a m : Int) (d : Nat) (h : x%m=a%m) : x^d%m=a^d%m := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Int.pow_succ,Int.pow_succ]
    exact mulCongr _ _ _ _ _ ih h

/-- Modular polynomial evaluation for the periodic parameter conditions. -/
def eval (cs : List Int) (x : Int) : Int := match cs with
  | [] => 0
  | a::rest => a+x*eval rest x

theorem evalCongr (cs : List Int) (x a m : Int) (h : x%m=a%m) :
    eval cs x % m=eval cs a % m := by
  induction cs with
  | nil => simp [eval]
  | cons c cs ih =>
    simp only [eval]
    exact addCongr _ _ _ _ _ rfl (mulCongr _ _ _ _ _ h ih)

/-- After clearing denominators B, congruence modulo B*H controls the
root-of-unity factor of order H on the integral coordinate values. -/
theorem quotientCongr (x y B H : Int) (hB : B ≠ 0)
    (hx : B ∣ x) (hy : B ∣ y) (hc : x%(B*H)=y%(B*H)) :
    (x/B)%H=(y/B)%H := by
  have hd : B*H ∣ x-y := Int.dvd_of_emod_eq_zero
    (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hc)
  have he : x-y=B*(x/B-y/B) := by
    have ex := Int.ediv_mul_cancel hx
    have ey := Int.ediv_mul_cancel hy
    grind
  rw [he] at hd
  have hh : H ∣ x/B-y/B := (Int.mul_dvd_mul_iff_left hB).mp hd
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hh)

/-- The modular obstruction to a same-end opposite-sign collision. -/
theorem oppositeSignExcluded (t u t0 m : Int)
    (ht : t%m=t0%m) (hu : u%m=t0%m)
    (hnz : (t0+t0)%m ≠ 0) : u ≠ -t := by
  intro hneg
  have hh := addCongr t u t0 t0 m ht hu
  rw [hneg, Int.add_right_neg] at hh
  simp at hh
  exact hnz hh.symm

/-- The residue-ring analogue of excluding equality of leading exponents
from opposite ends. The number-field application reduces in its residue field. -/
theorem crossEndExcluded (A B t u t0 m : Int) (d : Nat)
    (ht : t%m=t0%m) (hu : u%m=t0%m)
    (hn : (A*(t0*t0)^d)%m ≠ B%m) : A*(t*u)^d ≠ B := by
  intro he
  have htu := mulCongr t u t0 t0 m ht hu
  have hp := powCongr (t*u) (t0*t0) m d htu
  have hA := mulCongr A ((t*u)^d) A ((t0*t0)^d) m rfl hp
  rw [he] at hA
  exact hn hA.symm

/-- Positive leading-exponent multiplicative separation survives a uniform
relative perturbation. All quantities are scaled to natural integers. -/
theorem gapTransfer (L1 L2 E1 E2 a b c r s : Nat) (hb : 0<b)
    (h1 : b*E1 ≤ c*L1) (h2 : a*L2 ≤ b*E2)
    (hg : s*L1 ≤ r*L2) : (a*s)*E1 ≤ (c*r)*E2 := by
  have h : ((a*s)*E1)*b ≤ ((c*r)*E2)*b := calc
    _ = (a*s)*(b*E1) := by ac_rfl
    _ ≤ (a*s)*(c*L1) := Nat.mul_le_mul_left _ h1
    _ = (a*c)*(s*L1) := by ac_rfl
    _ ≤ (a*c)*(r*L2) := Nat.mul_le_mul_left _ hg
    _ = (c*r)*(a*L2) := by ac_rfl
    _ ≤ (c*r)*(b*E2) := Nat.mul_le_mul_left _ h2
    _ = _ := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h hb

theorem strictGap (E1 E2 a c r s : Nat) (he : 0<E1)
    (hsep : c*r<a*s) (hg : (a*s)*E1 ≤ (c*r)*E2) : E1<E2 := by
  by_cases h : E1<E2
  · exact h
  · have hle : E2≤E1 := by omega
    have h0 := Nat.mul_le_mul_left (c*r) hle
    have h1 := Nat.mul_lt_mul_of_pos_right hsep he
    omega

/-- Marking factors bounded by the period are coprime to sufficiently
large marker primes (the divisibility part does not need primality). -/
theorem largeMarkerNotDividing (b t M : Nat) (ht : 0<t) (htM : t≤M)
    (hb : M<b) : ¬ b ∣ t := by
  intro hd
  have h := Nat.le_of_dvd ht hd
  omega

#print axioms denominatorCancellation
#print axioms mulCongr
#print axioms addCongr
#print axioms powCongr
#print axioms evalCongr
#print axioms quotientCongr
#print axioms oppositeSignExcluded
#print axioms crossEndExcluded
#print axioms gapTransfer
#print axioms strictGap
#print axioms largeMarkerNotDividing

end CurveClassification118
