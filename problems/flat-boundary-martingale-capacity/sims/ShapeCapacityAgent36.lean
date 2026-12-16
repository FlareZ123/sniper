import Std

namespace ShapeCapacityAgent36

theorem transfer_step (I J G B L e : Rat) (he : 0 ≤ e)
    (hI : I ≤ J + e * G) (hJ : J ≤ L * B) (hG : G ≤ B) :
    I ≤ (L+e)*B := by
  have hm := Rat.mul_le_mul_of_nonneg_left hG he
  grind

theorem radial_loss (a s : Rat) (ha : 0 ≤ a) (hs : 0 < s)
    (h : s*(1+a)=1) : 1-s*s ≤ 2*a := by
  have hsa : 0 ≤ s*a := Rat.mul_nonneg (Rat.le_of_lt hs) ha
  have hs1 : s ≤ 1 := by grind
  have h1 : s*a ≤ a := by
    have := Rat.mul_le_mul_of_nonneg_right hs1 ha
    grind
  have h2 : (1-s)*s ≤ 1-s := by
    have := Rat.mul_le_mul_of_nonneg_left hs1 (by grind : 0 ≤ 1-s)
    grind
  grind

theorem small_loss (x : Rat) (hx : 0 ≤ x) (h : x ≤ 2/7) :
    x ≤ (7/5*x)*(1-x) := by
  have h0 : 5/7 ≤ 1-x := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left h0 (by grind : 0 ≤ 7/5*x)
  grind

theorem final_lipschitz (a D capA capB excess : Rat)
    (ha : 0 ≤ a) (hD : 0 ≤ D)
    (h1 : capB ≤ capA + excess + 4*D*a)
    (h2 : excess ≤ 14/5*D*a) : capB-capA ≤ 7*D*a := by
  have hDa : 0 ≤ D*a := Rat.mul_nonneg hD ha
  grind

theorem affine_overshoot (V a S q q0 tau d G gamma : Rat)
    (hV : 0 ≤ V)
    (h : q = q0+tau) (h0 : q0*d ≤ a*S) :
    V*q*d-gamma*G ≤ V*a*S + V*tau*d-gamma*G := by
  subst q
  have hh := Rat.mul_le_mul_of_nonneg_left h0 hV
  have hh' : V*q0*d ≤ V*a*S := by simpa [Rat.mul_assoc] using hh
  grind

theorem quadratic_penalty (b c tau : Rat) :
    4*c*(b*tau-c*tau*tau) ≤ b*b := by
  have h : 0 ≤ (b-2*c*tau)*(b-2*c*tau) := by
    by_cases h : 0 ≤ b-2*c*tau
    · exact Rat.mul_nonneg h h
    · have h' : b-2*c*tau ≤ 0 := by grind
      have hn : 0 ≤ -(b-2*c*tau) := by grind
      have hn2 := Rat.mul_nonneg hn hn
      grind
  grind

theorem quotient_second (n m v p : Rat) :
    v-p+((n-1)*m)*((n-1)*m)-(n*m)*((n-1)*m)
      = v-p-(n-1)*m*m := by
  grind

theorem centroid_second (n m u1 u2 v1 grad2 : Rat) :
    (n*v1+n*n/2*u2-n*n*m*u1)
      -(n*v1+n*(n-1)/2*u2+grad2/2-n*(n-1)*m*u1)
      = (n*(u2-2*m*u1)-grad2)/2 := by
  grind

theorem harmonic_weight_product (n l : Rat) (hn : 0 ≤ n) (hl : 2 ≤ l) :
    ((l-1)*(l+n-1)-n/3)*(l*(l+n)-n/3)
      ≥ ((l-1)*(l+n))*((l-1)*(l+n)) := by
  have hln : 0 ≤ l+n-1 := by grind
  have hX1 := Rat.mul_le_mul_of_nonneg_right hl hln
  have hX : 2*(n+1) ≤ l*(l+n-1) := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hX (by grind : 0 ≤ n/3)
  have h2 : 0 ≤ n*n := Rat.mul_nonneg hn hn
  grind

#print axioms transfer_step
#print axioms radial_loss
#print axioms small_loss
#print axioms final_lipschitz
#print axioms affine_overshoot
#print axioms quadratic_penalty
#print axioms quotient_second
#print axioms centroid_second
#print axioms harmonic_weight_product

end ShapeCapacityAgent36
