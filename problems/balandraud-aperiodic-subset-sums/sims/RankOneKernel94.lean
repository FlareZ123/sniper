import Std
namespace RankOneKernel94

def F (m : Int) : Int := 1 + (m+1)*(m+1)/4

private theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Int.mul_nonneg hx hx
  · have h : 0 <= -x := by omega
    have hp := Int.mul_nonneg h h
    grind

private theorem sq_mono (x y : Int) (hx : 0 <= x) (hxy : x <= y) :
    x*x <= y*y := by
  have hp := Int.mul_nonneg (show 0 <= y-x by omega) (show 0 <= y+x by omega)
  grind

private theorem sq_strict (x y : Int) (hx : 0 <= x) (hxy : x < y) :
    x*x < y*y := by
  have hp := Int.mul_pos (show 0 < y-x by omega) (show 0 < y+x by omega)
  grind

theorem F_bounds (m : Int) : m*m+2*m+4 <= 4*F m ∧ 4*F m <= m*m+2*m+5 := by
  unfold F
  let k := m/2
  have hk : m=2*k ∨ m=2*k+1 := by omega
  rcases hk with h|h
  · have e : (m+1)*(m+1)=4*(k*k+k)+1 := by rw [h]; grind
    have e2 : m*m+2*m=4*(k*k+k) := by rw [h]; grind
    omega
  · have e : (m+1)*(m+1)=4*(k*k+2*k+1) := by rw [h]; grind
    have e2 : m*m+2*m=4*(k*k+2*k+1)-1 := by rw [h]; grind
    omega

private theorem origin_small (a h m : Int) (hm : 4096 <= m) (hh : h <= m)
    (_ha : 0 <= a) (hf : F a < h) : 8*a <= m := by
  have hs : (a+1)*(a+1) < 4*h := by unfold F at hf; omega
  by_cases hn : 8*a <= m
  · exact hn
  · have hs2 := sq_strict m (8*(a+1)) (by omega) (by omega)
    have he : (8*(a+1))*(8*(a+1)) = 64*((a+1)*(a+1)) := by grind
    have hm2 := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= m by omega)
    have he2 : (m-4096)*m = m*m-4096*m := by grind
    omega

/-- The order-two quotient obstruction for an antisymmetric subcollection. -/
theorem small_span_impossible (s n : Int) (hs : 15 <= s) (hn : n <= 4*s+4) :
    n <= F s := by
  have h := (F_bounds s).1
  have hp := Int.mul_nonneg (show 0 <= s-15 by omega) (show 0 <= s+1 by omega)
  grind

/-- Cost-four extraction, all large lifted periods (not restricted to symmetric S). -/
theorem virtual_four_small (m h a c : Int) (hm : 4096 <= m)
    (hh : 17 <= h) (hhm : h <= m) (ha : 0 <= a) (hf : F a < h)
    (hc : m-a-4 <= c) : m*m+2*m+5 <= c*c+2*h*c+4*h := by
  have ha8 := origin_small a h m hm hhm ha hf
  have hs : (a+1)*(a+1) < 4*h := by unfold F at hf; omega
  have ha2 : 2*(a+1) <= h := by
    by_cases hn : 2*(a+1) <= h
    · exact hn
    · have hp := sq_strict h (2*(a+1)) (by omega) (by omega)
      have hsq := Int.mul_nonneg (show 0 <= h-16 by omega) (show 0 <= h by omega)
      have eq1 : (2*(a+1))*(2*(a+1))=4*((a+1)*(a+1)) := by grind
      have eq2 : (h-16)*h=h*h-16*h := by grind
      omega
  have hca : 0 <= m-a-4 := by omega
  have hc2 := sq_mono (m-a-4) c hca hc
  have hhc := Int.mul_nonneg (show 0 <= 2*h by omega) (show 0 <= c-(m-a-4) by omega)
  have he : (m-a-4)*(m-a-4)+2*h*(m-a-4)+4*h-(m*m+2*m+5)
      = 2*m*(h-a-5)+(a+4)*(a+4)-2*h*a-4*h-5 := by grind
  have hp := Int.mul_nonneg (show 0 <= 4*(h-a-5)-h by omega) (show 0 <= m by omega)
  have ha16 : 16*a <= m := by
    by_cases hn : 16*a <= m
    · exact hn
    · have hp2 := sq_strict m (16*(a+1)) (by omega) (by omega)
      have he2 : (16*(a+1))*(16*(a+1)) = 256*((a+1)*(a+1)) := by grind
      have hm2 := Int.mul_nonneg (show 0 <= m-1024 by omega) (show 0 <= m by omega)
      grind
  have hq := Int.mul_nonneg (show 0 <= m-8*a-16 by omega) (show 0 <= h by omega)
  have hpos := sq_nonneg (a+4)
  have hha := Int.mul_nonneg (show 0 <= h by omega) ha
  have hmargin : 0 <= 2*m*(h-a-5)+(a+4)*(a+4)-2*h*a-4*h-5 := by grind
  grind

