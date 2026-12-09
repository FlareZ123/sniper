import Std
/-! Rational algebra for the degree-ordered scheduling proof of the
modified Randic bound on arbitrary connected claw-free graphs.
The graph suppression, measurable scheduling and sharpness argument
are proved separately in the manuscript. -/
namespace ModifiedRandic36
set_option maxHeartbeats 1500000

def g (p : Rat) : Rat := p^2/(1-2*p)

private theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hn : 0 ≤ -x := by grind
    have hh : 0 ≤ (-x)^2 := Rat.pow_nonneg hn
    grind

private theorem div_nn (a b : Rat) (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a/b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem lowerCoeff (p : Rat) (_hp : 0 ≤ p) (h : p ≤ 1/5) :
    (1/6+p)*g p ≤ 11/18*p^2 := by
  have hd : 0 < 1-2*p := by grind
  have h0 : (1/6+p) ≤ (11/18)*(1-2*p) := by grind
  unfold g
  have hx := Rat.mul_le_mul_of_nonneg_right h0 (div_nn (p^2) (1-2*p) (sq_nonneg p) hd)
  have he : (11/18)*(1-2*p)*(p^2/(1-2*p)) = (11/18)*p^2 := by grind
  rw [he] at hx
  exact hx

theorem upperCoeff (p : Rat) (hp : 0 ≤ p) (h : p ≤ 1/5) :
    (11/6-p)*g p ≥ 11/6*p^2 := by
  have hd : 0 < 1-2*p := by grind
  have h0 : (11/6)*(1-2*p) ≤ 11/6-p := by grind
  unfold g
  have hx := Rat.mul_le_mul_of_nonneg_right h0 (div_nn (p^2) (1-2*p) (sq_nonneg p) hd)
  have he : (11/6)*(1-2*p)*(p^2/(1-2*p)) = (11/6)*p^2 := by grind
  rw [he] at hx
  exact hx

theorem quadratic_min (p q : Rat) :
    (p-q)^2+(11/6)*q^2 = (11/17)*p^2+(17/6)*(q-6*p/17)^2 := by grind

theorem NN (p q : Rat) (hp : 0 < p) (hq : 0 ≤ q) (hqp : q ≤ p) (h : p ≤ 1/5) :
    g p-g q < (p-q)^2+(5/6-p)*g p+(5/6-q)*g q := by
  have hl := lowerCoeff p (Rat.le_of_lt hp) h
  have hu := upperCoeff q hq (by grind)
  have he := quadratic_min p q
  have hs : 0 ≤ (q-6*p/17)^2 := sq_nonneg _
  have hs2 : 0 < p^2 := Rat.pow_pos hp
  grind

theorem TN (p : Rat) (hp : 0 ≤ p) (h : p ≤ 1/5) :
    1/12-g p < -(1/3-p)*p+1/9+(5/6-p)*g p := by
  have hu := upperCoeff p hp h
  have he : 1/36-p/3+17*p^2/6 = 11/612+(17/6)*(p-1/17)^2 := by grind
  have hs : 0 ≤ (p-1/17)^2 := sq_nonneg _
  grind

theorem NS_adjacent (s : Rat) (hs : 4 ≤ s) :
    1/(s*(s-1)*(s+1)) < (5/6-1/(s+1))/((s-1)*(s+1)) := by
  have hp : 0 < s := by grind
  have hp1 : 0 < s+1 := by grind
  have h0 : 0 < (s-1)*(s+1) := Rat.mul_pos (by grind) hp1
  have h1 : 1/s ≤ 1/4 := by
    apply Rat.le_of_mul_le_mul_right (c := s) _ hp
    grind
  have h2 : 1/(s+1) ≤ 1/5 := by
    apply Rat.le_of_mul_le_mul_right (c := s+1) _ hp1
    grind
  have h3 : 1/s < 5/6-1/(s+1) := by grind
  have hm := Rat.mul_lt_mul_of_pos_right h3 (show 0 < 1/((s-1)*(s+1)) by rw [Rat.div_def]; exact Rat.mul_pos (by decide) (Rat.inv_pos.mpr h0))
  have hl : (1/s)*(1/((s-1)*(s+1)))=1/(s*(s-1)*(s+1)) := by grind
  have hr : (5/6-1/(s+1))*(1/((s-1)*(s+1)))=(5/6-1/(s+1))/((s-1)*(s+1)) := by grind
  rw [hl,hr] at hm
  exact hm

theorem S_nonnegative (p : Rat) (hp : 0 ≤ p) (h : p ≤ 1/3) :
    0 ≤ p/6-p^2/2 := by
  have hm := Rat.mul_nonneg hp (show 0 ≤ 1/6-p/2 by grind)
  grind

theorem N_positive (p : Rat) (hp : 0 < p) (h : p ≤ 1/5) :
    0 < 5*p/6-p^2 := by
  have hm := Rat.mul_pos hp (show 0 < 5/6-p by grind)
  grind

theorem suppression_gap (d : Rat) (hd : 0 < d) (h : d ≤ 4) :
    1/d > 2/9 := by
  have h1 : 1/d ≥ 1/4 := by
    apply Rat.le_of_mul_le_mul_right (c := d) _ hd
    grind
  grind

theorem base_identity (m l e t : Rat) :
    (2/3)*m-(2/9)*(2*m-l-2*e-t)=2*(m+l+e)/9+2*e/9+2*t/9 := by grind

theorem square_completion (z f c k : Rat) (hk : 0 < k) :
    z^2/(2*k)+c- (c-k*f^2/2)+f*z = (z+k*f)^2/(2*k) := by grind

#print axioms lowerCoeff
#print axioms upperCoeff
#print axioms quadratic_min
#print axioms NN
#print axioms TN
#print axioms NS_adjacent
#print axioms S_nonnegative
#print axioms N_positive
#print axioms suppression_gap
#print axioms base_identity
#print axioms square_completion
end ModifiedRandic36
