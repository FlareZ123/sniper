import Std

namespace MultiBlockerMass6

-- All statements concern scalar integer cores; the ideal/cap geometry is analytic.
theorem singleMass (d r D m B h chi v : Int)
    (hd : 0 < d) (hr : 0 < r) (hg : 0 < D-r-1)
    (h1 : r*v < d*(r-m-B))
    (h2 : d*(D-r-2-h-chi) < (D-r-1)*v) :
    (m+B)*(D-r-1) < r*(1+h+chi) := by
  have t1 := Int.mul_lt_mul_of_pos_left h2 hr
  have t2 := Int.mul_lt_mul_of_pos_left h1 hg
  have t3 : d*(r*(D-r-2-h-chi)) < d*((D-r-1)*(r-m-B)) := by grind
  have t4 : r*(D-r-2-h-chi) < (D-r-1)*(r-m-B) := by
    by_cases hn : r*(D-r-2-h-chi) < (D-r-1)*(r-m-B)
    · exact hn
    · have hl := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt hn) (Int.le_of_lt hd)
      omega
  grind

theorem singleBudget (m Q D r B h chi eps E : Int)
    (hm : 1 ≤ m) (hr : 2*m ≤ r) (hD : r+2 ≤ D) (hB : 0 ≤ B)
    (he : 0 ≤ eps) (hQ : Q-eps ≤ D)
    (hb : h+chi ≤ 2*m+E-r-eps)
    (hmass : (m+B)*(D-r-1) < r*(1+h+chi)) :
    m*Q+(r-m)*eps ≤ r*(3*m+1+E-r)+m-1 := by
  have hm0 : 0 ≤ m := by omega
  have hr0 : 0 ≤ r := by omega
  have hD0 : 0 ≤ D-r-1 := by omega
  have t1 := Int.mul_le_mul_of_nonneg_left (show Q-eps-r-1 ≤ D-r-1 by omega) hm0
  have t2 := Int.mul_le_mul_of_nonneg_right (show m ≤ m+B by omega) hD0
  have t3 := Int.mul_le_mul_of_nonneg_left (show 1+h+chi ≤ 2*m+1+E-r-eps by omega) hr0
  grind

theorem squareBound (m Q r E eps : Int)
    (hm : 1 ≤ m) (hr : 2*m ≤ r) (he : 0 ≤ eps)
    (hb : m*Q+(r-m)*eps ≤ r*(3*m+1+E-r)+m-1) :
    4*m*Q ≤ (3*m+1+E)^2+4*m-4 := by
  have hn := Int.mul_nonneg (show 0 ≤ r-m by omega) he
  have hs : 0 ≤ (3*m+1+E-2*r)*(3*m+1+E-2*r) := by
    by_cases hz : 0 ≤ 3*m+1+E-2*r
    · exact Int.mul_nonneg hz hz
    · have hpos : 0 ≤ -(3*m+1+E-2*r) := by omega
      have hn := Int.mul_nonneg hpos hpos
      grind
  grind

theorem smallSingleImpossible (m Q E : Int)
    (hm : 2 ≤ m) (he : 0 ≤ E) (he2 : E ≤ 2)
    (hq : 4*m+3+E ≤ Q)
    (hb : 4*m*Q ≤ (3*m+1+E)^2+4*m-4) : False := by
  have hq' := Int.mul_le_mul_of_nonneg_left hq (show 0 ≤ 4*m by omega)
  have t : 0 ≤ (m-2)*(7*m+12) := Int.mul_nonneg (by omega) (by omega)
  have hme : 0 ≤ m*(2-E) := Int.mul_nonneg (by omega) (by omega)
  have hEs : E = 0 ∨ E = 1 ∨ E = 2 := by omega
  rcases hEs with hE|hE|hE <;> subst E <;> grind