private theorem scaled_square_contradiction (x y : Int) (_hx : 0 <= x) (hy : 0 <= y)
    (hxy : x*x < y*y) : x < y := by
  by_cases hn : x < y
  · exact hn
  · have hp := sq_mono y x hy (by omega)
    omega

/-- Cost four also pays whenever the lifted period has order > m. -/
theorem virtual_four_large (m q a c : Int) (hm : 4096 <= m) (hq : 2 <= q)
    (hqm : 2*q <= m+4) (ha : 0 <= a)
    (hs : q*((a+1)*(a+1)) < (m+2)*(m+2)) (hc : m-a-4 <= c) : q < c+1 := by
  have hsq := sq_nonneg (a+1)
  by_cases hq8 : 8*q <= m
  · have h34 : 4*(a+1) < 3*(m+2) := by
      have hp := Int.mul_nonneg (show 0 <= q-2 by omega) hsq
      have hy : 2*((a+1)*(a+1)) < (m+2)*(m+2) := by grind
      have hxy : (4*(a+1))*(4*(a+1)) < (3*(m+2))*(3*(m+2)) := by
        have hz := sq_nonneg (m+2)
        grind
      exact scaled_square_contradiction _ _ (by omega) (by omega) hxy
    omega
  · have hq64 : 64 <= q := by omega
    have hp := Int.mul_nonneg (show 0 <= q-64 by omega) hsq
    have hxy : (8*(a+1))*(8*(a+1)) < (m+2)*(m+2) := by grind
    have hh := scaled_square_contradiction _ _ (by omega) (by omega) hxy
    omega

/-- The small lifted-period payments, using integer rounding and one partial fibre. -/
theorem lift_three_zero (m z : Int) (h : (m-2)*(m-2)+6*(m-2)+12 <= 12*z) :
    F m <= 3*z := by
  have hF := (F_bounds m).2
  grind

theorem lift_five (m a z : Int) (hm : 4096 <= m) (ha : 0 <= a) (h2 : a <= 2)
    (h : (m-a-2)*(m-a-2)+10*(m-a-2)+20 <= 20*z) :
    F m <= 5*z+F a := by
  have hF := (F_bounds m).2
  have cases : a=0 ∨ a=1 ∨ a=2 := by omega
  rcases cases with h0|h1|h2 <;> subst a <;> simp [F] <;> grind

theorem lift_six (m a z : Int) (hm : 4096 <= m) (ha : 0 <= a) (h2 : a <= 2)
    (h : (m-a-2)*(m-a-2)+12*(m-a-2)+24 <= 24*z) :
    F m <= 6*z := by
  have hF := (F_bounds m).2
  have cases : a=0 ∨ a=1 ∨ a=2 := by omega
  rcases cases with h0|h1|h2 <;> subst a <;> grind

/-- Two common layers and one distinct remainder overcome the order-three
    exceptional origin occupancy without the old two-copy loss. -/
theorem ternary_payment (m d v y : Int) (hm : 17 <= m) (h : m-1=2*d+v)
    (hy : 2*F d+F v-5 <= y) : F m <= 3*y := by
  have hd := (F_bounds d).1
  have hv := (F_bounds v).1
  have hF := (F_bounds m).2
  have hs := sq_nonneg (d-v)
  have he : 3*(2*d*d+v*v) - (m-1)*(m-1) = 2*(d-v)*(d-v) := by grind
  grind

/-- Different choices in two common layers create an interior count even
    when a bin has one further copy in the third layer. -/
theorem interior_count (a b c n : Nat) (ha : a <= 1) (hb : b <= 1)
    (hd : a ≠ b) (hn : n = 2 ∨ n = 3) (hc : c <= n-2) :
    1 <= a+b+c ∧ a+b+c < n := by omega

#print axioms F_bounds
#print axioms small_span_impossible
#print axioms virtual_four_small
#print axioms virtual_four_large
#print axioms lift_three_zero
#print axioms lift_five
#print axioms lift_six
#print axioms ternary_payment
#print axioms interior_count
end RankOneKernel94
