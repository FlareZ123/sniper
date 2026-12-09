import Std

namespace MagmaticTreeContexts

inductive Tree where
  | leaf (label : Nat)
  | fork (left right : Tree)
  deriving DecidableEq, Repr

def Tree.leaves : Tree → Nat
  | .leaf _ => 1
  | .fork a b => a.leaves + b.leaves

theorem Tree.leaves_pos (t : Tree) : 0 < t.leaves := by
  induction t with
  | leaf i => simp [leaves]
  | fork a b ha hb => simp [leaves]; omega

inductive Context where
  | hole
  | left (c : Context) (sibling : Tree)
  | right (sibling : Tree) (c : Context)
  deriving DecidableEq, Repr

def Context.otherLeaves : Context → Nat
  | .hole => 0
  | .left c t => c.otherLeaves + t.leaves
  | .right t c => t.leaves + c.otherLeaves

def Context.fill : Context → Tree → Tree
  | .hole, t => t
  | .left c r, t => .fork (c.fill t) r
  | .right l c, t => .fork l (c.fill t)

theorem Context.leaves_fill (c : Context) (t : Tree) :
    (c.fill t).leaves = c.otherLeaves + t.leaves := by
  induction c with
  | hole => simp [fill, otherLeaves]
  | left c s ih => simp [fill, otherLeaves, Tree.leaves, ih]; omega
  | right s c ih => simp [fill, otherLeaves, Tree.leaves, ih]; omega

theorem Context.nonhole_positive (c : Context) (h : c ≠ .hole) : 0 < c.otherLeaves := by
  cases c with
  | hole => contradiction
  | left c s => have hs := s.leaves_pos; simp [otherLeaves]; omega
  | right s c => have hs := s.leaves_pos; simp [otherLeaves]; omega

theorem Context.fill_injective (c : Context) (t u : Tree) (h : c.fill t = c.fill u) : t = u := by
  induction c with
  | hole => exact h
  | left c s ih => simp [fill] at h; exact ih h
  | right s c ih => simp [fill] at h; exact ih h

/-- A tree of size less than 2k has at most one subtree of size k.
    Equality of filled trees therefore identifies both the word and the context. -/
theorem Context.large_subtree_unique (c d : Context) (t u : Tree) (k : Nat)
    (ht : t.leaves = k) (hu : u.leaves = k)
    (hsmall : (c.fill t).leaves < 2*k)
    (h : c.fill t = d.fill u) : c = d ∧ t = u := by
  induction c generalizing d with
  | hole =>
    cases d with
    | hole => exact ⟨rfl,h⟩
    | left d s =>
      have hp := s.leaves_pos
      have he := congrArg Tree.leaves h
      simp [fill, Tree.leaves, leaves_fill] at he
      omega
    | right s d =>
      have hp := s.leaves_pos
      have he := congrArg Tree.leaves h
      simp [fill, Tree.leaves, leaves_fill] at he
      omega
  | left c s ih =>
    cases d with
    | hole =>
      have hp := s.leaves_pos
      have he := congrArg Tree.leaves h
      simp [fill, Tree.leaves, leaves_fill] at he
      omega
    | left d r =>
      simp [fill] at h
      have hsmall' : (c.fill t).leaves < 2*k := by
        simp [fill, Tree.leaves] at hsmall
        omega
      obtain ⟨hcd,htu⟩ := ih d hsmall' h.1
      exact ⟨by rw [hcd,h.2],htu⟩
    | right r d =>
      simp [fill] at h
      have he := congrArg Tree.leaves h.2
      simp [fill, Tree.leaves, leaves_fill] at hsmall he
      omega
  | right s c ih =>
    cases d with
    | hole =>
      have hp := s.leaves_pos
      have he := congrArg Tree.leaves h
      simp [fill, Tree.leaves, leaves_fill] at he
      omega
    | left d r =>
      simp [fill] at h
      have he := congrArg Tree.leaves h.1
      simp [fill, Tree.leaves, leaves_fill] at hsmall he
      omega
    | right r d =>
      simp [fill] at h
      have hsmall' : (c.fill t).leaves < 2*k := by
        simp [fill, Tree.leaves] at hsmall
        omega
      obtain ⟨hcd,htu⟩ := ih d hsmall' h.2
      exact ⟨by rw [hcd,h.1],htu⟩

/-- Every context of a fixed length has a distinct fill by a sufficiently large word. -/
theorem Context.large_context_injective (c d : Context) (t : Tree)
    (hsmall : (c.fill t).leaves < 2*t.leaves) (h : c.fill t = d.fill t) : c=d :=
  (large_subtree_unique c d t t t.leaves rfl rfl hsmall h).1

/-- Root split coordinates are pairwise independent, regardless of size. -/
theorem root_pair_unique (a b c d : Tree) (h : Tree.fork a b = Tree.fork c d) :
    a = c ∧ b = d := by simpa using h

/-- Odd-cutoff coordinates use a fixed last leaf and are also pairwise distinct. -/
theorem padded_pair_unique (a b c d : Tree) (i : Nat)
    (h : Tree.fork (.fork a b) (.leaf i) = Tree.fork (.fork c d) (.leaf i)) :
    a = c ∧ b = d := by simpa using h

#print axioms Context.leaves_fill
#print axioms Context.nonhole_positive
#print axioms Context.fill_injective
#print axioms Context.large_subtree_unique
#print axioms Context.large_context_injective
#print axioms root_pair_unique
#print axioms padded_pair_unique

end MagmaticTreeContexts
