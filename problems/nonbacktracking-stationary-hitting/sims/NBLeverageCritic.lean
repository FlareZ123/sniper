import Std

namespace NBLeverageCritic

-- All numbers in a finite rational-resistance network are rational.
-- The weighted Cauchy--Schwarz step for the two disjoint endpoint stars
-- supplies henergy, after multiplication by (1-s)(1-t).
theorem endpoint_leverage (s t w : Rat)
    (_hs : 0 ≤ s) (_ht : 0 ≤ t) (hs1 : s < 1) (ht1 : t < 1)
    (hw : w ≤ 1)
    (henergy : w*(1-s)*(1-t) ≥ w*w*(1-s)*(1-t) +
      (1-w)*(1-w)*(s*(1-t)+t*(1-s))) :
    s+t-2*s*t ≤ w*(1-s*t) := by
  by_cases h : w = 1
  · subst w
    have hp := Rat.mul_nonneg (by grind : 0 ≤ 1-s) (by grind : 0 ≤ 1-t)
    grind
  · have hp : 0 < 1-w := by grind
    have hm : (1-w)*(s+t-2*s*t) ≤ (1-w)*(w*(1-s*t)) := by grind
    exact Rat.le_of_mul_le_mul_left hm hp

-- The endpoint share sum is at most (1+a) times leverage if both
-- conductance shares are at most a. This is valid for unequal shares.
theorem share_bound (s t w a : Rat)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hs1 : s < 1) (ht1 : t < 1)
    (hsa : s ≤ a) (hta : t ≤ a)
    (hle : s+t-2*s*t ≤ w*(1-s*t)) :
    s+t ≤ (1+a)*w := by
  have ha : 0 ≤ a := by grind
  have hst : s*t < 1 := by
    have hh := Rat.mul_le_mul_of_nonneg_right (by grind : s ≤ 1) ht
    grind
  have hpos : 0 < 1-s*t := by grind
  have hbase : 0 ≤ s+t-2*s*t := by
    have h1 := Rat.mul_nonneg hs (by grind : 0 ≤ 1-t)
    have h2 := Rat.mul_nonneg ht (by grind : 0 ≤ 1-s)
    grind
  have hmiddle : (1-s*t)*(s+t) ≤ (1+a)*(s+t-2*s*t) := by
    rcases (Rat.le_total : s ≤ t ∨ t ≤ s) with h | h
    · have h1 := Rat.mul_nonneg ht (by grind : 0 ≤ t-s)
      have h2 := Rat.mul_nonneg h1 (by grind : 0 ≤ 1-s)
      have h3 := Rat.mul_nonneg (by grind : 0 ≤ a-t) hbase
      grind
    · have h1 := Rat.mul_nonneg hs (by grind : 0 ≤ s-t)
      have h2 := Rat.mul_nonneg h1 (by grind : 0 ≤ 1-t)
      have h3 := Rat.mul_nonneg (by grind : 0 ≤ a-s) hbase
      grind
  have hh := Rat.mul_le_mul_of_nonneg_left hle (by grind : 0 ≤ 1+a)
  have hfinal : (1-s*t)*(s+t) ≤ (1-s*t)*((1+a)*w) := by grind
  exact Rat.le_of_mul_le_mul_left hfinal hpos

-- A per-edge second-moment inequality, with no division.
theorem leverage_square (s t w a : Rat)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1)
    (hs : s ≤ a) (ht : t ≤ a)
    (hle : s+t ≤ (1+a)*w) :
    (1+a)*w*w ≤ (1+3*a)*w-(s+t) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hle (by grind : 0 ≤ 1-w)
  have h2 := Rat.mul_le_mul_of_nonneg_right (by grind : s+t ≤ 2*a) hw0
  grind

-- Opposite target currents add to the edge leverage. Nonnegativity
-- is essential: this cannot be applied to arbitrary signed edge currents.
theorem opposite_square (p q w : Rat)
    (hp : 0 ≤ p) (hq : 0 ≤ q) (h : p+q=w) :
    p*p+q*q ≤ w*w := by
  have h1 := Rat.mul_nonneg hp hq
  apply (Rat.le_iff_sub_nonneg ..).2
  have he : w*w-(p*p+q*q) = 2*(p*q) := by grind
  rw [he]
  exact Rat.mul_nonneg (by decide : (0:Rat) ≤ 2) h1

def sumOn {I : Type} (es : List I) (f : I → Rat) : Rat := (es.map f).sum

-- Arbitrary finite edge list, rather than a fixed-size numerical test.
-- The premises are local leverage inequalities. The graph-theoretic
-- identities sum(w)=n-1 and sum(s+t)=n are supplied in the manuscript.
theorem sum_leverage_squares {I : Type} (es : List I)
    (s t w : I → Rat) (a : Rat)
    (h : ∀ e ∈ es, (1+a)*w e*w e ≤ (1+3*a)*w e-(s e+t e)) :
    (1+a)*sumOn es (fun e => w e*w e) ≤
      (1+3*a)*sumOn es w - sumOn es (fun e => s e+t e) := by
  induction es with
  | nil => simp [sumOn] <;> grind
  | cons e es ih =>
    have he := h e (by simp)
    have hh := ih (fun f hf => h f (by simp [hf]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem foster_bound {I : Type} (es : List I)
    (s t w : I → Rat) (a n : Rat)
    (h : ∀ e ∈ es, (1+a)*w e*w e ≤ (1+3*a)*w e-(s e+t e))
    (hfoster : sumOn es w = n-1)
    (hshares : sumOn es (fun e => s e+t e)=n) :
    (1+a)*sumOn es (fun e => w e*w e) ≤ 3*a*n-1-3*a := by
  have hh := sum_leverage_squares es s t w a h
  rw [hfoster,hshares] at hh
  grind

-- Apply the preceding result with a=1/(delta-1), or a=1/d for a
-- regular graph. Algebraic form avoids relying on division automation.
theorem degree_bound (a k n z : Rat)
    (hk : 1 ≤ k) (ha : a*(k-1)=1)
    (h : (1+a)*z ≤ 3*a*n-1-3*a) :
    k*z ≤ 3*n-k-2 := by
  have hh : (k-1)*((1+a)*z) ≤ (k-1)*(3*a*n-1-3*a) := by
    have hk1 : 0 ≤ k-1 := by grind
    exact Rat.mul_le_mul_of_nonneg_left h hk1
  grind

-- Ring lower-bound arithmetic: for k >= 10 the external target
-- current bound (k-1)/(2*(k+3/4)) is at least 5/12.
theorem ring_current_bound (k : Rat) (hk : 10 ≤ k) :
    5*(2*k+3/2) ≤ 12*(k-1) := by grind

#print axioms endpoint_leverage
#print axioms share_bound
#print axioms leverage_square
#print axioms opposite_square
#print axioms sum_leverage_squares
#print axioms foster_bound
#print axioms degree_bound
#print axioms ring_current_bound
end NBLeverageCritic
