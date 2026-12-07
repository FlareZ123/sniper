import Std

/-! Arithmetic for rank-one affine projection components with point tails.
Geometry and the half-field moment lemma are in the manuscript. -/
namespace PointTail13

theorem few_maxima (q n X m : Int) (hn : n ≤ q)
    (hX : q ≤ X) (hm : n*q+(q-n)*X ≤ m) : q*q ≤ m := by
  have h := Int.mul_le_mul_of_nonneg_left hX (show 0 ≤ q-n by omega)
  have he : n*q+(q-n)*q=q*q := by grind
  omega

theorem few_uniform_maxima (q n s X m : Int)
    (hq : 2 ≤ q) (hn : n ≤ q) (hs : 1 ≤ s)
    (hX : q ≤ X) (hm : n*q+(s*(q-n+1)-1)*X ≤ m) :
    q*q+q*(s-1) ≤ m := by
  have ha := Int.mul_le_mul_of_nonneg_left (show 1 ≤ q-n+1 by omega) (show 0 ≤ s by omega)
  simp at ha
  have hb := Int.mul_le_mul_of_nonneg_left hX (show 0 ≤ s*(q-n+1)-1 by omega)
  have hc := Int.mul_nonneg (show 0 ≤ q*(s-1) by exact Int.mul_nonneg (by omega) (by omega)) (show 0 ≤ q-n by omega)
  have he : n*q+(s*(q-n+1)-1)*q = q*q+q*(s-1)+q*(s-1)*(q-n) := by grind
  omega

theorem uniform_volume_budget (q s S d m a : Int)
    (hq : 2 ≤ q) (hs : 1 ≤ s) (hd : a ≤ 2*d)
    (hN : q*(q+1)*s ≤ 2*(s*S+d)) (hm : m=S+q*d) :
    q*(q+1)*s+(s*q-1)*a ≤ 2*s*m := by
  have hsq := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ q by omega)
  simp at hsq
  rw [Int.mul_comm q s] at hsq
  have h := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ s*q-1 by omega)
  have he : 2*s*m = 2*(s*S+d)+(s*q-1)*(2*d) := by rw [hm]; grind
  omega

theorem many_uniform_maxima (q s S d m : Int)
    (hq : 2 ≤ q) (hs : 1 ≤ s) (hd : q ≤ 2*d)
    (hN : q*(q+1)*s ≤ 2*(s*S+d)) (hm : m=S+q*d) : q*q ≤ m := by
  have h := uniform_volume_budget q s S d m q hq hs hd hN hm
  have hsq := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ q by omega)
  simp at hsq
  rw [Int.mul_comm q s] at hsq
  have hf : q*(q+1)*s+(s*q-1)*q=2*s*(q*q)+s*q-q := by grind
  have hg : (2*s)*(q*q) ≤ (2*s)*m := by omega
  exact Int.le_of_mul_le_mul_left hg (by omega)

-- If the scaled lower bound misses an integer target by less than one
-- scaling unit, integrality closes the gap.
theorem integer_rounding (s m T e : Int) (hs : 1 ≤ s) (he : e < 2*s)
    (h : 2*s*T-e ≤ 2*s*m) : T ≤ m := by
  apply Int.le_of_not_gt
  intro hn
  have hlt : m ≤ T-1 := by omega
  have hc := Int.mul_le_mul_of_nonneg_left hlt (show 0 ≤ 2*s by omega)
  have hx : (2*s)*(T-1)=2*s*T-2*s := by grind
  omega

theorem many_uniform_maxima_even (q s S d m t : Int)
    (hq : 2 ≤ q) (hs : q ≤ s) (ht : q = 2*t) (hd : q ≤ 2*d)
    (hN : q*(q+1)*s ≤ 2*(s*S+d)) (hm : m=S+q*d) :
    q*q+t ≤ m := by
  have h := uniform_volume_budget q s S d m q hq (by omega) hd hN hm
  have he : q*(q+1)*s+(s*q-1)*q=2*s*(q*q+t)-q := by grind
  rw [he] at h
  exact integer_rounding s m (q*q+t) q (by omega) (by omega) h

theorem many_uniform_maxima_odd (q s S d m : Int)
    (hq : 3 ≤ q) (hs : q ≤ s) (hd : q+1 ≤ 2*d)
    (hN : q*(q+1)*s ≤ 2*(s*S+d)) (hm : m=S+q*d) :
    q*q+q ≤ m := by
  have h := uniform_volume_budget q s S d m (q+1) (by omega) (by omega) hd hN hm
  have he : q*(q+1)*s+(s*q-1)*(q+1)=2*s*(q*q+q)-(q+1) := by grind
  rw [he] at h
  exact integer_rounding s m (q*q+q) (q+1) (by omega) (by omega) h

theorem light_large_maximal (q a U s m : Int)
    (hq : 2 ≤ q) (hs : q ≤ s) (ha : 2*a ≤ q) (hU : q*q ≤ 2*U)
    (h : s*(q*q-(q-1)*a) + (s-1)*U ≤ s*m) : q*q ≤ m := by
  have hs' : 1 ≤ s := by omega
  have hq' := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ q by omega)
  have h1 := Int.mul_le_mul_of_nonneg_left hU (show 0 ≤ s-1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ s*(q-1) by exact Int.mul_nonneg (by omega) (by omega))
  have h3 : (s-1)*(q*q)-s*(q-1)*q=q*(s-q) := by grind
  have h4 : 0 ≤ q*(s-q) := Int.mul_nonneg (by omega) (by omega)
  have h5 : 2*(s*(q*q-(q-1)*a)+(s-1)*U)-2*s*(q*q) =
      (s-1)*(2*U)-s*(q-1)*(2*a) := by grind
  have h1a : (s-1)*(q*q) ≤ (s-1)*(2*U) := h1
  have h2a : s*(q-1)*(2*a) ≤ s*(q-1)*q := h2
  have hh : 2*(s*m)=2*s*m := by grind
  have h6 : 2*s*(q*q) ≤ 2*s*m := by omega
  exact Int.le_of_mul_le_mul_left h6 (by omega)

#print axioms few_maxima
#print axioms few_uniform_maxima
#print axioms uniform_volume_budget
#print axioms many_uniform_maxima
#print axioms integer_rounding
#print axioms many_uniform_maxima_even
#print axioms many_uniform_maxima_odd
#print axioms light_large_maximal
end PointTail13
