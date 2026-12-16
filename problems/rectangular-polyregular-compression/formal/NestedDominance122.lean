import Std

namespace NestedDominance122

/- A recursive injective-matching witness.  At a node a,b are the total
scalar exponents of the source and target; `unused` is the weighted sum
(1+weight) of unmatched target factors.  The paired factors themselves
carry recursive matching witnesses.  Each schema sort is matched separately;
forgetting sort labels here preserves the weight calculation. -/
mutual
  inductive MatchTree where
    | node (a b : Nat) (h : a ≤ b) (unused : Nat) (paired : MatchForest)
  inductive MatchForest where
    | nil
    | cons (t : MatchTree) (ts : MatchForest)
end

mutual
  def lower : MatchTree → Nat
    | .node a _ _ _ p => a + lowerForest p
  def lowerForest : MatchForest → Nat
    | .nil => 0
    | .cons t ts => 1 + lower t + lowerForest ts
end
mutual
  def upper : MatchTree → Nat
    | .node _ b _ u p => b + u + upperForest p
  def upperForest : MatchForest → Nat
    | .nil => 0
    | .cons t ts => 1 + upper t + upperForest ts
end
mutual
  def exactTree : MatchTree → Prop
    | .node a b _ u p => a = b ∧ u = 0 ∧ exactForest p
  def exactForest : MatchForest → Prop
    | .nil => True
    | .cons t ts => exactTree t ∧ exactForest ts
end

mutual
  theorem weight_mono (t : MatchTree) : lower t ≤ upper t := by
    cases t with
    | node a b h u p =>
      have hp := forest_mono p
      simp [lower, upper]
      omega
  theorem forest_mono (p : MatchForest) : lowerForest p ≤ upperForest p := by
    cases p with
    | nil => simp [lowerForest, upperForest]
    | cons t ts =>
      have ht := weight_mono t
      have hs := forest_mono ts
      simp [lowerForest, upperForest]
      omega
end

mutual
  theorem weight_eq_iff (t : MatchTree) : lower t = upper t ↔ exactTree t := by
    cases t with
    | node a b h u p =>
      have hp := forest_mono p
      have he := forest_eq_iff p
      simp only [lower, upper, exactTree]
      constructor
      · intro hh
        exact ⟨by omega, by omega, he.mp (by omega)⟩
      · intro ⟨hab, hu, hpp⟩
        have hp' := he.mpr hpp
        omega
  theorem forest_eq_iff (p : MatchForest) : lowerForest p = upperForest p ↔ exactForest p := by
    cases p with
    | nil => simp [lowerForest, upperForest, exactForest]
    | cons t ts =>
      have ht := weight_mono t
      have hs := forest_mono ts
      have he := weight_eq_iff t
      have hse := forest_eq_iff ts
      simp only [lowerForest, upperForest, exactForest]
      constructor
      · intro hh
        exact ⟨he.mp (by omega), hse.mp (by omega)⟩
      · intro ⟨h1,h2⟩
        have ht' := he.mpr h1
        have hs' := hse.mpr h2
        omega
end

/-- Weights add when factors are concatenated; hence common-shift
powers add under multiplication. -/
def append : MatchForest → MatchForest → MatchForest
  | .nil, b => b
  | .cons t ts, b => .cons t (append ts b)

theorem lower_append (a b : MatchForest) : lowerForest (append a b) = lowerForest a + lowerForest b := by
  cases a with
  | nil => simp [append, lowerForest]
  | cons t ts => simp [append, lowerForest, lower_append ts b, Nat.add_assoc]

theorem upper_append (a b : MatchForest) : upperForest (append a b) = upperForest a + upperForest b := by
  cases a with
  | nil => simp [append, upperForest]
  | cons t ts => simp [append, upperForest, upper_append ts b, Nat.add_assoc]

theorem strict_of_not_exact (t : MatchTree) (h : ¬ exactTree t) : lower t < upper t := by
  have hm := weight_mono t
  have hn : lower t ≠ upper t := fun he => h ((weight_eq_iff t).mp he)
  omega

theorem common_shift_product (a b : MatchForest) (L : Nat) :
    L^(upperForest (append a b) - lowerForest (append a b)) =
    L^(upperForest a - lowerForest a) * L^(upperForest b - lowerForest b) := by
  have ha := forest_mono a
  have hb := forest_mono b
  rw [lower_append, upper_append]
  have he : upperForest a + upperForest b - (lowerForest a + lowerForest b) =
      (upperForest a - lowerForest a) + (upperForest b - lowerForest b) := by omega
  rw [he, Nat.pow_add]

#print axioms weight_mono
#print axioms forest_mono
#print axioms weight_eq_iff
#print axioms forest_eq_iff
#print axioms lower_append
#print axioms upper_append
#print axioms strict_of_not_exact
#print axioms common_shift_product
end NestedDominance122
