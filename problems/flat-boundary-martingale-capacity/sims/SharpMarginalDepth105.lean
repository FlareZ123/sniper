import Std
open Lean.Grind Std
namespace SharpMarginalDepth105
set_option maxHeartbeats 1500000
set_option linter.unusedSectionVars false

section Weights
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def beta (e x0 : R) : R := 1-e*(1-x0)
def alpha (e x0 x1 : R) : R := beta e x0+e*x1
def w0 (e x0 x1 : R) : R := x0/alpha e x0 x1
def w1 (e x0 x1 : R) : R := (1-e+e*w0 e x0 x1)*x1/beta e x0
def wr (e x0 x : R) : R := (1-e)*x/beta e x0

-- The three groups are the apex, the first base vertex, and all other base vertices.
theorem simplex_weights (e x0 x1 xr : R)
    (he : 0 < e) (he1 : e < 1)
    (hx0 : 0 < x0) (hx1 : 0 < x1) (hxr : 0 <= xr)
    (hs : x0+x1+xr=1) :
    0 < beta e x0 ∧ 0 < alpha e x0 x1 ∧
    0 < w0 e x0 x1 ∧ 0 < w1 e x0 x1 ∧ 0 <= wr e x0 xr ∧
    w0 e x0 x1+w1 e x0 x1+wr e x0 xr=1 := by
  have hp0 : 0 <= e*x0 := OrderedRing.mul_nonneg (by grind) (by grind)
  have hp1 : 0 <= e*x1 := OrderedRing.mul_nonneg (by grind) (by grind)
  have hb : 0 < beta e x0 := by unfold beta; grind
  have ha : 0 < alpha e x0 x1 := by unfold alpha; grind
  have hbi : 0 < (beta e x0)⁻¹ := Field.IsOrdered.inv_pos_iff.mpr hb
  have hai : 0 < (alpha e x0 x1)⁻¹ := Field.IsOrdered.inv_pos_iff.mpr ha
  have hw0 : 0 < w0 e x0 x1 := by
    unfold w0
    have := OrderedRing.mul_pos hx0 hai
    grind
  have hprod : 0 <= e*w0 e x0 x1 := OrderedRing.mul_nonneg (by grind) (by grind)
  have ht : 0 < 1-e+e*w0 e x0 x1 := by grind
  have hw1 : 0 < w1 e x0 x1 := by
    unfold w1
    have h := OrderedRing.mul_pos ht hx1
    have := OrderedRing.mul_pos h hbi
    grind
  have hwr : 0 <= wr e x0 xr := by
    unfold wr
    have h := OrderedRing.mul_nonneg (show 0 <= 1-e by grind) hxr
    have := OrderedRing.mul_nonneg h (show 0 <= (beta e x0)⁻¹ by grind)
    grind
  refine ⟨hb,ha,hw0,hw1,hwr,?_⟩
  have hbn : beta e x0 ≠ 0 := by grind
  have han : alpha e x0 x1 ≠ 0 := by grind
  have h0 : w0 e x0 x1*alpha e x0 x1=x0 := by unfold w0; grind
  have h1 : w1 e x0 x1*beta e x0=(1-e+e*w0 e x0 x1)*x1 := by unfold w1; grind
  have hr : wr e x0 xr*beta e x0=(1-e)*xr := by unfold wr; grind
  have halpha : alpha e x0 x1=beta e x0+e*x1 := rfl
  have hbeta : beta e x0=1-e+e*x0 := by unfold beta; grind
  have heq : (w0 e x0 x1+w1 e x0 x1+wr e x0 xr)*beta e x0=beta e x0 := by grind
  grind

-- Exact coordinate equations of the barycentric kernel, including every individual
-- nonexceptional base coordinate x, not only the aggregated remainder.
theorem simplex_coordinates (e x0 x1 x : R)
    (hb : beta e x0 ≠ 0) (ha : alpha e x0 x1 ≠ 0) :
    w0 e x0 x1*alpha e x0 x1=x0 ∧
    e*x1*(1-w0 e x0 x1)+beta e x0*w1 e x0 x1=x1 ∧
    e*x+beta e x0*wr e x0 x=x := by
  have h0 : w0 e x0 x1*alpha e x0 x1=x0 := by unfold w0; grind
  have h1 : beta e x0*w1 e x0 x1=(1-e+e*w0 e x0 x1)*x1 := by unfold w1; grind
  have h2 : beta e x0*wr e x0 x=(1-e)*x := by unfold wr; grind
  grind

theorem wr_positive (e x0 x : R) (he1 : e < 1) (hb : 0 < beta e x0) (hx : 0 < x) :
    0 < wr e x0 x := by
  unfold wr
  have hi := Field.IsOrdered.inv_pos_iff.mpr hb
  have h := OrderedRing.mul_pos (show 0 < 1-e by grind) hx
  have := OrderedRing.mul_pos h hi
  grind

