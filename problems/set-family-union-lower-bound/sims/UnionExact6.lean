import Lean
import Std

namespace UnionExact6
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option linter.unusedSectionVars false
set_option maxHeartbeats 4000000

-- Generalized binomial polynomials. No real-specific or analytic axiom.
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

theorem cut_small (y t : R) (hy : 2 <= y) (ht : 0 <= t) (h1 : t <= 1) :
    b2 (b2 (y+t)-b2 y) <= b3 (y+t)-b3 y := by
  let u := y-2
  have hu : 0 <= u := by dsimp [u]; grind
  have huu := OrderedRing.sq_nonneg (a := u)
  have htt := OrderedRing.sq_nonneg (a := t)
  have htu := OrderedRing.mul_nonneg ht hu
  have hp : 0 <= 3*t^2+12*t*u+17*t+12*u^2+36*u+26 := by grind
  have hq : 0 <= 1-t := by grind
  have hpq := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg ht hq) hp
  have eq : 24*(b3 (y+t)-b3 y-b2 (b2 (y+t)-b2 y)) =
      t*(1-t)*(3*t^2+12*t*u+17*t+12*u^2+36*u+26) := by
    dsimp [u, b2, b3]
    grind
  grind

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
    dsimp [u, b2, b3]
    grind
  grind

-- The third region, with a = b2(w), b = b2(y), a+b = b2(y+2+t).
-- Direct polynomial certificate avoids differentiability or square roots.
theorem cut_large (y t w : R) (hy : 2 <= y) (ht : 0 <= t) (hw : 1 <= w)
    (hs : b2 w+b2 y = b2 (y+2+t)) :
    b3 w+b2 y <= b3 (y+2+t)-b3 y := by
  let z := y+2+t
  have hz : 1 <= z := by dsimp [z]; grind
  have hby : 0 < b2 y := by
    have h1 : 0 < y := by grind
    have h2 : 0 < y-1 := by grind
    have h := OrderedRing.mul_pos h1 h2
    unfold b2
    grind
  have hzw : w <= z := by
    apply Classical.byContradiction
    intro h
    have hlt : z < w := by grind
    have hB := b2_strict z w hz hlt
    change b2 w+b2 y = b2 z at hs
    grind
  have hw0 : 0 <= w := by grind
  have hy0 : 0 <= y := by grind
  have htt := OrderedRing.sq_nonneg (a := t)
  have htw := OrderedRing.mul_nonneg ht hw0
  have hty := OrderedRing.mul_nonneg ht hy0
  have hG : 0 <= z^2+z*w+w^2-(y+4)*(z+w)+y+3 := by
    have hsq : w^2-w = z^2-z-y^2+y := by
      change b2 w+b2 y = b2 z at hs
      unfold b2 at hs
      grind
    have e : z^2+z*w+w^2-(y+4)*(z+w)+y+3 =
        2*t^2+t*w+3*t*y+3*t-w+3*y+1 := by
      dsimp [z] at hsq ⊢
      grind
    rw [e]
    dsimp [z] at hzw
    grind
  have hd : 0 <= z-w := by grind
  have hprod := OrderedRing.mul_nonneg hd hG
  have eq : 6*(b3 z-b3 w-b3 (y+1)) =
      (z-w)*(z^2+z*w+w^2-(y+4)*(z+w)+y+3) := by
    change b2 w+b2 y = b2 z at hs
    unfold b2 at hs
    unfold b3
    grind
  have h : b3 w+b3 (y+1) <= b3 z := by grind
  rw [pascal] at h
  change b3 w+b2 y <= b3 z-b3 y
  grind

-- i,c,o are respectively the internal, crossing and outside edge counts.
-- The shared pair budget charges three resources per inside edge and one
-- per crossing edge. The exterior budget charges one per crossing edge.
theorem cut_budget (y z w i c o : R) (hy : 2 <= y) (hw : 1 <= w)
    (hz : y <= z) (hs : b2 w+b2 y=b2 z)
    (hi0 : 0 <= i) (hi : i <= b3 w) (hc : c <= b2 y)
    (ho : o <= b3 y) (hp : 3*i+c <= b2 (b2 w)) :
    o+i+c <= b3 z := by
  let t := z-y
  have ht : 0 <= t := by dsimp [t]; grind
  have hz' : y+t=z := by dsimp [t]; grind
  by_cases h1 : t <= 1
  · have h := cut_small y t hy ht h1
    rw [hz'] at h
    have he : b2 z-b2 y=b2 w := by grind
    rw [he] at h
    grind
  · by_cases h2 : t <= 2
    · have h1' : 1 <= t := by grind
      have h := cut_medium y t hy h1' h2
      rw [hz'] at h
      have he : b2 z-b2 y=b2 w := by grind
      rw [he] at h
      grind
    · let u := t-2
      have hu : 0 <= u := by dsimp [u]; grind
      have he : y+2+u=z := by dsimp [u,t]; grind
      have hs' : b2 w+b2 y=b2 (y+2+u) := by rw [he]; exact hs
      have h := cut_large y u w hy hu hw hs'
      rw [he] at h
      grind

-- Pascal also gives the stronger finite lower bound on the original union count.
theorem total_bound (x : R) : 6*(b2 x+b3 x)=x^3-x := by
  unfold b2 b3
  grind

#print axioms b2_strict
#print axioms pascal
#print axioms cut_small
#print axioms cut_medium
#print axioms cut_large
#print axioms cut_budget
#print axioms total_bound
end UnionExact6
