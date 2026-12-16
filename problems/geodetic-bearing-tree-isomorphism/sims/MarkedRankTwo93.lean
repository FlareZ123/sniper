import Std

namespace MarkedRankTwo93

-- The nontrivial case of the rooted pruning-orbit induction:
-- two different branches can compensate only if their originals and
-- their pruned forms agree separately.
theorem prune_swap {α : Type} (sz : α → Nat) (x y xp yp : α)
    (hx : sz xp < sz x) (hy : sz yp < sz y)
    (h : [xp,y].Perm [x,yp]) : x=y ∧ xp=yp := by
  have hm : x ∈ [xp,y] := h.symm.mem_iff.mp (by simp)
  simp at hm
  rcases hm with he | he
  · subst x
    omega
  · subst y
    have hp : [x,xp].Perm [x,yp] := (List.Perm.swap xp x []).trans h
    have hq := List.Perm.cons_inv hp
    have hmem : xp ∈ [yp] := hq.mem_iff.mp (by simp)
    exact ⟨rfl, by simpa using hmem⟩

-- A proper descendant subtree is strictly smaller than its whole tail.
-- At the deeper graft level, an unequal largest tail cannot be supplied
-- by a proper descendant of either original tail.
theorem equal_tail_sizes (P Q : List Nat) (d e : Nat)
    (hp : ∀ x ∈ P, x<d) (_hq : ∀ x ∈ Q, x<e)
    (h : (P++[e]).Perm (Q++[d])) : d=e := by
  have hd : d ∈ P++[e] := h.symm.mem_iff.mp (by simp)
  have he : e ∈ Q++[d] := h.mem_iff.mp (by simp)
  simp only [List.mem_append, List.mem_singleton] at hd he
  rcases hd with hd | hd
  · have := hp d hd
    omega
  · exact hd

-- Reattaching the opposite tail of an odd cycle at depth h+1 removes
-- its root at the first changed depth h+1-j. Equality gives equal j.
theorem projection_from_first_depth (h j k first : Nat)
    (hj : 1 ≤ j ∧ j ≤ h) (hk : 1 ≤ k ∧ k ≤ h)
    (h1 : first=h+1-j) (h2 : first=h+1-k) : j=k := by omega

-- In a tree formed by joining two e-vertex trees, an internal edge
-- of either half separates a proper subtree of size less than e.
theorem balanced_edge_unique (e a b : Nat)
    (ha : a<e) (hab : a+b=2*e) : b>e ∧ a≠b := by omega

-- The first new local card moves an entire endpoint subtree down by
-- one edge. Its size increases the sum of depths strictly.
theorem first_change_strict (old moved new : Nat) (hm : 0<moved)
    (h : new=old+moved) : old<new := by omega

-- The first moved endpoint was at distance qdepth+h from the marker.
theorem half_length_from_first_level (qdepth h h' first : Nat)
    (h1 : first=qdepth+h) (h2 : first=qdepth+h') : h=h' := by omega

-- The two earliest cards give a two-element multiset, so orientations
-- either agree or are both swapped.
theorem two_card_match {α : Type} (a b c d : α)
    (h : [a,b].Perm [c,d]) : (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have hm : a ∈ [c,d] := h.mem_iff.mp (by simp)
  simp at hm
  rcases hm with he | he
  · subst c
    have hh := List.Perm.cons_inv h
    have hb : b ∈ [d] := hh.mem_iff.mp (by simp)
    exact Or.inl ⟨rfl, by simpa using hb⟩
  · subst d
    have hh : [a,b].Perm [a,c] := h.trans (List.Perm.swap a c [])
    have hb : b ∈ [c] := (List.Perm.cons_inv hh).mem_iff.mp (by simp)
    exact Or.inr ⟨rfl, by simpa using hb⟩

-- Under swapped assignments the backgrounds cancel; the joined
-- subtree is identified by its rooted type at the corresponding depth.
theorem cancel_background {α : Type} (bg : List α) (j j' : α)
    (h : (bg++[j]).Perm (bg++[j'])) : j=j' := by
  induction bg with
  | nil =>
    have hh : j ∈ [j'] := (by simpa using h : [j].Perm [j']).mem_iff.mp (by simp)
    simpa using hh
  | cons a bg ih => exact ih (List.Perm.cons_inv h)

-- A sufficiently long genuine leaf chain dominates all distances
-- inside the reduced graph, permitting the marked deck extraction.
theorem orient_tail (ell m inside outside : Nat) (h : m≤ell)
    (hi : inside<m) (ho : ell≤outside) : inside<outside := by omega

#print axioms prune_swap
#print axioms equal_tail_sizes
#print axioms projection_from_first_depth
#print axioms balanced_edge_unique
#print axioms first_change_strict
#print axioms half_length_from_first_level
#print axioms two_card_match
#print axioms cancel_background
#print axioms orient_tail
end MarkedRankTwo93
