import Std

namespace MooreSpectrum17

-- Eliminating the first two spectral moments in the cubic case.
theorem eliminate_cubic (x a k s : Int)
    (hp : x*(x-a)*(x-a) - (k-s)*x - k*(x-a) = 0)
    (hm : 2*(k-s)*x+2*a*a*x+2*a*k-2*a*x*x-k*x = 0)
    (hx : x ≠ 0) :
    x*(x-a)*(x-3*a)-s*(3*x-4*a) = 0 := by
  have h : (x+2*a)*(x*(x-a)*(x-a) - (k-s)*x - k*(x-a)) +
      (2*x-a)*(2*(k-s)*x+2*a*a*x+2*a*k-2*a*x*x-k*x) =
      x*(x*(x-a)*(x-3*a)-s*(3*x-4*a)) := by grind
  rw [hp, hm] at h
  simp at h
  have hz : x*(x*(x-a)*(x-3*a)-s*(3*x-4*a)) = 0 := by omega
  exact (Int.mul_eq_zero.mp hz).resolve_left hx

-- Negative integers cannot satisfy the eliminated cubic.
theorem negative_exclusion (a z : Int) (ha : 1 <= a) (hz : 2 <= z) :
    (-z)*(-z-a)*(-z-3*a)-(a+1)*(3*(-z)-4*a) < 0 := by
  have hu : 0 <= z-2 := by omega
  have hv : 0 <= a-1 := by omega
  have h1 : 0 <= (z-2)*(z-2) := Int.mul_nonneg hu hu
  have h2 : 0 <= (z-2)*(z-2)*(z-2) := Int.mul_nonneg h1 hu
  have h3 : 0 <= a*(z-2) := Int.mul_nonneg (by omega) hu
  have h4 : 0 <= a*(z-2)*(z-2) := Int.mul_nonneg h3 hu
  have h5 : 0 <= a*a*(z-2) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) hu
  have h6 : 0 <= a*a := Int.mul_nonneg (by omega) (by omega)
  have he : -((-z)*(-z-a)*(-z-3*a)-(a+1)*(3*(-z)-4*a)) =
      (z-2)*(z-2)*(z-2)+6*(z-2)*(z-2)+4*a*(z-2)*(z-2)+
      9*(z-2)+13*a*(z-2)+3*a*a*(z-2)+2*a*a+6*a+2 := by grind
  have h7 : 0 <= 6*(z-2)*(z-2) := by grind
  have h8 : 0 <= 4*a*(z-2)*(z-2) := by grind
  have h9 : 0 <= 13*a*(z-2) := by grind
  have h10 : 0 <= 3*a*a*(z-2) := by grind
  have h11 : 0 <= 2*a*a := by grind
  omega

-- The positive-root interval endpoints.
theorem endpoint_one (a : Int) :
    (3*a+1)*(2*a+1)*1-(a+1)*(3*(3*a+1)-4*a) = a*a-3*a-2 := by grind

theorem endpoint_two (a : Int) :
    (3*a+2)*(2*a+2)*2-(a+1)*(3*(3*a+2)-4*a) = (a+1)*(7*a+2) := by grind

theorem neg_one (a : Int) :
    (-1)*(-1-a)*(-1-3*a)-(a+1)*(3*(-1)-4*a) = (a+1)*(a+2) := by grind

theorem near_positive (a x : Int) (ha : 1 <= a) (hx : 2*a < x)
    (hx3 : x <= 3*a) :
    x*(x-a)*(x-3*a)-(a+1)*(3*x-4*a) < 0 := by
  have h1 : 0 <= x*(x-a) := Int.mul_nonneg (by omega) (by omega)
  have h2 : x*(x-a)*(x-3*a) <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos h1 (by omega)
  have h3 : 0 < (a+1)*(3*x-4*a) := Int.mul_pos (by omega) (by omega)
  omega

theorem endpoint_one_nonzero (a : Int) (ha : 1 <= a) : a*a-3*a-2 ≠ 0 := by
  by_cases hh : a < 4
  · have hc : a=1 ∨ a=2 ∨ a=3 := by omega
    rcases hc with rfl | rfl | rfl <;> decide
  · have h1 : 0 <= (a-4)*(a+1) := Int.mul_nonneg (by omega) (by omega)
    have he : a*a-3*a-2 = (a-4)*(a+1)+2 := by grind
    omega

theorem far_positive (a j : Int) (ha : 1 <= a) (hj : 2 <= j) :
    0 < (3*a+j)*(2*a+j)*j-(a+1)*(3*(3*a+j)-4*a) := by
  have ha0 : 0 <= a-1 := by omega
  have hj0 : 0 <= j-2 := by omega
  have h1 : 0 <= (a-1)*(6*a+3) := Int.mul_nonneg ha0 (by omega)
  have h2 : 0 <= 6*a*a-3*a-3 := by
    have he : 6*a*a-3*a-3=(a-1)*(6*a+3) := by grind
    omega
  have h3 : 0 <= j*j := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0 <= 5*a*(j+2) := Int.mul_nonneg (by omega) (by omega)
  have h5 : 0 <= (j-2)*(j*j+2*j+4+5*a*(j+2)+6*a*a-3*a-3) :=
    Int.mul_nonneg hj0 (by omega)
  have h6 : 0 < (a+1)*(7*a+2) := Int.mul_pos (by omega) (by omega)
  have he : (3*a+j)*(2*a+j)*j-(a+1)*(3*(3*a+j)-4*a) =
      (a+1)*(7*a+2)+(j-2)*(j*j+2*j+4+5*a*(j+2)+6*a*a-3*a-3) := by grind
  omega

theorem no_integer_moment_root (a x : Int) (ha : 1 <= a)
    (hx : x < 0 ∨ 2*a < x) :
    x*(x-a)*(x-3*a)-(a+1)*(3*x-4*a) ≠ 0 := by
  rcases hx with hn | hp
  · by_cases h : x = -1
    · subst x
      rw [neg_one]
      have hh : 0 < (a+1)*(a+2) := Int.mul_pos (by omega) (by omega)
      omega
    · have h2 := negative_exclusion a (-x) ha (by omega)
      have he : -(-x)=x := by omega
      rw [he] at h2
      omega
  · by_cases h : x <= 3*a
    · have h2 := near_positive a x ha hp h
      omega
    · by_cases h1 : x=3*a+1
      · rw [h1]
        have e1 : 3*a+1-a=2*a+1 := by omega
        have e2 : 3*a+1-3*a=1 := by omega
        rw [e1,e2,endpoint_one]
        exact endpoint_one_nonzero a ha
      · have h2 := far_positive a (x-3*a) ha (by omega)
        have e1 : 3*a+(x-3*a)=x := by omega
        have e2 : 2*a+(x-3*a)=x-a := by omega
        rw [e1,e2] at h2
        omega

-- The finite divisor bound for an integral middle eigenvalue.
theorem divisor_identity (a s y : Int) :
    8*y*(y*y+a*y-s) = (2*y+a-a)*((2*y+a)*(2*y+a)-a*a-4*s) := by grind

theorem divisor_constant (a s y B : Int)
    (h : B*(2*y+a) = y*(y*y+a*y-s)) :
    (2*y+a) ∣ a*(a*a+4*s) := by
  refine ⟨8*B - ((2*y+a)*(2*y+a)-a*(2*y+a)-a*a-4*s), ?_⟩
  grind

#print axioms eliminate_cubic
#print axioms negative_exclusion
#print axioms endpoint_one
#print axioms endpoint_two
#print axioms no_integer_moment_root
#print axioms divisor_identity
#print axioms divisor_constant
end MooreSpectrum17
