import Std

namespace ThreeStepKernel32

-- Squared sum and product comparison, using only kernel-checked Int facts.
theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have hp := Int.mul_nonneg hn hn
    grind

theorem sq_mono (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ b*b := by
  have hb : 0 ≤ b := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hab ha
  have h2 := Int.mul_le_mul_of_nonneg_right hab hb
  omega

theorem amgm (a b : Int) : 4*a*b ≤ (a+b)*(a+b) := by
  have h := sq_nonneg (a-b)
  grind

def cubicA (h c : Int) : Int := (h+1)*(c+2)+h*(c+1)+c
def cubicB (h c : Int) : Int := h*(c+1)*(c+2)+c*(h+1)*(c+2)+c*(c+1)
def cubicC (c : Int) : Int := c*(c+1)*(c+2)
def cubic (h c q : Int) : Int := q*q*q+cubicA h c*q*q+cubicB h c*q+cubicC c

theorem cubic_neg_c (h c : Int) : cubic h c (-c) = -2*c*(c+1)*(h-1) := by
  unfold cubic cubicA cubicB cubicC
  grind

theorem cubic_neg_cplus1 (h c : Int) : cubic h c (-(c+1)) = (c+1)*(c+h+1) := by
  unfold cubic cubicA cubicB cubicC
  grind

theorem high_triple_disc (t : Int) (ht : 1 ≤ t) : 4*(2*t) ≤ (3*t+2)*(3*t+2) := by
  have h := sq_nonneg t
  grind

-- For x,x,y endpoint (x<y), t>=s+1; the extra AAB term is nonnegative.
theorem low_pair_disc (s t C A : Int) (hs : 0 ≤ s) (ht : s+1 ≤ t)
    (hc : 0 ≤ C) (ha : 0 ≤ A) :
    4*((s+C)*(C+1)) ≤ (A+t*(C+1)+C)*(A+t*(C+1)+C) := by
  have h1 := Int.mul_le_mul_of_nonneg_right ht (show 0 ≤ C+1 by omega)
  have h2 := Int.mul_nonneg hs hc
  have he : s+C+(C+1) ≤ A+t*(C+1)+C := by grind
  have h3 := sq_mono (s+C+(C+1)) (A+t*(C+1)+C) (by omega) he
  have h4 := amgm (s+C) (C+1)
  grind

theorem retains_max_disc (h c : Int) (hh : 2 ≤ h) (hc : 1 ≤ c) :
    4*(2*h+2)*(3*c*c) ≤ (h*(4*c+1)+4*c-1)*(h*(4*c+1)+4*c-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ h+1 by omega)
  have ha : 0 ≤ 4*c*(h+1) := by grind
  have hb : 4*c*(h+1) ≤ h*(4*c+1)+4*c-1 := by grind
  have hm := sq_mono (4*c*(h+1)) (h*(4*c+1)+4*c-1) ha hb
  have hp := Int.mul_nonneg (sq_nonneg c) (Int.mul_nonneg (show 0 ≤ h+1 by omega) (show 0 ≤ 2*h-1 by omega))
  grind

theorem distinct_pairs_disc (h R e : Int) (hh : 2 ≤ h) (hR : 1 ≤ R) (he : 1 ≤ e) :
    4*e*(2*R+3*e) ≤ (e*(4*h+2*R+4)-1)*(e*(4*h+2*R+4)-1) := by
  have hm1 := Int.mul_le_mul_of_nonneg_left (show 2*R+11 ≤ 4*h+2*R+3 by omega) (show 0 ≤ e by omega)
  have ha := Int.mul_nonneg (show 0 ≤ e by omega) (show 0 ≤ 2*R+11 by omega)
  have hb : e*(2*R+11) ≤ e*(4*h+2*R+4)-1 := by grind
  have hm := sq_mono (e*(2*R+11)) (e*(4*h+2*R+4)-1) ha hb
  have hR0 := Int.mul_nonneg (show 0 ≤ R by omega) (show 0 ≤ e-1 by omega)
  have hterm : 0 ≤ 4*R*R+36*R+109 := by
    have hsq := sq_nonneg R
    grind
  have hp := Int.mul_nonneg (sq_nonneg e) hterm
  have hp2 := Int.mul_nonneg (show 0 ≤ e by omega) hR0
  grind

theorem equal_pairs_disc (h R d : Int) (hh : 2 ≤ h) (hR : 1 ≤ R) (hd : 1 ≤ d) :
    4*(d+2)*(R+d+1) ≤ ((d+2)*(2*h+R+1)+(d+1))*((d+2)*(2*h+R+1)+(d+1)) := by
  have hm1 := Int.mul_le_mul_of_nonneg_left (show R+5 ≤ 2*h+R+1 by omega) (show 0 ≤ d+2 by omega)
  have ha := Int.mul_nonneg (show 0 ≤ d+2 by omega) (show 0 ≤ R+5 by omega)
  have hb : (d+2)*(R+5) ≤ (d+2)*(2*h+R+1)+(d+1) := by omega
  have hm := sq_mono ((d+2)*(R+5)) ((d+2)*(2*h+R+1)+(d+1)) ha hb
  have h1 := Int.mul_nonneg (show 0 ≤ d by omega) (show 0 ≤ R by omega)
  have h2 := sq_nonneg R
  have h3 := Int.mul_nonneg (show 0 ≤ d by omega) h2
  have h4 : 0 ≤ d*R*R+10*d*R+21*d+2*R*R+16*R+46 := by grind
  have hp := Int.mul_nonneg (show 0 ≤ d+2 by omega) h4
  grind

theorem three_step_rayleigh_counterexample : (-12 : Int)*3-(-6)*3 = -18 := by decide

#print axioms cubic_neg_c
#print axioms cubic_neg_cplus1
#print axioms high_triple_disc
#print axioms low_pair_disc
#print axioms retains_max_disc
#print axioms distinct_pairs_disc
#print axioms equal_pairs_disc
#print axioms three_step_rayleigh_counterexample

end ThreeStepKernel32
