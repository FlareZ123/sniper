import Std

namespace GradedWilf95

-- All arithmetic is over integers. The layer at degree s in dimension d
-- has size choose(s+d-1,d-1); the manuscript clears the denominators.
def twiceE3 (a b : Int) : Int := (a+1)*(a+2)+(b+1)*(b+2)

theorem square_nonneg (z : Int) : 0<=z*z := by
  by_cases h : 0<=z
  · exact Int.mul_nonneg h h
  · have hn : 0<= -z := by omega
    have hp := Int.mul_nonneg hn hn
    grind

theorem mul_mono_nonneg (a b c d : Int) (ha : 0<=a) (hab : a<=b)
    (hc : 0<=c) (hcd : c<=d) : a*c<=b*d := by
  have h1 := Int.mul_le_mul_of_nonneg_right hab hc
  have h2 := Int.mul_le_mul_of_nonneg_left hcd (show 0<=b by omega)
  omega

theorem three_small_q (a b F : Int) (ha : 2<=a) (hb : a+1<=b)
    (hF : 0<=F) (hcap : F<=2*a-1) :
    2*(F+1)*(F+2)*(F+3)<=twiceE3 a b*(a+1)*(a+2) := by
  have h1 := mul_mono_nonneg (F+1) (2*a) (F+2) (2*a+1) (by omega) (by omega) (by omega) (by omega)
  have h2 := mul_mono_nonneg ((F+1)*(F+2)) ((2*a)*(2*a+1)) (F+3) (2*a+2)
    (Int.mul_nonneg (by omega) (by omega)) h1 (by omega) (by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left h2 (by decide : (0:Int)<=2)
  have h4 := mul_mono_nonneg (a+2) (b+1) (a+3) (b+2) (by omega) (by omega) (by omega) (by omega)
  have h5 : 2*(a+2)*(a+2)<=twiceE3 a b := by unfold twiceE3; grind
  have hsquare : 0<=(a-2)*(a-2) := square_nonneg _
  have h6 : 16*a<=2*(a+2)*(a+2) := by grind
  have h7 := Int.mul_le_mul_of_nonneg_right (show 16*a<=twiceE3 a b by omega)
    (Int.mul_nonneg (show 0<=a+1 by omega) (show 0<=a+2 by omega))
  have h8 : 2*(2*a)*(2*a+1)*(2*a+2)<=16*a*((a+1)*(a+2)) := by
    have hp := Int.mul_nonneg (show 0<=24*a by omega) (show 0<=a+1 by omega)
    grind
  grind

theorem three_large_q (a b F s : Int) (ha : 2<=a) (hb : a+1<=b)
    (hs : 2*a<=s) (hFs : s<=F) (hcap : F<=s+a-1)
    (hfrob : F<=(a-1)*b-a) :
    2*(F+1)*(F+2)*(F+3)<=twiceE3 a b*(s+1)*(s+2) := by
  have h1 := mul_mono_nonneg (F+2) (s+1+a) (F+3) (s+2+a) (by omega) (by omega) (by omega) (by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0<=F+1 by omega)
  have h3 := mul_mono_nonneg (2*(s+a)) (3*s) (2*(2*s+3+a)) (5*s+6)
    (by omega) (by omega) (by omega) (by omega)
  have h4 : 3*s*(5*s+6)<=16*(s+1)*(s+2) := by
    have hsq : 0<=s*s := square_nonneg _
    grind
  have h5 : (s+a)*(2*s+3+a)<=4*(s+1)*(s+2) := by grind
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (show 0<=a by omega)
  have h7 := Int.mul_le_mul_of_nonneg_right (show F+1<=s+a by omega)
    (Int.mul_nonneg (show 0<=a by omega) (show 0<=2*s+3+a by omega))
  have h8 : (F+1)*(s+1+a)*(s+2+a)<=(F+1+4*a)*(s+1)*(s+2) := by grind
  have h9 : 2*(F+1+4*a)<=twiceE3 a b := by
    have hsq : 0<=(a-b)*(a-b) := square_nonneg _
    unfold twiceE3
    grind
  have h10 := Int.mul_le_mul_of_nonneg_right h9
    (Int.mul_nonneg (show 0<=s+1 by omega) (show 0<=s+2 by omega))
  grind

-- Dimension induction: ratio of successive embedding dimensions dominates
-- the ratio of successive one-layer requirements.
theorem ratio_step (a s F d : Int) (ha : 0<=a) (hs : 0<=s) (hd : 0<=d)
    (hcap : F+1<=s+a) : d*(F+d+1)<=(a+d)*(s+d) := by
  have h1 := Int.mul_nonneg ha hs
  have h2 := Int.mul_nonneg hd (show 0<=a+s-F-1 by omega)
  grind

-- In dimension two, the first q+1 multiples of the multiplicity contribute
-- (q+1)(aq+2)/2 non-gaps. The worst F is a(q+1)-1.
theorem two_four_gen (a q : Int) (ha : 0<=a) (hq : 1<=q) :
    2*a*(a*(q+1)+1)<=4*a*(a*q+2) := by
  have h1 := Int.mul_nonneg ha (show 0<=q-1 by omega)
  have h2 := Int.mul_nonneg (show 0<=2*a by omega) (show 0<=a*(q-1)+3 by omega)
  grind

theorem two_three_gen_large_q (a q : Int) (ha : 0<=a) (hq : 2<=q) :
    2*a*(a*(q+1)+1)<=3*a*(a*q+2) := by
  have h1 := Int.mul_nonneg ha (show 0<=q-2 by omega)
  have h2 := Int.mul_nonneg ha (show 0<=a*(q-2)+4 by omega)
  grind

theorem two_three_gen_small_q (a : Int) (ha : 0<=a) (hsmall : a<=6) :
    2*a*(a*2+1)<=(3*a+6)*(a+2) := by
  have h1 := two_four_gen a 1 ha (by decide)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 4*a<=3*a+6 by omega) (show 0<=a+2 by omega)
  grind

-- Symmetric numerical grading has (F+1)/2 distinct non-gap degrees.
-- The sum of their layer sizes is at least r(r+1)/2.
theorem symmetric_two (r : Int) (hr : 0<=r) :
    (2*r)*(2*r+1)<=8*(r*(r+1))/2 := by
  have h1 : 8*(r*(r+1))/2=4*(r*(r+1)) := by
    have he : 8*(r*(r+1))=2*(4*(r*(r+1))) := by grind
    rw [he]; omega
  grind

end GradedWilf95

#print axioms GradedWilf95.three_small_q
#print axioms GradedWilf95.three_large_q
#print axioms GradedWilf95.ratio_step
#print axioms GradedWilf95.two_four_gen
#print axioms GradedWilf95.two_three_gen_large_q
#print axioms GradedWilf95.two_three_gen_small_q
#print axioms GradedWilf95.symmetric_two
