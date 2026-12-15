import Lean
open Lean
open Lean.Grind

namespace ExactOddMinimax110
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R] [DecidableLE R]

/-- A root and the signs of leading/constant coefficients certify the entire left interval. -/
theorem left_quadratic (a b c x t : R) (ha : a < 0) (hc : 0 < c)
    (ht : 0 < t) (htx : t < x) (hroot : a*x*x+b*x+c=0) :
    0 < a*t*t+b*t+c := by
  have hx : 0 < x := by grind
  have hax : 0 < (-a)*x := OrderedRing.mul_pos (by grind) hx
  have haxt : 0 < (-a)*x*t := OrderedRing.mul_pos hax ht
  have hfactor : 0 < c-a*x*t := by grind
  have hprod := OrderedRing.mul_pos (show 0 < x-t by grind) hfactor
  have hid : x*(a*t*t+b*t+c)=(x-t)*(c-a*x*t) := by grind
  rcases (show 0 < a*t*t+b*t+c ∨ a*t*t+b*t+c ≤ 0 by grind) with h | h
  · exact h
  · have hnon := OrderedRing.mul_nonneg (Std.le_of_lt hx) (show 0 ≤ -(a*t*t+b*t+c) by grind)
    grind

/-- A positive derivative numerator at the root certifies the entire right interval. -/
theorem right_quadratic (a b c x t : R) (ha : 0 < a) (hx : 0 < x)
    (hxt : x < t) (hroot : a*x*x+b*x+c=0) (hder : 0 < a*x*x-c) :
    0 < a*t*t+b*t+c := by
  have hax := OrderedRing.mul_pos ha hx
  have hp := OrderedRing.mul_pos hax (show 0 < t-x by grind)
  have hfactor : 0 < a*x*t-c := by grind
  have hprod := OrderedRing.mul_pos (show 0 < t-x by grind) hfactor
  have hid : x*(a*t*t+b*t+c)=(t-x)*(a*x*t-c) := by grind
  rcases (show 0 < a*t*t+b*t+c ∨ a*t*t+b*t+c ≤ 0 by grind) with h | h
  · exact h
  · have hnon := OrderedRing.mul_nonneg (Std.le_of_lt hx) (show 0 ≤ -(a*t*t+b*t+c) by grind)
    grind

