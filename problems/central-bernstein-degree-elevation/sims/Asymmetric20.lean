import Std

namespace Asymmetric20

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega))

-- The exact adjacent-mode comparison after clearing positive denominators.
theorem mode_difference (a b r j : Int) :
    (r-j)*(a+j+1) - (j+1)*(b+r-j) = a*(r-j)-b*(j+1) := by
  grind

-- Twice the numerator of the asymptotic threshold offset C.
theorem phase_identity (u v k : Int) :
    2*((u+v)^2 + 5*u*v - 6*k*(u+v-k)) =
      10*u*v - (u+v)^2 + 3*(2*k-(u+v))^2 := by
  grind

theorem even_phase_min (u v k : Int) :
    10*u*v-(u+v)^2 ≤ 2*((u+v)^2+5*u*v-6*k*(u+v-k)) := by
  rw [phase_identity]
  have h := square_nonneg (2*k-(u+v))
  grind

theorem odd_phase_min (u v k l : Int) (h : u+v=2*l+1) :
    10*u*v-(u+v)^2+3 ≤ 2*((u+v)^2+5*u*v-6*k*(u+v-k)) := by
  rw [phase_identity]
  have hne : 2*k-(u+v) ≠ 0 := by omega
  have hp : 1 ≤ (2*k-(u+v))^2 := by
    have hs := square_nonneg (2*k-(u+v))
    have hz : (2*k-(u+v))*(2*k-(u+v)) ≠ 0 := Int.mul_ne_zero hne hne
    have hmul : 1 ≤ (2*k-(u+v))*(2*k-(u+v)) := by omega
    simpa [Int.pow_succ] using hmul
  omega

theorem even_phase_attained (u v l : Int) (h : u+v=2*l) :
    2*((u+v)^2+5*u*v-6*l*(u+v-l)) = 10*u*v-(u+v)^2 := by
  rw [phase_identity]
  have hz : 2*l-(u+v)=0 := by omega
  simp [hz]

theorem odd_phase_attained (u v l : Int) (h : u+v=2*l+1) :
    2*((u+v)^2+5*u*v-6*l*(u+v-l)) = 10*u*v-(u+v)^2+3 := by
  rw [phase_identity]
  have hz : 2*l-(u+v)= -1 := by omega
  simp [hz]

-- If d is odd then one reduced numerator is even, so D = 1 mod 4.
theorem odd_discriminant (x y : Int) :
    ((2*x+2*y+1)^2 - 10*(2*x)*(2*y+1)) % 4 = 1 := by
  have he : (2*x+2*y+1)^2 - 10*(2*x)*(2*y+1) =
      4*(x*x+y*y-8*x*y-4*x+y)+1 := by grind
  rw [he]
  omega

-- The exceptional D=1 analytic estimates use d>=9.
theorem exceptional_size (d : Int) (hd : 9 ≤ d) :
    250*d ≤ 36*(d*d-1) := by
  have hx : 0 ≤ d-9 := by omega
  have hp := Int.mul_nonneg hx (by omega : 0 ≤ 36*d+74)
  grind

theorem exceptional_constants : (5:Nat)*15 < 8*12 ∧
    25*81*3 < 960*8 := by decide

-- a=1,b=9,r=24,j=2. A normalized coefficient with alpha^2=2399/3399
-- is strictly above one; alpha is strictly larger than original modal mass.
theorem exact_counterexample :
    (2399:Nat)*28750000000^2 > 3399*24149210481^2 ∧
    2399*10^18 > 3399*9^18 ∧
    23*100 ≤ 2399 ∧ 2399 < 24*100 := by decide

#print axioms mode_difference
#print axioms phase_identity
#print axioms even_phase_min
#print axioms odd_phase_min
#print axioms even_phase_attained
#print axioms odd_phase_attained
#print axioms odd_discriminant
#print axioms exceptional_size
#print axioms exceptional_constants
#print axioms exact_counterexample

end Asymmetric20
