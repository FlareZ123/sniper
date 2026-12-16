import Std

namespace NearUniform73

-- Exact finite mass and collision identities for level-homogeneous weights.
-- Rational weights are enough for the explicit schedules in the manuscript;
-- the same identities over R follow by distributivity.
def sqsum (xs : List Rat) : Rat := (xs.map fun x => x*x).sum

def cross (xs ys : List Rat) : List Rat := xs.flatMap (fun x => ys.map (fun y => x*y))

theorem sum_scale (a : Rat) (xs : List Rat) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Rat.mul_add]

theorem sqsum_append (xs ys : List Rat) :
    sqsum (xs ++ ys) = sqsum xs + sqsum ys := by
  simp [sqsum, List.sum_append]

theorem sqsum_scale (a : Rat) (xs : List Rat) :
    sqsum (xs.map (fun x => a*x)) = a*a*sqsum xs := by
  induction xs with
  | nil => simp [sqsum]
  | cons x xs ih =>
    change (a*x)*(a*x) + sqsum (xs.map (fun x => a*x)) = a*a*(x*x + sqsum xs)
    rw [ih]
    grind

theorem cross_sum (xs ys : List Rat) : (cross xs ys).sum = xs.sum * ys.sum := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    change ((ys.map (fun y => x*y)) ++ cross xs ys).sum = (x + xs.sum)*ys.sum
    rw [List.sum_append, sum_scale, ih]
    grind

theorem cross_sqsum (xs ys : List Rat) : sqsum (cross xs ys) = sqsum xs * sqsum ys := by
  induction xs with
  | nil => simp [cross, sqsum]
  | cons x xs ih =>
    change sqsum ((ys.map (fun y => x*y)) ++ cross xs ys) = (x*x + sqsum xs)*sqsum ys
    rw [sqsum_append, sqsum_scale, ih]
    grind

def masses : List (List Rat) → List Rat
  | [] => [1]
  | p :: ps => cross p (masses ps)

def collisionFactors (ps : List (List Rat)) : Rat := (ps.map sqsum).prod

theorem mass_total (ps : List (List Rat)) :
    (masses ps).sum = (ps.map List.sum).prod := by
  induction ps with
  | nil => simp [masses, Rat.add_zero]
  | cons p ps ih => simp [masses, cross_sum, ih]

theorem collision_product (ps : List (List Rat)) :
    sqsum (masses ps) = collisionFactors ps := by
  induction ps with
  | nil => simp [masses, sqsum, collisionFactors, Rat.add_zero]
  | cons p ps ih => simp [masses, cross_sqsum, ih, collisionFactors]

-- A bounded-step crossing always has overshoot at most the step cap.
-- This is the deterministic input to the two-block anti-concentration bound.
theorem prefix_cross (xs : List Rat) (t cap : Rat)
    (hc : 0 ≤ cap) (ht : 0 ≤ t) (hs : t ≤ xs.sum)
    (hn : ∀ x ∈ xs, 0 ≤ x) (hb : ∀ x ∈ xs, x ≤ cap) :
    ∃ a b : List Rat, xs = a ++ b ∧ t ≤ a.sum ∧ a.sum ≤ t+cap := by
  induction xs generalizing t with
  | nil =>
    simp at hs
    refine ⟨[], [], rfl, ?_, ?_⟩
    · simp
      grind
    · simp
      grind
  | cons x xs ih =>
    have hx : 0 ≤ x := hn x (by simp)
    have hxc : x ≤ cap := hb x (by simp)
    by_cases h : t ≤ x
    · refine ⟨[x], xs, rfl, ?_, ?_⟩ <;> simp
      · grind
      · grind
    · have htr : 0 ≤ t-x := by grind
      have hsr : t-x ≤ xs.sum := by
        simp at hs
        grind
      obtain ⟨a,b,hab,ha,ha'⟩ := ih (t-x) htr hsr
        (fun y hy => hn y (by simp [hy])) (fun y hy => hb y (by simp [hy]))
      refine ⟨x::a,b,?_,?_,?_⟩
      · simp [hab]
      · simp
        grind
      · simp
        grind

theorem balanced_variance_split (xs : List Rat) (cap : Rat)
    (hc : 0 ≤ cap) (hv : 6*cap ≤ xs.sum)
    (hn : ∀ x ∈ xs, 0 ≤ x) (hb : ∀ x ∈ xs, x ≤ cap) :
    ∃ a b : List Rat, xs = a ++ b ∧ xs.sum/3 ≤ a.sum ∧ xs.sum/3 ≤ b.sum := by
  have hv0 : 0 ≤ xs.sum := by grind
  obtain ⟨a,b,hab,ha,ha'⟩ := prefix_cross xs (xs.sum/2) cap hc (by grind) (by grind) hn hb
  have he : xs.sum = a.sum+b.sum := by rw [hab,List.sum_append]
  exact ⟨a,b,hab,by grind,by grind⟩

-- The elementary two-block union bound uses this implication before
-- conditioning on either independent block. No probability is formalized.
theorem two_block_deviation (a b r : Rat) (h : r ≤ a+b) :
    r/2 ≤ a ∨ r/2 ≤ b := by grind

theorem two_block_negative (a b r : Rat) (h : a+b ≤ -r) :
    a ≤ -(r/2) ∨ b ≤ -(r/2) := by grind

#print axioms mass_total
#print axioms collision_product
#print axioms prefix_cross
#print axioms balanced_variance_split
#print axioms two_block_deviation
#print axioms two_block_negative

end NearUniform73
