import Std

namespace MarkedCertificate

/-- Integer count variables, grouped by the omission shape. -/
abbrev CountTerm := Int × Int

def countMass : List CountTerm → Int
  | [] => 0
  | (_, p) :: xs => p + countMass xs

def countScore : List CountTerm → Int
  | [] => 0
  | (c, p) :: xs => c * p + countScore xs

/-- The minimum-coefficient bound used in the exact dual checker. -/
theorem group_lower_bound (xs : List CountTerm) (m : Int)
    (h : ∀ t ∈ xs, m ≤ t.1 ∧ 0 ≤ t.2) :
    m * countMass xs ≤ countScore xs := by
  induction xs with
  | nil => simp [countMass, countScore]
  | cons t xs ih =>
    have ht := h t (by simp)
    have hx : ∀ u ∈ xs, m ≤ u.1 ∧ 0 ≤ u.2 := by
      intro u hu
      exact h u (by simp [hu])
    have hmul := Int.mul_le_mul_of_nonneg_right ht.1 ht.2
    have htail := ih hx
    rcases t with ⟨c,p⟩
    simp only [countMass, countScore, Int.mul_add] at *
    omega

/-- Rows have a value on a candidate count vector, a right side, and a
    proposed multiplier. Equality rows may have signed multipliers. -/
structure RowValue where
  lhs : Int
  rhs : Int
  multiplier : Int
  equality : Bool

def admissible (r : RowValue) : Prop :=
  if r.equality then r.lhs = r.rhs
  else r.lhs ≤ r.rhs ∧ 0 ≤ r.multiplier

def lhsWeighted : List RowValue → Int
  | [] => 0
  | r :: rs => r.multiplier * r.lhs + lhsWeighted rs

def rhsWeighted : List RowValue → Int
  | [] => 0
  | r :: rs => r.multiplier * r.rhs + rhsWeighted rs

theorem row_weight_bound (r : RowValue) (h : admissible r) :
    r.multiplier * r.lhs ≤ r.multiplier * r.rhs := by
  unfold admissible at h
  split at h
  · simp [h]
  · exact Int.mul_le_mul_of_nonneg_left h.1 h.2

theorem row_combination_bound (rs : List RowValue)
    (h : ∀ r ∈ rs, admissible r) : lhsWeighted rs ≤ rhsWeighted rs := by
  induction rs with
  | nil => simp [lhsWeighted,rhsWeighted]
  | cons r rs ih =>
    have hr := row_weight_bound r (h r (by simp))
    have hx : ∀ u ∈ rs, admissible u := by
      intro u hu
      exact h u (by simp [hu])
    have htail := ih hx
    simp only [lhsWeighted, rhsWeighted]
    omega

structure GroupValue where
  terms : List CountTerm
  minimum : Int
  mass : Int

def groupValid (g : GroupValue) : Prop :=
  (∀ t ∈ g.terms, g.minimum ≤ t.1 ∧ 0 ≤ t.2) ∧ countMass g.terms = g.mass

def groupsLower : List GroupValue → Int
  | [] => 0
  | g :: gs => g.minimum * g.mass + groupsLower gs

def groupsScore : List GroupValue → Int
  | [] => 0
  | g :: gs => countScore g.terms + groupsScore gs

theorem groups_lower_bound (gs : List GroupValue)
    (h : ∀ g ∈ gs, groupValid g) : groupsLower gs ≤ groupsScore gs := by
  induction gs with
  | nil => simp [groupsLower,groupsScore]
  | cons g gs ih =>
    have hg := h g (by simp)
    have hb := group_lower_bound g.terms g.minimum hg.1
    rw [hg.2] at hb
    have hx : ∀ u ∈ gs, groupValid u := by
      intro u hu
      exact h u (by simp [hu])
    have htail := ih hx
    simp only [groupsLower, groupsScore]
    omega

/-- If the exact group-minimum sum strictly exceeds the combined right side,
    there can be no graph count vector satisfying the rows. The score identity
    is the coefficient-wise integer combination checked by the Python verifier. -/
theorem positive_gap_contradiction (rs : List RowValue) (gs : List GroupValue)
    (hr : ∀ r ∈ rs, admissible r)
    (hg : ∀ g ∈ gs, groupValid g)
    (hscore : lhsWeighted rs = groupsScore gs)
    (hgap : rhsWeighted rs < groupsLower gs) : False := by
  have h1 := row_combination_bound rs hr
  have h2 := groups_lower_bound gs hg
  omega

end MarkedCertificate