-- A signed exponent integral and zero-drop bound remove a one-unit overrun.
theorem signedCapBound (d rho u v delta eps z A B w : Int)
    (hd : 0 < d) (hu : 0 ≤ u) (hv : 0 ≤ v) (he : 0 ≤ eps)
    (hr : rho+u < d) (hW : 0 ≤ z) (hc : A ≤ B)
    (hdelta : 0 ≤ delta) (hd1 : delta ≤ 1)
    (hrho : 0 ≤ rho) (hrho2 : rho < d)
    (hid : z = rho+delta*u-eps*v+d*(A-w)) : w ≤ B := by
  have hn := Int.mul_nonneg he hv
  have hdu := Int.mul_le_mul_of_nonneg_right hd1 hu
  by_cases hbad : w ≤ B
  · exact hbad
  · have ht := Int.mul_le_mul_of_nonneg_left (show A-w ≤ -1 by omega) (show 0 ≤ d by omega)
    grind

-- If the entire exact signed gap is available, no-drop forces a strict slope.
theorem slopeConstraint (d X Y p r u v B : Int)
    (hd : 0 < d) (hX : 0 < X) (hp : 0 < p-1) (hfit : p-1 ≤ X)
    (hv : 0 ≤ v) (hB : 0 ≤ B)
    (h0 : (p-1)*u > r*v+d*B)
    (h1 : X*u-Y*v ≤ d*B) : r*X < Y*(p-1) := by
  by_cases hbad : r*X < Y*(p-1)
  · exact hbad
  · have t0 := Int.mul_lt_mul_of_pos_left h0 hX
    have t1 := Int.mul_le_mul_of_nonneg_left (show X*u ≤ Y*v+d*B by omega) (show 0 ≤ p-1 by omega)
    have t2 := Int.mul_le_mul_of_nonneg_right (show Y*(p-1) ≤ r*X by omega) hv
    have t3 := Int.mul_le_mul_of_nonneg_right hfit (Int.mul_nonneg (show 0 ≤ d by omega) hB)
    grind

theorem incompatibleSlopes (X Y p q r s : Int)
    (hX : 0 < X) (hY : 0 < Y) (hp : 2 ≤ p) (hq : 2 ≤ q)
    (hr : 2 ≤ r) (hs : 2 ≤ s)
    (hl : r*X < Y*(p-1)) (hw : s*Y < X*(q-1))
    (hb : p+q ≤ 6) : False := by
  have hp0 : 0 < p-1 := by omega
  have hq0 : 0 < q-1 := by omega
  have hr0 : 0 < r := by omega
  have hs0 : 0 < s := by omega
  have h1 := Int.mul_lt_mul_of_pos_left hl hs0
  have h2 := Int.mul_lt_mul_of_pos_left hw hp0
  have h3 : r*s*X < X*((p-1)*(q-1)) := by grind
  have h4 : r*s < (p-1)*(q-1) := by
    by_cases hbad : r*s < (p-1)*(q-1)
    · exact hbad
    · have h5 := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt hbad) (Int.le_of_lt hX)
      grind
  have h6 := Int.mul_le_mul_of_nonneg_right hr (show 0 ≤ s by omega)
  have h7 := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ (2:Int) by omega)
  have h8 : (p-1)*(q-1) ≤ 4 := by
    have hp' : p = 2 ∨ p = 3 ∨ p = 4 := by omega
    rcases hp' with hp'|hp'|hp' <;> subst p <;> omega
  grind


-- Scaled mixed-strip mass estimate, K = min(lden*D, lnum*C).
theorem mixedUpper (d C D vF uF vell lnum lden b r K : Int)
    (hd : 0 < d) (hC : 0 ≤ C) (hD : 0 ≤ D)
    (hlen : 0 < lden) (hln : 0 ≤ lnum) (hb : 0 < b) (hr : 0 < r)
    (hvF : vF ≤ d) (hvell : vell ≤ vF)
    (hu : lnum*(vF-vell) ≤ lden*uF)
    (hv : r*vell < d*(r-b))
    (hK : 0 < K) (hK1 : K ≤ lnum*C) (hK2 : K ≤ lden*D) :
    lden*r*(D*vF-C*uF) < lden*r*D*d-K*b*d := by
  have t0 := Int.mul_le_mul_of_nonneg_left hu hC
  have t1 := Int.mul_le_mul_of_nonneg_right hK1 (show 0 ≤ vF-vell by omega)
  have t2 := Int.mul_le_mul_of_nonneg_right hvF (show 0 ≤ lden*D-K by omega)
  have hmid : lden*(D*vF-C*uF) ≤ (lden*D-K)*d+K*vell := by grind
  have t3 := Int.mul_le_mul_of_nonneg_left hmid (show 0 ≤ r by omega)
  have t4 := Int.mul_lt_mul_of_pos_left hv hK
  grind