-- If all available atoms lie off one vertex patch, the corresponding coordinate
-- of their weighted mean is at most e. This formalizes arbitrary finite mixtures.
def mass (l : List (R × R)) : R := (l.map Prod.fst).sum
def moment (l : List (R × R)) : R := (l.map fun p => p.1*p.2).sum

theorem weighted_coordinate_bound (e : R) (l : List (R × R))
    (h : ∀ p ∈ l, 0 <= p.1 ∧ p.2 <= e) : moment l <= e*mass l := by
  induction l with
  | nil => simp [moment,mass]; grind
  | cons p l ih =>
    have hp := h p (by simp)
    have hl := ih (fun q hq => h q (by simp [hq]))
    have hm := OrderedRing.mul_le_mul_of_nonneg_left hp.2 hp.1
    simp [moment,mass] at *
    grind

theorem omitted_patch_impossible (e x : R) (l : List (R × R))
    (h : ∀ p ∈ l, 0 <= p.1 ∧ p.2 <= e) (hm : mass l=1)
    (hb : moment l=x) (hx : e < x) : False := by
  have := weighted_coordinate_bound e l h
  grind
-- If a missing patch cannot have been reached by time h, its entire mass
-- is late; every other patch has coordinate <= e. This is the scalar tail bound.
theorem late_or_out_bound (e t x late outside : R)
    (he : e < 1) (ht : e < t) (hx : t <= x)
    (hl : 0 <= late) (ho : 0 <= outside)
    (hm : x <= e+(1-e)*(late+outside)) :
    (t-e)/(1-e) <= late+outside := by
  have hp : 0 < 1-e := by grind
  have hi : 0 < (1-e)⁻¹ := Field.IsOrdered.inv_pos_iff.mpr hp
  have h : t-e <= (1-e)*(late+outside) := by grind
  have hm' := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 <= (1-e)⁻¹ by grind)
  grind
end Weights

-- Trees mark leaves in a fixed supporting facet with true, all other leaves false.
-- At an interior binary node, its terminal descendants cannot all be in the facet.
inductive Tree where
  | leaf : Bool -> Tree
  | fork : Tree -> Tree -> Tree

def depth : Tree -> Nat
  | .leaf _ => 0
  | .fork l r => max (depth l) (depth r)+1

def faceCount : Tree -> Nat
  | .leaf true => 1
  | .leaf false => 0
  | .fork l r => faceCount l+faceCount r

def hasOutside : Tree -> Prop
  | .leaf b => b=false
  | .fork l r => hasOutside l ∨ hasOutside r

def valid : Tree -> Prop
  | .leaf _ => True
  | .fork l r => valid l ∧ valid r ∧ (hasOutside l ∨ hasOutside r)

-- Height at most h >= 1: a valid tree has at most 2^(h-1) facet leaves.
theorem facet_leaf_bound (h : Nat) (t : Tree) (hh : 1 <= h)
    (hd : depth t <= h) (hv : valid t) : faceCount t <= 2^(h-1) := by
  induction h generalizing t with
  | zero => omega
  | succ h ih =>
    cases t with
    | leaf b =>
      cases b <;> simp [faceCount]
      exact Nat.one_le_pow _ _ (by decide)
    | fork l r =>
      simp [depth] at hd
      simp [valid] at hv
      have hl : depth l <= h := by omega
      have hr : depth r <= h := by omega
      by_cases hz : h=0
      · subst h
        cases l with
        | fork l1 l2 => simp [depth] at hl
        | leaf a =>
          cases r with
          | fork r1 r2 => simp [depth] at hr
          | leaf b => cases a <;> cases b <;> simp_all [depth,faceCount,hasOutside]
      · have hh' : 1 <= h := by omega
        have bl := ih l hh' hl hv.1
        have br := ih r hh' hr hv.2.1
        have he : h = (h-1)+1 := by omega
        have hp : 2^h = 2^(h-1)*2 := by
          conv => lhs; rw [he, Nat.pow_succ]
        simp [faceCount]
        omega

-- A martingale kernel forced to have >= d facet leaves cannot finish sooner.
theorem depth_obstruction (h d : Nat) (t : Tree) (hh : 1 <= h)
    (hd : depth t <= h) (hv : valid t) (hc : d <= faceCount t) :
    d <= 2^(h-1) := Nat.le_trans hc (facet_leaf_bound h t hh hd hv)

#print axioms simplex_weights
#print axioms simplex_coordinates
#print axioms wr_positive
#print axioms weighted_coordinate_bound
#print axioms omitted_patch_impossible
#print axioms late_or_out_bound
#print axioms facet_leaf_bound
#print axioms depth_obstruction
end SharpMarginalDepth105
