import Std

/-! Rational checks for the unrestricted local stability theorem around
A16's D4-symmetric optimizer. The analytic slope charts, kink expansion,
Sobolev and Fourier inequalities are proved in the manuscript. -/
namespace ChordLocal38

theorem kink_margin :
    (7 : Rat)*(1/2+(1/5)/(112/25)) < 4 := by grind

theorem P_bounds (k t : Rat) (hkl : 112/25 < k) (hku : k < 449/100)
    (htl : 97/500 < t) (htu : t < 1/5) :
    22*t < k ∧ k < 24*t := by grind

theorem S_lower_numerator (k t : Rat) (hkl : 112/25 < k)
    (htl : 0 < t) (htu : t < 1/5) : 52*t*t < k*(k-4) := by
  have hk : 0 ≤ k-112/25 := by grind
  have hb : 0 ≤ k+112/25-4 := by grind
  have h1 := Rat.mul_nonneg hk hb
  have ht : 0 ≤ 1/5-t := by grind
  have ht2 : 0 ≤ 1/5+t := by grind
  have h2 := Rat.mul_nonneg ht ht2
  grind

theorem beta_bounds (P : Rat) (hP : 22 < P) (hU : P < 24) :
    0 < P/2-8 ∧ P/2-8 < 4 := by grind

theorem determinant_margin (P S b : Rat) (hP : 22 < P) (hS : 12 < S)
    (hb : 0 < b) (hB : b < 4) :
    0 < P-b ∧ 0 < S-b ∧ P*S < 2*(P-b)*(S-b) := by
  have hp : 0 < P-b := by grind
  have hs : 0 < S-b := by grind
  have hp' : 0 < (P-b)*11-9*P := by grind
  have hs' : 0 < (S-b)*3-2*S := by grind
  have h1 := Rat.mul_pos hp' (show 0 < S-b from hs)
  have h2 := Rat.mul_pos hs' (show 0 < P from by grind)
  have h3 := Rat.mul_pos (show 0 < P from by grind) (show 0 < S from by grind)
  grind

theorem network_square (P S b x y z : Rat) (h : P+S-b ≠ 0) :
    (P+S-b)*(b*z*z-P*(z-x)^2-S*(y-z)^2)
      = (P*x+S*y)^2-(P+S-b)*(P*x*x+S*y*y)
        - ((P+S-b)*z-(P*x+S*y))^2 := by grind

theorem cycle_zero_mean (a b c d : Rat) (h : a+b+c+d=0) :
    (a+b)^2+(b+c)^2+(c+d)^2+(d+a)^2
      = 2*(a*a+b*b+c*c+d*d)-2*(a+c)^2 := by grind

theorem symmetric_margin :
    (2*(112/25)*(1-(22/7)/225)-8/(9*(97/500)) : Rat) > 4 := by grind

theorem mean_margin : (6/1000 : Rat) < (3/2)/225 := by grind
theorem fourier_margin : (22/7 : Rat)/45 < (4/15)^2 := by grind

#print axioms kink_margin
#print axioms P_bounds
#print axioms S_lower_numerator
#print axioms beta_bounds
#print axioms determinant_margin
#print axioms network_square
#print axioms cycle_zero_mean
#print axioms symmetric_margin
#print axioms mean_margin
#print axioms fourier_margin
end ChordLocal38