theorem mixedCancel (d ld r D H mass K b : Int)
    (hd : 0 < d) (hld : 0 < ld) (hr : 0 < r)
    (hl : d*(D-H) ≤ mass)
    (hu : ld*r*mass < ld*r*D*d-K*b*d) : K*b < ld*r*H := by
  have t := Int.mul_le_mul_of_nonneg_left hl (Int.mul_nonneg (show 0 ≤ ld by omega) (show 0 ≤ r by omega))
  have hm : d*(K*b) < d*(ld*r*H) := by grind
  by_cases h : K*b < ld*r*H
  · exact h
  · have hh := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt h) (show 0 ≤ d by omega)
    omega

theorem mixedPolynomial (Q E L R m b K H : Int)
    (hm : 2 ≤ m) (hb : 1 ≤ b) (hE : 0 ≤ E) (hL : 0 ≤ L) (hR : 0 ≤ R)
    (hLR : L+R ≤ E) (hH : 0 ≤ H) (hHb : H ≤ 3*m-1+E)
    (hK : 2*(Q-E) ≤ K) (hmass : K*b < (L+2)*(2*b+R)*H) :
    8*(Q-E) < (3*m-1+E)*(E+4)^2 := by
  have t0 := Int.mul_le_mul_of_nonneg_right hK (show 0 ≤ b by omega)
  have t1 := Int.mul_le_mul_of_nonneg_right hb hR
  have t2 : 2*b+R ≤ b*(R+2) := by grind
  have t3 := Int.mul_le_mul_of_nonneg_right t2 (Int.mul_nonneg (show 0 ≤ L+2 by omega) hH)
  have t4 : b*(2*(Q-E)) < b*((L+2)*(R+2)*H) := by grind
  have t5 : 2*(Q-E) < (L+2)*(R+2)*H := by
    by_cases h : 2*(Q-E) < (L+2)*(R+2)*H
    · exact h
    · have ht := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt h) (show 0 ≤ b by omega)
      omega
  have hs : 0 ≤ (L-R)*(L-R) := by
    by_cases h : 0 ≤ L-R
    · exact Int.mul_nonneg h h
    · have hn := Int.mul_nonneg (show 0 ≤ R-L by omega) (show 0 ≤ R-L by omega)
      grind
  have ts : 4*(L+2)*(R+2) ≤ (L+R+4)*(L+R+4) := by grind
  have t6 := Int.mul_le_mul_of_nonneg_left (show L+R+4 ≤ E+4 by omega) (show 0 ≤ L+R+4 by omega)
  have t7 := Int.mul_le_mul_of_nonneg_right (show L+R+4 ≤ E+4 by omega) (show 0 ≤ E+4 by omega)
  have t8 : 4*(L+2)*(R+2) ≤ (E+4)^2 := by grind
  have t9 := Int.mul_le_mul_of_nonneg_right t8 hH
  have t10 := Int.mul_le_mul_of_nonneg_left hHb (show 0 ≤ (E+4)^2 by
    have hh := Int.mul_nonneg (show 0 ≤ E+4 by omega) (show 0 ≤ E+4 by omega)
    grind)
  grind

#print axioms singleMass
#print axioms singleBudget
#print axioms squareBound
#print axioms smallSingleImpossible
#print axioms signedCapBound
#print axioms slopeConstraint
#print axioms incompatibleSlopes
#print axioms mixedUpper
#print axioms mixedCancel
#print axioms mixedPolynomial
end MultiBlockerMass6
