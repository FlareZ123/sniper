import Std

namespace LogDet58

-- Exact principal-minor identities for a symmetric rational 3 by 3 matrix.
def det2 (a b d : Rat) : Rat := a*b-d*d
def det3 (a b c d e f : Rat) : Rat := a*b*c+2*d*e*f-a*f*f-b*e*e-c*d*d

theorem hf3_identity (a b c d e f : Rat) :
    det2 a b d * det2 a c e - a * det3 a b c d e f = (a*f-d*e)*(a*f-d*e) := by
  simp [det2, det3]
  grind

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hn := Rat.mul_nonneg h' h'
    grind

theorem hf3 (a b c d e f : Rat) :
    a * det3 a b c d e f ≤ det2 a b d * det2 a c e := by
  have h := hf3_identity a b c d e f
  have hn := sq_nonneg (a*f-d*e)
  grind

theorem hf3_eq (a b c d e f : Rat) :
    a * det3 a b c d e f = det2 a b d * det2 a c e ↔ a*f = d*e := by
  have h := hf3_identity a b c d e f
  constructor
  · intro he
    have hz : (a*f-d*e)*(a*f-d*e) = 0 := by grind
    grind
  · intro he
    grind

-- The noncommuting two-dimensional projection witness for A=diag(1,4).
def dot2 (v w : Rat × Rat) : Rat := v.1*w.1 + v.2*w.2
def applyA (v : Rat × Rat) : Rat × Rat := (v.1,4*v.2)
def ev : Rat × Rat := (1,0)
def qv : Rat × Rat := (3/5,4/5)
def outer (v x : Rat × Rat) : Rat × Rat := (v.1*dot2 v x,v.2*dot2 v x)

theorem unit_vectors : dot2 ev ev = 1 ∧ dot2 qv qv = 1 := by simp [dot2, ev, qv]; grind

theorem projection (v x : Rat × Rat) (h : dot2 v v = 1) :
    outer v (outer v x) = outer v x := by
  rcases v with ⟨a,b⟩
  rcases x with ⟨c,d⟩
  simp [outer,dot2] at h ⊢
  constructor <;> grind

theorem independent_vectors (x y : Rat) (h₁ : x*ev.1+y*qv.1=0) (h₂ : x*ev.2+y*qv.2=0) :
    x=0 ∧ y=0 := by
  simp [ev,qv] at h₁ h₂
  grind

theorem strict_violation : dot2 ev (applyA ev) * dot2 qv (applyA qv) < 4 := by simp [dot2, ev, qv, applyA]; grind

-- Scalar bound underlying the general trace-log defect estimate.
theorem defect_bound (total pos neg left right : Rat)
    (ht : total = pos-neg) (hl : -neg ≤ left) (hr : -neg ≤ right) :
    total-left-right ≤ pos+neg := by grind

def mag (x : Rat) : Rat := if x < 0 then -x else x

theorem pair_lower (l h c : Rat) : h-l ≤ mag (l-c) + mag (h-c) := by
  unfold mag
  split <;> split <;> grind

theorem pair_median (l h c : Rat) (hl : l ≤ c) (hh : c ≤ h) :
    mag (l-c) + mag (h-c) = h-l := by
  unfold mag
  split <;> split <;> grind

def pairCost (xs : List (Rat × Rat)) (c : Rat) : Rat :=
    (xs.map (fun p => mag (p.1-c) + mag (p.2-c))).sum

def pairGap (xs : List (Rat × Rat)) : Rat := (xs.map (fun p => p.2-p.1)).sum

theorem pairGap_le (xs : List (Rat × Rat)) (c : Rat) : pairGap xs ≤ pairCost xs c := by
  induction xs with
  | nil => simp [pairCost,pairGap]
  | cons p xs ih =>
    have hp := pair_lower p.1 p.2 c
    simp [pairGap,pairCost] at ih ⊢
    grind

theorem balanced_median (xs : List (Rat × Rat)) (c : Rat)
    (hc : ∀ p ∈ xs, p.1 ≤ c ∧ c ≤ p.2) : pairCost xs c = pairGap xs := by
  induction xs with
  | nil => simp [pairCost,pairGap]
  | cons p xs ih =>
    have hp := hc p (by simp)
    have he := pair_median p.1 p.2 c hp.1 hp.2
    have ht := ih (fun q hq => hc q (by simp [hq]))
    simp [pairCost,pairGap] at ht ⊢
    grind

#print axioms hf3_identity
#print axioms hf3
#print axioms hf3_eq
#print axioms unit_vectors
#print axioms projection
#print axioms independent_vectors
#print axioms strict_violation
#print axioms defect_bound
#print axioms pairGap_le
#print axioms balanced_median
end LogDet58
