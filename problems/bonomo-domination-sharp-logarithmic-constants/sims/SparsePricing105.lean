import Lean
import Std

namespace SparsePricing105

-- The rational algebra of the strict gap following a mixed threshold atom.
theorem right_gap (G p x left right now D : Rat)
    (hleft : left ≤ G * (1-p)) (hD : D = left-right)
    (hmono : now ≤ right) (hwidth : G * (x-p) < D) :
    now < G * (1-x) := by
  have he : G * (1-x) = G * (1-p) - G * (x-p) := by
    grind
  grind

-- A finite sequence of quantile bins. Each conditional mean is between its
-- lower endpoint (the preceding upper endpoint) and its upper endpoint.
def orderedBins : Rat → List (Rat × Rat) → Prop
  | _, [] => True
  | a, (u,m)::xs => a ≤ m ∧ m ≤ u ∧ orderedBins u xs

def lastUpper : Rat → List (Rat × Rat) → Rat
  | a, [] => a
  | _, (u,_)::xs => lastUpper u xs

def totalError (xs : List (Rat × Rat)) : Rat :=
  (xs.map (fun x => x.1-x.2)).sum

theorem upper_quantile_telescopes (a : Rat) (xs : List (Rat × Rat))
    (h : orderedBins a xs) :
    0 ≤ totalError xs ∧ totalError xs ≤ lastUpper a xs-a := by
  induction xs generalizing a with
  | nil => simp [totalError, lastUpper]; grind
  | cons x xs ih =>
    rcases x with ⟨u,m⟩
    simp only [orderedBins] at h
    have hh := ih u h.2.2
    simp only [totalError, List.map_cons, List.sum_cons, lastUpper] at hh ⊢
    constructor <;> grind

theorem upper_quantile_cost (a b R invd : Rat) (xs : List (Rat × Rat))
    (h : orderedBins a xs) (hb : lastUpper a xs ≤ b)
    (hR : 0 ≤ R) (hd : 0 ≤ invd) :
    R * invd * totalError xs ≤ R * invd * (b-a) := by
  have ht := (upper_quantile_telescopes a xs h).2
  have hh : totalError xs ≤ b-a := by grind
  exact Rat.mul_le_mul_of_nonneg_left hh (Rat.mul_nonneg hR hd)

-- If the earliest charged row is p0, clipping larger jumps at b cannot
-- uncover any threshold at most one, regardless of other nonnegative jumps.
theorem clipped_jump_covers (p p0 lambda b threshold other : Rat)
    (hp : p0 ≤ p) (hl : 0 ≤ lambda) (hb : b = 1-lambda*p0)
    (ht : threshold ≤ 1) (ho : 0 ≤ other) :
    threshold ≤ lambda*p+b+other := by
  have hm := Rat.mul_le_mul_of_nonneg_left hp hl
  grind

-- The cost reduction when an affine change shrinks drift and expands
-- every positive jump towards one, with count unchanged.
theorem affine_jump_preserves (score count eps threshold : Rat)
    (hs : threshold ≤ score) (hn : threshold ≤ count)
    (he : 0 ≤ eps) (he1 : eps ≤ 1) :
    threshold ≤ (1-eps)*score+eps*count := by
  have hnon : 0 ≤ 1-eps := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hs hnon
  have h2 := Rat.mul_le_mul_of_nonneg_left hn he
  have hsum : (1-eps)*threshold+eps*threshold = threshold := by grind
  grind

theorem affine_cost_decreases (m R eps : Rat) (hm : R < m) (he : 0 < eps) :
    (1-eps)*m+eps*R < m := by
  have h := Rat.mul_lt_mul_of_pos_left hm he
  grind

-- The algebra of the elementary exponential-moment parameter choice.
-- u = s*e, so u*(M+delta)=delta. This is the cancellation after
-- replacing 1/(1-u) by (M+delta)/M in the cumulant bound.
theorem bernstein_parameter (M delta u : Rat)
    (h : u*(M+delta)=delta) :
    u*u*(M+delta)-2*u*delta = -(u*delta) := by
  have hh := congrArg (fun z : Rat => u*z) h
  grind

#print axioms right_gap
#print axioms upper_quantile_telescopes
#print axioms upper_quantile_cost
#print axioms clipped_jump_covers
#print axioms affine_jump_preserves
#print axioms affine_cost_decreases
#print axioms bernstein_parameter

end SparsePricing105
