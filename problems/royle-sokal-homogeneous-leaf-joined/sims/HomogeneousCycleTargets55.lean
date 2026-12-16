import Std

set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000

namespace HomogeneousCycleTargets55

-- Gaussian rationals, used only for the finite Rouché certificates.
abbrev C := Rat × Rat

def add (a b : C) : C := (a.1+b.1, a.2+b.2)
def neg (a : C) : C := (-a.1,-a.2)
def sub (a b : C) : C := add a (neg b)
def mul (a b : C) : C := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def cpow (a : C) : Nat → C
  | 0 => (1,0)
  | n+1 => mul a (cpow a n)
def scale (s : Rat) (a : C) : C := (s*a.1,s*a.2)
def normsq (a : C) : Rat := a.1*a.1+a.2*a.2
def qabs (x : Rat) : Rat := if x < 0 then -x else x
def l1 (a : C) : Rat := qabs a.1+qabs a.2
def linf (a : C) : Rat := max (qabs a.1) (qabs a.2)

def den (d : Nat) (z : C) : C := add (sub z (1,0)) (cpow (neg z) d)
def Q (d : Nat) (z : C) : C := add (cpow (den d z) d) (cpow z (d-1))
def Qderiv (d : Nat) (z : C) : C :=
  add (scale d (mul (cpow (den d z) (d-1))
                    (sub (1,0) (scale d (cpow (neg z) (d-1))))))
      (scale (d-1 : Nat) (cpow z (d-2)))

def c4 : C := (468/1000,-207/1000)
def c6 : C := (471/1000,-140/1000)

-- Norm bounds of centers: the 1/1000 root disks lie in the stated circles.
theorem c4small : normsq c4 < (519/1000 : Rat)^2 := by decide +kernel
theorem c6small : normsq c6 < (499/1000 : Rat)^2 := by decide +kernel
theorem c4nearone : normsq (sub c4 (1,0)) < (3/5 : Rat)^2 := by decide +kernel
theorem c6nearone : normsq (sub c6 (1,0)) < (3/5 : Rat)^2 := by decide +kernel

theorem q4res : l1 (Q 4 c4) < (1/2000 : Rat) := by decide +kernel
theorem q4der : linf (Qderiv 4 c4) > (3/2 : Rat) := by decide +kernel
theorem q6res : l1 (Q 6 c6) < (17/100000 : Rat) := by decide +kernel
theorem q6der : linf (Qderiv 6 c6) > (57/100 : Rat) := by decide +kernel

theorem cauchy_envelope : (7/10 : Rat)+(5/8)^4 < 7/8 := by decide +kernel
theorem cauchy_Q : (7/8 : Rat)^4+(5/8)^3 < 1 := by decide +kernel
theorem cauchy_linear4 : (1/2000 : Rat)+1/9900 < (3/2)/1000 := by decide +kernel
theorem cauchy_linear6 : (17/100000 : Rat)+1/9900 < (57/100)/1000 := by decide +kernel

-- Multiplier < 1, after taking the d-th power.
theorem stable4 : (4 : Nat)^8*13^17 < 25^17 := by decide +kernel
theorem stable6 : (6 : Nat)^12 < 2^37 := by decide +kernel
theorem stable3 : (9 : Nat)^3 < 2^10 := by decide +kernel
theorem odd3test : (5 : Nat)^3 < 2^7 := by decide +kernel

theorem large_rouche : (7/12 : Rat)/7+(7/12)^8 < 25/208 := by decide +kernel
theorem large_log : (7/8 : Rat)^2+(9/20 : Rat)^2 < 1 := by decide +kernel
theorem large_exp : (1 : Rat)+7/8+(7/8)^2/2+(7/8)^3/6 > 16/7 := by decide +kernel
theorem large_center : (13/25 : Rat)+1/16 < 7/12 := by decide +kernel
theorem large_stability_base : (64 : Nat)*7^8 < 12^8 := by decide +kernel
theorem large_stability_ratio : (9/8 : Rat)^2*(7/12) < 1 := by decide +kernel

theorem binary_factor (z : Rat) : (z^2+z-1)^2+z=(z+1)*(z^3+z^2-2*z+1) := by grind
theorem binary_sign (s : Rat) : (-s)^3+(-s)^2-2*(-s)+1=1+s*(2+s-s^2) := by grind
theorem binary_end : (1 : Rat)+(9/4)*(2+9/4-(9/4)^2) < 0 := by decide +kernel
theorem binary_not_stable : (16 : Nat)*2^5 > 3^5 := by decide +kernel

#print axioms c4small
#print axioms c6small
#print axioms c4nearone
#print axioms c6nearone
#print axioms q4res
#print axioms q4der
#print axioms q6res
#print axioms q6der
#print axioms cauchy_envelope
#print axioms cauchy_Q
#print axioms cauchy_linear4
#print axioms cauchy_linear6
#print axioms stable4
#print axioms stable6
#print axioms stable3
#print axioms odd3test
#print axioms large_rouche
#print axioms large_log
#print axioms large_exp
#print axioms large_center
#print axioms large_stability_base
#print axioms large_stability_ratio
#print axioms binary_factor
#print axioms binary_sign
#print axioms binary_end
#print axioms binary_not_stable

end HomogeneousCycleTargets55