/-- Both coefficients needed by the right quadratic test, with no numerical parameters. -/
theorem right_coefficients (al be W e d h x : R)
    (hal : 0 < al) (hal1 : al < 1) (hW : 0 < W) (he : 0 < e) (hd : 0 < d)
    (hh : h < 4*W) (hx : 1 < x)
    (hgap : 0 < al*x*x-be) (hgap' : al*x*x-be < x*x-1) :
    0 < 4*(W+e)-al*h ∧
    0 < (4*(W+e)-al*h)*x*x-(4*(W-d)-be*h) := by
  have hxx : 0 < x*x := OrderedRing.mul_pos (by grind) (by grind)
  have hxx1 : 0 < x*x-1 := by
    have hp := OrderedRing.mul_pos (show 0 < x-1 by grind) (show 0 < x+1 by grind)
    grind
  have hex := OrderedRing.mul_pos he hxx
  have hWx := OrderedRing.mul_pos hW hxx1
  have hid : (4*(W+e)-al*h)*x*x-(4*(W-d)-be*h) =
      4*(W*(x*x-1)+e*x*x+d)-h*(al*x*x-be) := by grind
  rcases (show h ≤ 0 ∨ 0 < h by grind) with hn | hp
  · have h1 := OrderedRing.mul_nonneg (Std.le_of_lt hal) (show 0 ≤ -h by grind)
    have h2 := OrderedRing.mul_nonneg (show 0 ≤ -h by grind) (Std.le_of_lt hgap)
    grind
  · have h1 := OrderedRing.mul_pos (show 0 < 1-al by grind) hp
    have h2 := OrderedRing.mul_pos hp (show 0 < x*x-1-(al*x*x-be) by grind)
    have h3 := OrderedRing.mul_pos (show 0 < 4*W-h by grind) hxx1
    grind

/-- The denominator of the two-mass intersection. -/
theorem denominator_identity (al be W e d t : R) :
    (1-d+al*t)*(be+(1-W)*t)-(be+(1+e)*t)*(W-d) =
    be*(1-W)+((1-d)*(1-W)+al*be-(W-d)*(1+e))*t+al*(1-W)*t*t := by grind

/-- The direct AM-GM supporting inequality, with the square-root graph encoded exactly. -/
theorem supporting_square (p z s r : R) (hp : 0 ≤ p) (hz : 0 ≤ z)
    (hs : 0 < s) (hr : 0 ≤ r) (hr2 : r*r=p*p+p*z) :
    2*s*r ≤ (s*s+1)*p+z := by
  have hss := OrderedRing.mul_pos hs hs
  have hterm := OrderedRing.mul_nonneg (show 0 ≤ s*s+1 by grind) hp
  have hleft := OrderedRing.mul_nonneg (show 0 ≤ 2*s by grind) hr
  let w := (s*s-1)*p-z
  have hw : 0 ≤ w*w := by
    rcases (show 0 ≤ w ∨ 0 ≤ -w by grind) with h | h
    · exact OrderedRing.mul_nonneg h h
    · have h' := OrderedRing.mul_nonneg h h
      grind
  have hid : ((s*s+1)*p+z)*((s*s+1)*p+z)-(2*s*r)*(2*s*r)=w*w := by grind
  rcases (show 2*s*r ≤ (s*s+1)*p+z ∨ (s*s+1)*p+z < 2*s*r by grind) with h | h
  · exact h
  · have hdiff : 0 < 2*s*r-((s*s+1)*p+z) := by grind
    have hsum : 0 < 2*s*r+((s*s+1)*p+z) := by grind
    have hprod := OrderedRing.mul_pos hdiff hsum
    grind

/-- Monotonicity of the first quotient to the left of the intersection, cleared denominators. -/
theorem left_mass_monotone (A c P Q : R) (hc : 0 < c) (hPQ : P < Q) :
    Q*(A*P-c) < P*(A*Q-c) := by
  have hp := OrderedRing.mul_pos hc (show 0 < Q-P by grind)
  grind

/-- Monotonicity of the second quotient to the left of the intersection. -/
theorem left_cross_monotone (A c W e P Q : R) (hA : 0 < A) (hc : 0 < c)
    (hW : 0 < W) (he : 0 < e) (hPQ : P < Q) :
    (W+e*Q)*(A*P-c) < (W+e*P)*(A*Q-c) := by
  have h1 := OrderedRing.mul_pos hA hW
  have h2 := OrderedRing.mul_pos he hc
  have hp := OrderedRing.mul_pos (show 0 < A*W+e*c by grind) (show 0 < Q-P by grind)
  grind

/-- Monotonicity of the second quotient to the right of the intersection. -/
theorem right_mass_monotone (B C P Q : R) (hBC : B < C) (hPQ : P < Q) :
    (1-P)*(B-C*Q) < (1-Q)*(B-C*P) := by
  have hp := OrderedRing.mul_pos (show 0 < C-B by grind) (show 0 < Q-P by grind)
  grind

/-- Monotonicity of the first quotient to the right of the intersection. -/
theorem right_cross_monotone (B C c d P Q : R) (hc : 0 < c) (hd : 0 < d)
    (hC : 0 < C) (hP : 0 ≤ P) (hPQ : P < Q) (hU : 0 < B-C*P) :
    (c+d*P)*(B-C*Q) < (c+d*Q)*(B-C*P) := by
  have hcp := OrderedRing.mul_nonneg (Std.le_of_lt hC) hP
  have hB : 0 < B := by grind
  have h1 := OrderedRing.mul_pos hc hC
  have h2 := OrderedRing.mul_pos hd hB
  have hp := OrderedRing.mul_pos (show 0 < c*C+d*B by grind) (show 0 < Q-P by grind)
  grind

/-- If two potential tight atom values differ by Delta, one square slack is at least Delta^2/4. -/
theorem separated_slack (tau1 tau2 lam Delta : R) (hD : 0 < Delta)
    (hgap : Delta ≤ tau2-tau1) :
    Delta*Delta ≤ 4*(tau1-2*lam)*(tau1-2*lam) ∨
    Delta*Delta ≤ 4*(tau2-2*lam)*(tau2-2*lam) := by
  rcases (show 2*(tau1-2*lam) ≤ -Delta ∨ -Delta < 2*(tau1-2*lam) by grind) with h | h
  · left
    have h1 : 0 ≤ -2*(tau1-2*lam)-Delta := by grind
    have h2 : 0 ≤ -2*(tau1-2*lam)+Delta := by grind
    have hp := OrderedRing.mul_nonneg h1 h2
    grind
  · right
    have h1 : 0 ≤ 2*(tau2-2*lam)-Delta := by grind
    have h2 : 0 ≤ 2*(tau2-2*lam)+Delta := by grind
    have hp := OrderedRing.mul_nonneg h1 h2
    grind


/-- Cancellation of a positive factor in a nonnegative-product inequality. -/
theorem cancel_nonneg (a b : R) (ha : 0 < a) (hab : 0 ≤ a*b) : 0 ≤ b := by
  rcases (show 0 ≤ b ∨ b < 0 by grind) with h | h
  · exact h
  · have hh := OrderedRing.mul_pos ha (show 0 < -b by grind)
    grind

theorem square_nonneg (a : R) : 0 ≤ a*a := by
  rcases (show 0 ≤ a ∨ 0 ≤ -a by grind) with h | h
  · exact OrderedRing.mul_nonneg h h
  · have hh := OrderedRing.mul_nonneg h h
    grind

/-- A single denominator-cleared Engel summand, with no division or roots. -/
theorem engel_point (p v d K S V : R) (hv : 0 ≤ v) (hd : 0 < d)
    (hK : 0 ≤ K) (hp : K*v ≤ p*d) :
    K*(2*S*V*v-V*V*d) ≤ S*S*p*v := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hp hv
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h1 (square_nonneg S)
  have hs := OrderedRing.mul_nonneg hK (square_nonneg (S*v-V*d))
  have hh : 0 ≤ d*(S*S*p*v-K*(2*S*V*v-V*V*d)) := by grind
  have hc := cancel_nonneg d _ hd hh
  grind

def sumV : List (R × R) → R
  | [] => 0
  | (_,v)::xs => v+sumV xs

def sumPV : List (R × R) → R
  | [] => 0
  | (p,v)::xs => p*v+sumPV xs

def sumD (D : R) : List (R × R) → R
  | [] => 0
  | (_,v)::xs => (D-4*v)+sumD D xs

def countR : List (R × R) → R
  | [] => 0
  | _::xs => 1+countR xs

theorem sumD_identity (D : R) (xs : List (R × R)) :
    sumD D xs=countR xs*D-4*sumV xs := by
  induction xs with
  | nil => simp [sumD,countR,sumV]; grind
  | cons a xs ih =>
    rcases a with ⟨p,v⟩
    simp [sumD,countR,sumV,ih]; grind

/-- Direct summation of the exact pointwise supporting constraints. -/
theorem sum_pivot_constraints (D K S V : R) (xs : List (R × R)) (hK : 0 < K)
    (h : ∀ a, a ∈ xs → 0 < a.1 ∧ 0 < a.2 ∧ (K+4*a.1)*a.2 ≤ D*a.1) :
    K*(2*S*V*sumV xs-V*V*sumD D xs) ≤ S*S*sumPV xs := by
  induction xs with
  | nil => simp [sumV,sumD,sumPV]; grind
  | cons a xs ih =>
    rcases a with ⟨p,v⟩
    obtain ⟨hp,hv,hpv⟩ := h (p,v) (by simp)
    have htail : ∀ a, a ∈ xs → 0 < a.1 ∧ 0 < a.2 ∧ (K+4*a.1)*a.2 ≤ D*a.1 := by
      intro b hb; exact h b (by simp [hb])
    have hKv := OrderedRing.mul_pos hK hv
    have hpd : K*v ≤ p*(D-4*v) := by grind
    have hd : 0 < D-4*v := by
      rcases (show 0 < D-4*v ∨ D-4*v ≤ 0 by grind) with h1 | h1
      · exact h1
      · have hh := OrderedRing.mul_nonneg (Std.le_of_lt hp) (show 0 ≤ -(D-4*v) by grind)
        grind
    have hpoint := engel_point p v (D-4*v) K S V (Std.le_of_lt hv) hd (Std.le_of_lt hK) hpd
    have hs := ih htail
    simp [sumV,sumD,sumPV]; grind

/-- The actual arbitrary-length denominator-cleared Engel inequality used on each sign part.
    No fixed length, numerical optimization, square root, or division is assumed. -/
theorem arbitrary_engel (D K : R) (xs : List (R × R)) (hK : 0 < K)
    (hS : 0 < sumD D xs)
    (h : ∀ a, a ∈ xs → 0 < a.1 ∧ 0 < a.2 ∧ (K+4*a.1)*a.2 ≤ D*a.1) :
    K*(sumV xs)*(sumV xs) ≤ sumPV xs*(countR xs*D-4*sumV xs) := by
  have hh := sum_pivot_constraints D K (sumD D xs) (sumV xs) xs hK h
  have hc : 0 ≤ sumD D xs*(sumPV xs*sumD D xs-K*sumV xs*sumV xs) := by grind
  have hres := cancel_nonneg _ _ hS hc
  rw [← sumD_identity]
  grind

#print axioms left_quadratic
#print axioms right_quadratic
#print axioms right_coefficients
#print axioms denominator_identity
#print axioms supporting_square
#print axioms left_mass_monotone
#print axioms left_cross_monotone
#print axioms right_mass_monotone
#print axioms right_cross_monotone
#print axioms separated_slack
#print axioms arbitrary_engel
#print axioms engel_point
#print axioms sumD_identity
end ExactOddMinimax110
