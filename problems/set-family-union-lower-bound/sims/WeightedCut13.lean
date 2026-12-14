import Lean
import Std

namespace WeightedCut13
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 4000000

def b2 (x : R) : R := x*(x-1)/2
def b3 (x : R) : R := x*(x-1)*(x-2)/6

theorem b2_strict (x y : R) (hx : 1 <= x) (hxy : x < y) : b2 x < b2 y := by
  have h1 : 0 < y-x := by grind
  have h2 : 0 < x+y-1 := by grind
  have h3 := OrderedRing.mul_pos h1 h2
  unfold b2
  grind

theorem pascal (y : R) : b3 (y+1) = b3 y+b2 y := by
  unfold b2 b3
  grind

-- All weights are scaled by seven: ordinary edges have weight seven,
-- and edges of size at least four have weight eight.
theorem weighted_cut_resources (A b iw c cw p q : R)
    (hi : 0 <= iw) (hc : 0 <= c)
    (hp : 3*iw+p <= A) (hpc : c <= p) (hqb : q <= b)
    (hcb : c <= b) (hw : 7*cw <= 5*c+p+q) :
    7*(iw+cw) <= 6*A+b ∧ 3*(iw+cw) <= A+2*b := by
  grind

-- The short-cut region has two explicit positive certificates.
theorem small_short (y t : R) (hy : 2 <= y) (ht : 0 <= t) (hhalf : 2*t <= 1)
    (hA0 : 0 <= b2 (b2 (y+t)-b2 y)) :
    8*b2 (b2 (y+t)-b2 y) <= 7*(b3 (y+t)-b3 y) := by
  let u := y-2
  have hu : 0 <= u := by dsimp [u]; grind
  let a := b2 (y+t)-b2 y
  let A := b2 a
  let D := b3 (y+t)-b3 y
  have ha : a = t*(2*y+t-1)/2 := by dsimp [a,b2]; grind
  have h1 : 0 <= 2*y+t-1 := by grind
  have ht1 : 0 <= t*(2*y+t-1) := OrderedRing.mul_nonneg ht h1
  have ha0 : 0 <= a := by grind
  have hq : 0 <= 1-t := by grind
  have hdiff : 0 <= t*(1-t) := OrderedRing.mul_nonneg ht hq
  have ht2 : 0 <= t^2 := OrderedRing.sq_nonneg
  have hu2 : 0 <= u^2 := OrderedRing.sq_nonneg
  have htu := OrderedRing.mul_nonneg ht hu
  have hty : 0 <= t*y := OrderedRing.mul_nonneg ht (by grind)
  have hta : a <= t*y := by
    have H := OrderedRing.mul_nonneg ht hq
    grind
  have hasq : a*a <= (t*y)*(t*y) := by
    have H := OrderedRing.mul_nonneg (show 0 <= t*y-a by grind) (show 0 <= t*y+a by grind)
    grind
  have hP : 6*y^2 <= 3*t^2+12*t*u+17*t+12*u^2+36*u+26 := by
    dsimp [u] at hu hu2 ⊢
    grind
  have hPr := OrderedRing.mul_nonneg hdiff (show 0 <= (3*t^2+12*t*u+17*t+12*u^2+36*u+26)-6*y^2 by grind)
  have hhalf' : 0 <= 1-2*t := by grind
  have hdom := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ht hhalf') (show 0 <= y^2 from OrderedRing.sq_nonneg)
  have heq : 24*(D-A) = t*(1-t)*(3*t^2+12*t*u+17*t+12*u^2+36*u+26) := by
    dsimp [u,D,A,a,b2,b3]; grind
  have hA : 2*A <= t^2*y^2 := by dsimp [A,b2]; grind
  have hD : 2*A <= 4*(D-A) := by grind
  change 0 <= A at hA0
  change 8*A <= 7*D
  grind -ring

