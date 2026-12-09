import Lean

namespace SandwichOuterRank42

-- A block with P units before and S units after contains both effective
-- occurrences iff its weight is large enough and the outer parts are short.
theorem same_effective_block (P S w a b : Nat) (_apos : 0 < a) (_bpos : 0 < b) :
    (P < a ∧ a ≤ P+w ∧ S < b ∧ b ≤ S+w ∧ a+b ≤ P+w+S) ↔
    (P < a ∧ S < b ∧ a+b-P-S ≤ w) := by
  omega

-- Two distinct endpoint blocks, with arbitrary positive interior weight c.
theorem distinct_effective_blocks (P S l r c a b : Nat)
    (_lp : 0 < l) (_rp : 0 < r) :
    (P < a ∧ a ≤ P+l ∧ S < b ∧ b ≤ S+r ∧ a+b ≤ P+l+c+r+S) ↔
    (P < a ∧ S < b ∧ a-P ≤ l ∧ b-S ≤ r) := by
  omega

-- The relevant gap lies strictly between the two block positions exactly
-- when there are at least a lower copies before and b after.
theorem effective_gap (a b before after total : Nat)
    (split : before+after=total) :
    (a ≤ before ∧ b ≤ after) ↔ (a ≤ before ∧ before+b ≤ total) := by
  omega

-- At a covered flat the least active label cannot exceed a covering label.
-- Thus an occurrence of a larger maximal label inside a smaller span is
-- necessarily its first endpoint, not its final endpoint or a chosen flat.
theorem least_active_inside (x y p fx rx fy ry : Nat)
    (xy : x < y) (end_order : rx < ry)
    (inside : fx < p ∧ p < rx)
    (occurrence : p=fy ∨ p=ry ∨ (fx < p ∧ p < rx → y ≤ x)) : p=fy := by
  rcases occurrence with first | last | flat
  · exact first
  · omega
  · have le := flat inside
    omega

-- In particular two distinct occurrences of that larger label are impossible.
theorem no_two_inside (x y p q fx rx fy ry : Nat)
    (xy : x < y) (end_order : rx < ry)
    (pin : fx < p ∧ p < rx) (qin : fx < q ∧ q < rx)
    (po : p=fy ∨ p=ry ∨ (fx < p ∧ p < rx → y ≤ x))
    (qo : q=fy ∨ q=ry ∨ (fx < q ∧ q < rx → y ≤ x)) : p=q := by
  rw [least_active_inside x y p fx rx fy ry xy end_order pin po,
    least_active_inside x y q fx rx fy ry xy end_order qin qo]

-- The three equivalent inequalities for feasible maximum grade.
theorem grade_range (n k r z c : Nat) (count : n=2*r+z+c) :
    (r+z ≤ k ∧ k ≤ n-r) ↔ (r ≤ k ∧ r ≤ n-k ∧ z ≤ k-r ∧ k ≤ n) := by
  omega

-- A rank-realizing choice exists for any grade in the interval.
theorem promote_count (n k r z c : Nat) (count : n=2*r+z+c)
    (lo : r+z ≤ k) (hi : k ≤ n-r) : ∃ t : Nat, t ≤ c ∧ k=r+z+t := by
  exact ⟨k-(r+z), by omega, by omega⟩

-- The number of maximal effective intervals is bounded by the total mass.
theorem mass_bound (weights : List Nat) (s : Nat)
    (h : ∀ w ∈ weights, s ≤ w) : weights.length*s ≤ weights.sum := by
  induction weights with
  | nil => simp
  | cons w ws ih =>
    have hw : s ≤ w := h w (by simp)
    have ht : ∀ x ∈ ws, s ≤ x := fun x hx => h x (by simp [hx])
    have q := ih ht
    simp [List.length_cons, List.sum_cons, Nat.add_mul]
    omega

#print axioms same_effective_block
#print axioms distinct_effective_blocks
#print axioms effective_gap
#print axioms no_two_inside
#print axioms grade_range
#print axioms promote_count
#print axioms mass_bound
end SandwichOuterRank42
