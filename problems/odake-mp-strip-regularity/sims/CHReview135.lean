import Lean

namespace CHReview135

/-- The Maya diagram for a pure type-I index set. -/
def occupied (D : List Nat) (j : Int) : Prop :=
  j < 0 ∨ ∃ d ∈ D, j = (d : Int)

/-- Moving the origin left by h cannot introduce any type-II holes. -/
theorem no_left_holes (D : List Nat) (h s : Nat) :
    occupied D (-(h : Int) - 1 - (s : Int)) := by
  left
  omega

/-- The occupied sites to the right of that origin are precisely the
    initial block and the translated old degrees. This is literal
    membership in the binary diagram, not just a parity assumption. -/
theorem left_balance_membership (D : List Nat) (h r : Nat) :
    occupied D ((r : Int) - (h : Int)) ↔
      r ∈ List.range h ++ D.map (fun d => h + d) := by
  simp only [occupied, List.mem_append, List.mem_range, List.mem_map]
  constructor
  · intro H
    rcases H with H | ⟨d, hd, he⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨d, hd, by omega⟩
  · intro H
    rcases H with H | ⟨d, hd, he⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨d, hd, by omega⟩

/-- The literal alternating parity condition, with a starting rank. -/
def altFrom (i : Nat) : List Nat → Prop
  | [] => True
  | d :: ds => d % 2 = i % 2 ∧ altFrom (i+1) ds

theorem altFrom_translate (D : List Nat) (h i : Nat) :
    altFrom (h+i) (D.map (fun d => h+d)) ↔ altFrom i D := by
  induction D generalizing i with
  | nil => simp [altFrom]
  | cons d ds ih =>
    simp only [List.map_cons, altFrom]
    rw [show h+i+1 = h+(i+1) by omega, ih (i+1)]
    have hp : (h+d)%2 = (h+i)%2 ↔ d%2 = i%2 := by omega
    rw [hp]

theorem altFrom_range_append (D : List Nat) (i h : Nat) :
    altFrom i (List.range' i h ++ D) ↔ altFrom (i+h) D := by
  induction h generalizing i with
  | zero => simp [List.range']
  | succ h ih =>
    simp [List.range', altFrom, ih, Nat.add_comm, Nat.add_left_comm]

/-- Exact parity transport for the source path, on all finite degree lists. -/
theorem left_balance_parity (D : List Nat) (h : Nat) :
    altFrom 0 (List.range h ++ D.map (fun d => h+d)) ↔ altFrom 0 D := by
  rw [List.range_eq_range', altFrom_range_append]
  simpa only [Nat.zero_add, Nat.add_zero] using altFrom_translate D h 0

/-- The recursive criterion is exactly the indexed source condition. -/
theorem altFrom_index (D : List Nat) (i : Nat) :
    altFrom i D ↔ ∀ (j : Nat) (hj : j < D.length), D[j] % 2 = (i+j) % 2 := by
  induction D generalizing i with
  | nil => simp [altFrom]
  | cons d ds ih =>
    rw [altFrom, ih]
    constructor
    · rintro ⟨hd, ht⟩ j hj
      cases j with
      | zero => simpa using hd
      | succ j =>
        have h : j < ds.length := by simpa using hj
        simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using ht j h
    · intro H
      constructor
      · exact H 0 (by simp)
      · intro j hj
        have h : j+1 < (d::ds).length := by simpa using hj
        simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using H (j+1) h

/-- Source parity criterion unchanged by any left shift of the Maya diagram. -/
theorem left_balance_source (D : List Nat) (h : Nat) :
    (∀ (j : Nat) (hj : j < (List.range h ++ D.map (fun d => h+d)).length),
      (List.range h ++ D.map (fun d => h+d))[j] % 2 = j % 2) ↔
    (∀ (j : Nat) (hj : j < D.length), D[j] % 2 = j % 2) := by
  simpa only [altFrom_index, Nat.zero_add] using left_balance_parity D h

/-- Discrete Abel identity for two solutions of the same three-term
    equation. No nonzero assumption on A or C is needed for this identity. -/
theorem abel_identity (A C P y0 yp ym z0 zp zm : Rat)
    (hy : A*yp = P*y0 - C*ym) (hz : A*zp = P*z0 - C*zm) :
    A*(yp*z0 - y0*zp) = C*(y0*zm - ym*z0) := by
  grind

/-- Strict source ordering is preserved by the exact balanced list. -/
theorem left_balance_sorted (D : List Nat) (h : Nat)
    (hs : D.Pairwise (· < ·)) :
    (List.range h ++ D.map (fun d => h+d)).Pairwise (· < ·) := by
  rw [List.pairwise_append, List.pairwise_map]
  refine ⟨List.pairwise_lt_range, hs.imp (by intro a b hab; omega), ?_⟩
  intro a ha b hb
  rw [List.mem_range] at ha
  obtain ⟨d, _, rfl⟩ := List.mem_map.mp hb
  omega

end CHReview135

#print axioms CHReview135.no_left_holes
#print axioms CHReview135.left_balance_membership
#print axioms CHReview135.altFrom_translate
#print axioms CHReview135.altFrom_range_append
#print axioms CHReview135.left_balance_parity
#print axioms CHReview135.altFrom_index
#print axioms CHReview135.left_balance_source
#print axioms CHReview135.abel_identity
#print axioms CHReview135.left_balance_sorted