-- For 1/2 <= t <= 1, the slack pays one seventh of the difference
-- between the outside budget and the inside-pair budget.
theorem small_near (y t : R) (hy : 2 <= y) (ht : 1 <= 2*t) (h1 : t <= 1) :
    6*b2 (b2 (y+t)-b2 y)+b2 y <= 7*(b3 (y+t)-b3 y) := by
  let u := y-2
  let a := b2 (y+t)-b2 y
  let A := b2 a
  let b := b2 y
  let D := b3 (y+t)-b3 y
  have ht0 : 0 <= t := by grind
  have hu : 0 <= u := by dsimp [u]; grind
  have htu := OrderedRing.mul_nonneg ht0 hu
  have htt : 0 <= t^2 := OrderedRing.sq_nonneg
  have huu : 0 <= u^2 := OrderedRing.sq_nonneg
  have hq : 0 <= 1-t := by grind
  have Ppos : 0 <= 3*t^2+12*t*u+17*t+12*u^2+36*u+26 := by grind
  have ha : a = t*(2*y+t-1)/2 := by dsimp [a,b2]; grind
  have hta := OrderedRing.mul_nonneg ht0 hq
  have hty := OrderedRing.mul_nonneg (show 0 <= y by grind) hq
  have ha1 : a <= y := by grind
  have ha0 : 0 <= a := by
    have H := OrderedRing.mul_nonneg ht0 (show 0 <= 2*y+t-1 by grind)
    grind
  have hprod : 12*(y+t/2)*(y+a-1) <= 24*y^2-6 := by
    have H1 := OrderedRing.mul_nonneg (show 0 <= (1-t)/2 by grind) (show 0 <= y+a-1 by grind)
    have H2 := OrderedRing.mul_nonneg (show 0 <= y-a by grind) (show 0 <= y+1/2 by grind)
    grind
  have hP : 7*(3*t^2+12*t*u+17*t+12*u^2+36*u+26) >= 2*(24*y^2-6) := by
    dsimp [u] at huu ⊢
    grind
  have hP' := OrderedRing.mul_nonneg (show 0 <= 2*t-1 by grind) Ppos
  have H := OrderedRing.mul_nonneg hq (show 0 <= 7*t*(3*t^2+12*t*u+17*t+12*u^2+36*u+26)-12*(y+t/2)*(y+a-1) by grind)
  have heq : 24*(D-A) = t*(1-t)*(3*t^2+12*t*u+17*t+12*u^2+36*u+26) := by
    dsimp [u,D,A,a,b2,b3]; grind
  have heq2 : 2*(b-A) = (1-t)*(y+t/2)*(y+a-1) := by
    dsimp [b,A,a,b2]; grind
  change 6*A+b <= 7*D
  grind

-- The intermediate cut inequality, with the weighted budget unchanged.
theorem cut_medium (y t : R) (hy : 2 <= y) (ht : 1 <= t) (h2 : t <= 2) :
    b2 (b2 (y+t)-b2 y)+2*b2 y <= 3*(b3 (y+t)-b3 y) := by
  let u := y-2
  have hu : 0 <= u := by dsimp [u]; grind
  have ht0 : 0 <= t := by grind
  have huu := OrderedRing.sq_nonneg (a := u)
  have htt := OrderedRing.sq_nonneg (a := t)
  have htu := OrderedRing.mul_nonneg ht0 hu
  have hp : 0 <= t^2+4*t*u+5*t+4*u^2+12*u+8 := by grind
  have ha : 0 <= t-1 := by grind
  have hb : 0 <= 2-t := by grind
  have hpq := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ha hb) hp
  have eq : 8*(3*(b3 (y+t)-b3 y)-b2 (b2 (y+t)-b2 y)-2*b2 y) =
      (t-1)*(2-t)*(t^2+4*t*u+5*t+4*u^2+12*u+8) := by
    dsimp [u, b2, b3]; grind
  grind

