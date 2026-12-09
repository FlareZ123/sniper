import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace UniformMultiplicity32

/- The bad predicate represents unordered nonbasis triples of distinct labels.
   The two symmetry generators and pair uniqueness are the sparse-paving
   packing axiom. Rejection includes an actual label collision. -/
structure Packing {α : Type} (bad : α → α → α → Prop) : Prop where
  swap : ∀ a b c, bad a b c → bad b a c
  rotate : ∀ a b c, bad a b c → bad b c a
  unique : ∀ a b c d, bad a b c → bad a b d → c = d
  distinct : ∀ a b c, bad a b c → a ≠ b ∧ a ≠ c ∧ b ≠ c

def Reject {α : Type} (bad : α → α → α → Prop) (p q u : α) : Prop :=
  u = p ∨ u = q ∨ bad p q u

def In3 {α : Type} (a p q r : α) : Prop := a = p ∨ a = q ∨ a = r

variable {α : Type} {bad : α → α → α → Prop}

theorem pair_collision (P : Packing bad) {p q r s : α}
    (hrs : r ≠ s) (hr : Reject bad p q r) (hs : Reject bad p q s) :
    r = p ∨ r = q ∨ s = p ∨ s = q := by
  rcases hr with h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · rcases hs with h' | h' | h'
    · exact Or.inr (Or.inr (Or.inl h'))
    · exact Or.inr (Or.inr (Or.inr h'))
    · exact False.elim (hrs (P.unique _ _ _ _ h h'))

theorem reverse_reject (P : Packing bad) {p q u : α} :
    Reject bad p q u → Reject bad q p u := by
  intro h
  rcases h with h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr (P.swap _ _ _ h))

theorem bad_cyclic_iff (P : Packing bad) {a b c : α} :
    bad a b c ↔ bad b c a := by
  constructor
  · exact P.rotate _ _ _
  · intro h
    exact P.rotate _ _ _ (P.rotate _ _ _ h)

theorem bad_reverse (P : Packing bad) {a b c : α} (h : bad a b c) : bad c b a :=
  P.swap _ _ _ (P.rotate _ _ _ h)

theorem triangle_of_rejected_pair (P : Packing bad) {r s z : α}
    (rs : r ≠ s) (sz : s ≠ z) (h : Reject bad r z s) : bad r s z := by
  rcases h with h | h | h
  · exact False.elim (rs h.symm)
  · exact False.elim (sz h)
  · exact P.rotate _ _ _ (P.swap _ _ _ h)

/-- Once one residual pair forces r,s,z, every donor rejecting r,s has
    both retained labels in that same forbidden triple. -/
theorem residual_in_triangle (P : Packing bad) {r s z p q : α}
    (H : bad r s z) (hpq : p ≠ q)
    (hr : Reject bad p q r) (hs : Reject bad p q s) :
    In3 p r s z ∧ In3 q r s z := by
  have hrs := (P.distinct _ _ _ H).1
  have collision := pair_collision P hrs hr hs
  rcases collision with h | h | h | h
  · subst p
    constructor
    · exact Or.inl rfl
    · rcases hs with h | h | h
      · exact False.elim (hrs h.symm)
      · exact Or.inr (Or.inl h.symm)
      · exact Or.inr (Or.inr (P.unique _ _ _ _ (P.rotate _ _ _ (P.swap _ _ _ h)) H))
  · subst q
    have H' := reverse_reject P hs
    constructor
    · rcases H' with h | h | h
      · exact False.elim (hrs h.symm)
      · exact Or.inr (Or.inl h.symm)
      · exact Or.inr (Or.inr (P.unique _ _ _ _ (P.rotate _ _ _ (P.swap _ _ _ h)) H))
    · exact Or.inl rfl
  · subst p
    constructor
    · exact Or.inr (Or.inl rfl)
    · rcases hr with h | h | h
      · exact False.elim (hrs h)
      · exact Or.inl h.symm
      · exact Or.inr (Or.inr (P.unique _ _ _ _ (P.rotate _ _ _ (P.rotate _ _ _ h)) H))
  · subst q
    have H' := reverse_reject P hr
    constructor
    · rcases H' with h | h | h
      · exact False.elim (hrs h)
      · exact Or.inl h.symm
      · exact Or.inr (Or.inr (P.unique _ _ _ _ (P.rotate _ _ _ (P.rotate _ _ _ h)) H))
    · exact Or.inr (Or.inl rfl)

/-- An old blocker of x lies in the triangle determined by two distinct
    residual pairs of donors of x. -/
theorem special_blocker_in_triangle (P : Packing bad) {r s z u : α}
    (hrs : r ≠ s) (hr : Reject bad r z u) (hs : Reject bad s z u) : In3 u r s z := by
  rcases hr with h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inr h)
  · rcases hs with h' | h' | h'
    · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr h')
    · have h1 := P.rotate _ _ _ h
      have h2 := P.rotate _ _ _ h'
      exact False.elim (hrs (P.unique _ _ _ _ h1 h2))

/-- If x has donor triples x,z,r and x,z,s with forbidden r,s,z,
    every common blocker of z has to be x. -/
theorem auxiliary_blocker (P : Packing bad) {x r s z u : α}
    (H : bad r s z) (xz : x ≠ z) (hr : Reject bad x r u)
    (hs : Reject bad x s u) : u = x := by
  have hrs := (P.distinct _ _ _ H).1
  rcases hr with h | h | h
  · exact h
  · subst u
    rcases hs with h' | h' | h'
    · exact h'
    · exact False.elim (hrs h')
    · have hb : bad r s x := P.swap _ _ _ (P.rotate _ _ _ h')
      exact False.elim (xz (P.unique _ _ _ _ hb H))
  · rcases hs with h' | h' | h'
    · exact h'
    · subst u
      have hb : bad r s x := P.rotate _ _ _ h
      exact False.elim (xz (P.unique _ _ _ _ hb H))
    · have hb1 := P.rotate _ _ _ (P.swap _ _ _ h)
      have hb2 := P.rotate _ _ _ (P.swap _ _ _ h')
      exact False.elim (hrs (P.unique _ _ _ _ hb1 hb2))

theorem auxiliary_not_special (P : Packing bad) {x r s z : α}
    (H : bad r s z) (xz : x ≠ z) : ¬bad r s x := by
  intro h
  exact xz (P.unique _ _ _ _ h H)

/-- Rejection of the same old label for both members of a grouped donor
    forces it to be the retained filler, unless it is one of the targets. -/
theorem grouped_common_blocker (P : Packing bad) {x y z u : α}
    (xy : x ≠ y) (ux : u ≠ x) (uy : u ≠ y)
    (hx : Reject bad y z u) (hy : Reject bad x z u) : u = z := by
  rcases hx with h | h | h
  · exact False.elim (uy h)
  · exact h
  · rcases hy with h' | h' | h'
    · exact False.elim (ux h')
    · exact h'
    · exact False.elim (xy (P.unique _ _ _ _ (P.rotate _ _ _ h') (P.rotate _ _ _ h)))

/-- A forbidden fresh grouped final pair cannot coexist with a terminal
    obstruction having the same fresh filler and a common old label. -/
theorem fresh_mixed_impossible (P : Packing bad) {z u v x : α}
    (vx : v ≠ x) (h1 : bad z u v) (h2 : bad z u x) : False :=
  vx (P.unique _ _ _ _ h1 h2)

/-- Two possible old rejection pairs for the same fresh filler agree as sets:
    the three old labels guarantee an overlap, handled by this axiom. -/
theorem same_completion (P : Packing bad) {z u v w : α}
    (h1 : bad z u v) (h2 : bad z u w) : v = w :=
  P.unique _ _ _ _ h1 h2

/-- A pair of retained labels cannot reject four distinct blockers. -/
theorem four_rejectors (P : Packing bad) {p q a b c d : α}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (ha : Reject bad p q a) (hb : Reject bad p q b)
    (hc : Reject bad p q c) (hd : Reject bad p q d) : False := by
  have h := fun a b => P.unique p q a b
  unfold Reject at ha hb hc hd
  grind

/-- If three distinct blockers reject a donor, its two retained labels
    are in the blocker triple and that triple is forbidden. -/
theorem three_rejectors (P : Packing bad) {p q a b c : α}
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (_pq : p ≠ q)
    (ha : Reject bad p q a) (hb : Reject bad p q b)
    (hc : Reject bad p q c) : In3 p a b c ∧ In3 q a b c ∧ bad a b c := by
  have hu := fun a b => P.unique p q a b
  have hs := P.swap
  have hr := P.rotate
  unfold Reject at ha hb hc
  unfold In3
  grind

/- Exact finite graph checks for the three-old-label union step.
   A matrix row describes admissibility of one desired label. -/
def Matrix := Fin 3 → Fin 3 → Bool

def perms : List (Fin 3 × Fin 3 × Fin 3) :=
  [(0,1,2),(0,2,1),(1,0,2),(1,2,0),(2,0,1),(2,1,0)]

def matchingList (M : Matrix) : List (Fin 3 × Fin 3 × Fin 3) :=
  perms.filter fun p => M 0 p.1 && M 1 p.2.1 && M 2 p.2.2

def mat (n : Nat) : Matrix := fun i j => n.testBit (3*i.val+j.val)

def allRowsTwo (M : Matrix) : Bool :=
  ([0,1,2] : List (Fin 3)).all fun i =>
    (([0,1,2] : List (Fin 3)).filter (M i)).length ≥ 2

def allColsNonempty (M : Matrix) : Bool :=
  ([0,1,2] : List (Fin 3)).all fun j =>
    ([0,1,2] : List (Fin 3)).any fun i => M i j

def rowsNonempty (M : Matrix) : Bool :=
  ([0,1,2] : List (Fin 3)).all fun i =>
    ([0,1,2] : List (Fin 3)).any (M i)

def singletonTwins (M : Matrix) : Bool :=
  ([0,1,2] : List (Fin 3)).any fun i =>
  ([0,1,2] : List (Fin 3)).any fun j =>
    i != j && (([0,1,2] : List (Fin 3)).filter (M i)).length == 1 &&
      (([0,1,2] : List (Fin 3)).filter (M i)) == (([0,1,2] : List (Fin 3)).filter (M j))

theorem union_two_matchings_table :
    (List.range 512).all (fun n =>
      !(allRowsTwo (mat n) && allColsNonempty (mat n)) || (matchingList (mat n)).length ≥ 2) = true := by
  decide

theorem hall_failure_table :
    (List.range 512).all (fun n =>
      !(rowsNonempty (mat n)) ||
      ((matchingList (mat n)).isEmpty == (!(allColsNonempty (mat n)) || singletonTwins (mat n)))) = true := by
  decide

/- A symbolic bridge from an arbitrary matrix to the finite Boolean table. -/
def matrix9 (a b c d e f g h j : Bool) : Matrix := fun u v =>
  if u = 0 then (if v = 0 then a else if v = 1 then b else c)
  else if u = 1 then (if v = 0 then d else if v = 1 then e else f)
  else (if v = 0 then g else if v = 1 then h else j)

theorem matrix9_repr (M : Matrix) :
    matrix9 (M 0 0) (M 0 1) (M 0 2) (M 1 0) (M 1 1) (M 1 2)
      (M 2 0) (M 2 1) (M 2 2) = M := by
  funext u v
  have hu : u = 0 ∨ u = 1 ∨ u = 2 := by omega
  have hv : v = 0 ∨ v = 1 ∨ v = 2 := by omega
  rcases hu with hu | hu | hu <;> rcases hv with hv | hv | hv <;>
    subst u <;> subst v <;> rfl

theorem matrix9_union : ∀ a b c d e f g h j : Bool,
    (!(allRowsTwo (matrix9 a b c d e f g h j) &&
      allColsNonempty (matrix9 a b c d e f g h j)) ||
      (matchingList (matrix9 a b c d e f g h j)).length ≥ 2) = true := by
  decide

theorem arbitrary_union (M : Matrix) :
    (!(allRowsTwo M && allColsNonempty M) || (matchingList M).length ≥ 2) = true := by
  have h := matrix9_union (M 0 0) (M 0 1) (M 0 2) (M 1 0) (M 1 1) (M 1 2)
    (M 2 0) (M 2 1) (M 2 2)
  rwa [matrix9_repr M] at h

theorem matrix9_hall : ∀ a b c d e f g h j : Bool,
    (!(rowsNonempty (matrix9 a b c d e f g h j)) ||
      ((matchingList (matrix9 a b c d e f g h j)).isEmpty ==
      (!(allColsNonempty (matrix9 a b c d e f g h j)) || singletonTwins (matrix9 a b c d e f g h j)))) = true := by
  decide

theorem arbitrary_hall (M : Matrix) :
    (!(rowsNonempty M) || ((matchingList M).isEmpty == (!(allColsNonempty M) || singletonTwins M))) = true := by
  have h := matrix9_hall (M 0 0) (M 0 1) (M 0 2) (M 1 0) (M 1 1) (M 1 2)
    (M 2 0) (M 2 1) (M 2 2)
  rwa [matrix9_repr M] at h

#print axioms pair_collision
#print axioms residual_in_triangle
#print axioms special_blocker_in_triangle
#print axioms auxiliary_blocker
#print axioms auxiliary_not_special
#print axioms grouped_common_blocker
#print axioms fresh_mixed_impossible
#print axioms four_rejectors
#print axioms three_rejectors
#print axioms arbitrary_union
#print axioms arbitrary_hall

end UniformMultiplicity32
