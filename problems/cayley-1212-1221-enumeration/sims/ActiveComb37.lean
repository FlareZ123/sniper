import Init

namespace ActiveComb37

/-- If two common-cut spans extend beyond opposite endpoints of b,
    their union covers every possible marker of b. -/
theorem opposite_extents_cover_marker
    (f l m x fa la fc lc : Nat)
    (hfm : f < m) (hml : m < l)
    (hfa : fa < f) (hax : x < la)
    (hcx : fc < x) (hcl : l < lc) :
    (fa < m ∧ m < la) ∨ (fc < m ∧ m < lc) := by
  by_cases hm : m ≤ x
  · left; omega
  · right; omega

/-- At most two distinct pending nodes can be extrema. -/
theorem three_extrema_impossible (a b c left right : Nat)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : a = left ∨ a = right)
    (hb : b = left ∨ b = right)
    (hc : c = left ∨ c = right) : False := by
  omega

/-- A nonempty proper rooted subtree has a pending vertex before its
    outside parent is inserted: use its largest inserted rank. -/
theorem maximal_prefix_pending (parent : Nat → Nat) (S : Nat → Prop)
    (s m : Nat) (_hs : S s) (_hsm : s ≤ m)
    (hmax : ∀ t, S t → t ≤ m → t ≤ s)
    (hup : s < parent s)
    (hpar : S (parent s) ∨ m < parent s) : m < parent s := by
  rcases hpar with h | h
  · by_cases hh : parent s ≤ m
    · have hhh := hmax (parent s) h hh
      omega
    · omega
  · exact h

/-- Two children of a not-yet-inserted branching vertex cannot coexist
    with a pending vertex of a disjoint started subtree. -/
theorem disjoint_branch_frontier
    (parent : Nat → Nat) (a b c m left right : Nat)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : a ≤ m) (hb : b ≤ m) (hc : c ≤ m)
    (hpa : m < parent a) (hpb : m < parent b) (hpc : m < parent c)
    (hex : ∀ t, t ≤ m → m < parent t → t = left ∨ t = right) : False := by
  exact three_extrema_impossible a b c left right hab hac hbc
    (hex a ha hpa) (hex b hb hpb) (hex c hc hpc)

/-- A rooted comb has a spine and at most one side chain at each node.
    Side-chain length counts nodes below the fork; a unary spine edge
    contributes one to lowerCount. -/
inductive Comb where
  | leaf : Comb
  | unary : Comb → Comb
  | fork : Comb → Nat → Comb

def depth : Comb → Nat
  | .leaf => 0
  | .unary t => depth t + 1
  | .fork t s => max (depth t + 1) s

def lowerCount : Comb → Nat
  | .leaf => 0
  | .unary t => lowerCount t + 1
  | .fork t s => lowerCount t + 1 + s

def branches : Comb → Nat
  | .leaf => 0
  | .unary t => branches t
  | .fork t _ => branches t + 1

def tri : Nat → Nat
  | 0 => 0
  | d+1 => tri d + (d+1)

/-- Number of lower vertices is at most D + triangular(D). -/
theorem vertex_cap (t : Comb) (d : Nat) (h : depth t ≤ d) :
    lowerCount t ≤ tri d + d := by
  induction t generalizing d with
  | leaf => simp [lowerCount]
  | unary t ih =>
    cases d with
    | zero => simp [depth] at h
    | succ d =>
      have ht : depth t ≤ d := by simp [depth] at h; omega
      have hh := ih d ht
      simp [lowerCount, tri]
      omega
  | fork t s ih =>
    cases d with
    | zero => simp [depth] at h
    | succ d =>
      have hm : max (depth t + 1) s ≤ d+1 := h
      have ht : depth t ≤ d := by have := Nat.le_trans (Nat.le_max_left (depth t+1) s) hm; omega
      have hs : s ≤ d+1 := Nat.le_trans (Nat.le_max_right (depth t+1) s) hm
      have hh := ih d ht
      simp [lowerCount, tri]
      omega

/-- Excluding one vertex from each distinct sibling pair improves
    the triangular-plus-linear cap to the exact triangular cap. -/
theorem branch_adjusted_cap (t : Comb) (d : Nat) (h : depth t ≤ d) :
    lowerCount t ≤ tri d + branches t := by
  induction t generalizing d with
  | leaf => simp [lowerCount, branches]
  | unary t ih =>
    cases d with
    | zero => simp [depth] at h
    | succ d =>
      have ht : depth t ≤ d := by simp [depth] at h; omega
      have hh := ih d ht
      simp [lowerCount, branches, tri]
      omega
  | fork t s ih =>
    cases d with
    | zero => simp [depth] at h
    | succ d =>
      have hm : max (depth t + 1) s ≤ d+1 := h
      have ht : depth t ≤ d := by have := Nat.le_trans (Nat.le_max_left (depth t+1) s) hm; omega
      have hs : s ≤ d+1 := Nat.le_trans (Nat.le_max_right (depth t+1) s) hm
      have hh := ih d ht
      simp [lowerCount, branches, tri]
      omega

theorem chain_cap (t : Comb) (d chainLen : Nat) (hd : depth t ≤ d)
    (hdisjoint : chainLen + branches t ≤ lowerCount t) : chainLen ≤ tri d := by
  have := branch_adjusted_cap t d hd
  omega

def maxComb : Nat → Comb
  | 0 => .leaf
  | d+1 => .fork (maxComb d) (d+1)

theorem sharp_depth (d : Nat) : depth (maxComb d) = d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [maxComb, depth, ih]

theorem sharp_vertex_count (d : Nat) : lowerCount (maxComb d) = tri d + d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [maxComb, lowerCount, tri, ih]; omega

theorem sharp_branch_count (d : Nat) : branches (maxComb d) = d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [maxComb, branches, ih]

theorem triangular_formula (d : Nat) : 2 * tri d = d * (d+1) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    calc
      2 * tri (d+1) = 2 * tri d + 2 * (d+1) := by rw [tri, Nat.mul_add]
      _ = d * (d+1) + 2 * (d+1) := by rw [ih]
      _ = (d+2) * (d+1) := by rw [Nat.add_mul]
      _ = (d+1) * (d+1+1) := Nat.mul_comm _ _

#print axioms opposite_extents_cover_marker
#print axioms three_extrema_impossible
#print axioms maximal_prefix_pending
#print axioms disjoint_branch_frontier
#print axioms vertex_cap
#print axioms branch_adjusted_cap
#print axioms chain_cap
#print axioms sharp_depth
#print axioms sharp_vertex_count
#print axioms sharp_branch_count
#print axioms triangular_formula

end ActiveComb37