-- The large cut has uniform slack of b2(y)/7 beyond the old estimate.
theorem cut_large (y s w : R) (hy : 2 <= y) (hs : 0 <= s) (hw : 1 <= w)
    (he : b2 w+b2 y = b2 (y+2+s)) :
    7*b3 w+8*b2 y <= 7*(b3 (y+2+s)-b3 y) := by
  let z := y+2+s
  have hz : 1 <= z := by dsimp [z]; grind
  have hby : 0 < b2 y := by
    have h1 : 0 < y := by grind
    have h2 : 0 < y-1 := by grind
    have h := OrderedRing.mul_pos h1 h2
    unfold b2; grind
  have hzw : w <= z := by
    apply Classical.byContradiction
    intro h
    have hlt : z < w := by grind
    have hB := b2_strict z w hz hlt
    change b2 w+b2 y = b2 z at he
    grind
  have hw0 : 0 <= w := by grind
  have hy0 : 0 <= y := by grind
  have hss := OrderedRing.sq_nonneg (a := s)
  have hsw := OrderedRing.mul_nonneg hs hw0
  have hsy := OrderedRing.mul_nonneg hs hy0
  let G := z^2+z*w+w^2-(y+4)*(z+w)+y+3
  have hG : 7*G >= 3*(z+w-1) := by
    have hsq : w^2-w = z^2-z-y^2+y := by
      change b2 w+b2 y = b2 z at he
      unfold b2 at he
      grind
    have e : G = 2*s^2+s*w+3*s*y+3*s-w+3*y+1 := by
      dsimp [G,z] at hsq ⊢
      grind
    rw [e]
    dsimp [z] at hzw ⊢
    grind
  have hd : 0 <= z-w := by grind
  have hprod := OrderedRing.mul_nonneg hd (show 0 <= 7*G-3*(z+w-1) by grind)
  have eq : 6*(b3 z-b3 w-b3 (y+1)) = (z-w)*G := by
    change b2 w+b2 y = b2 z at he
    unfold b2 at he
    unfold b3 G
    grind
  have eq2 : (z-w)*(z+w-1) = 2*b2 y := by
    change b2 w+b2 y=b2 z at he
    unfold b2 at he ⊢
    grind
  have hp := pascal y
  change 7*b3 w+8*b2 y <= 7*(b3 z-b3 y)
  grind

-- The full scalar induction step; the counting hypotheses are supplied
-- by the disjoint inside pairs and outside vertices in the manuscript.
theorem weighted_cut (y z w iw c cw ow p q : R)
    (hy : 2 <= y) (hw : 1 <= w) (hz : y <= z)
    (hA0 : 0 <= b2 (b2 w)) (he : b2 w+b2 y=b2 z)
    (hi : 0 <= iw) (hc : 0 <= c)
    (hp : 3*iw+p <= b2 (b2 w)) (hpc : c <= p) (hqb : q <= b2 y)
    (hcb : c <= b2 y) (hcross : 7*cw <= 5*c+p+q)
    (hshort : 7*(iw+cw) <= 8*b2 (b2 w))
    (hlarge : 7*cw <= 8*c) (hinside : iw <= b3 w) (hout : ow <= b3 y) :
    iw+cw+ow <= b3 z := by
  let t := z-y
  have ht : 0 <= t := by dsimp [t]; grind
  have htz : y+t=z := by dsimp [t]; grind
  have hdiff : b2 z-b2 y=b2 w := by grind
  have hb := weighted_cut_resources (b2 (b2 w)) (b2 y) iw c cw p q hi hc hp hpc hqb hcb hcross
  by_cases h1 : t <= 1
  · by_cases hhalf : 2*t <= 1
    · have h := small_short y t hy ht hhalf (by rw [htz,hdiff]; exact hA0)
      rw [htz,hdiff] at h
      grind
    · have h := small_near y t hy (by grind) h1
      rw [htz,hdiff] at h
      grind
  · by_cases h2 : t <= 2
    · have h := cut_medium y t hy (by grind) h2
      rw [htz,hdiff] at h
      grind
    · let s := t-2
      have hs : 0 <= s := by dsimp [s]; grind
      have hzs : y+2+s=z := by dsimp [s,t]; grind
      have h := cut_large y s w hy hs hw (by rw [hzs]; exact he)
      rw [hzs] at h
      grind

#print axioms weighted_cut_resources
#print axioms small_short
#print axioms small_near
#print axioms cut_medium
#print axioms cut_large
#print axioms weighted_cut
end WeightedCut13
