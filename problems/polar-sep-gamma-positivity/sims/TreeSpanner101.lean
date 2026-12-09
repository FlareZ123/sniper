import Std

/-! A rooted increasing labeling of an arbitrary finite tree. Its d edges
    are indexed by their nonroot child (Fin d). The exact coordinate map
    orients each edge from the false side to the true side of a bipartition. -/
namespace TreeSpanner101

variable {d : Nat}

def child (i : Fin d) : Fin (d+1) := i.succ

def zeroV : Fin (d+1) := 0

structure RootedTree (d : Nat) where
  parent : Fin d → Fin (d+1)
  smaller : ∀ i, (parent i).val < (child i).val
  color : Fin (d+1) → Bool
  opposite : ∀ i, color (parent i) ≠ color (child i)

def RootedTree.coord (T : RootedTree d) (f : Fin (d+1) → Int) (i : Fin d) : Int :=
  if T.color (child i) then f (child i) - f (T.parent i)
  else f (T.parent i) - f (child i)

def RootedTree.potential (T : RootedTree d) (x : Fin d → Int) (v : Fin (d+1)) : Int :=
  if h : v.val = 0 then 0 else
    let i : Fin d := ⟨v.val - 1, by omega⟩
    let fp := T.potential x (T.parent i)
    if T.color v then fp + x i else fp - x i
termination_by v.val
decreasing_by
  have hs := T.smaller i
  simp [child, i] at hs
  omega

theorem potential_root (T : RootedTree d) (x : Fin d → Int) : T.potential x zeroV = 0 := by
  rw [RootedTree.potential]
  simp [zeroV]

theorem potential_child (T : RootedTree d) (x : Fin d → Int) (i : Fin d) :
    T.potential x (child i) =
      if T.color (child i) then T.potential x (T.parent i) + x i
      else T.potential x (T.parent i) - x i := by
  rw [RootedTree.potential]
  have h : (child i).val ≠ 0 := by simp [child]
  simp only [dite_eq_right h]
  have hi : (⟨(child i).val - 1, by simp [child]⟩ : Fin d) = i := by
    apply Fin.ext
    simp [child]
  simp only [hi]

theorem coord_potential (T : RootedTree d) (x : Fin d → Int) :
    T.coord (T.potential x) = x := by
  funext i
  unfold RootedTree.coord
  rw [potential_child]
  cases hc : T.color (child i) <;> simp <;> omega

theorem potential_coord (T : RootedTree d) (f : Fin (d+1) → Int) (h0 : f zeroV = 0) :
    T.potential (T.coord f) = f := by
  funext v
  induction hv : v.val using Nat.strongRecOn generalizing v with
  | ind k ih =>
    by_cases hz : v.val = 0
    · have he : v = zeroV := Fin.ext hz
      rw [he, potential_root, h0]
    · let i : Fin d := ⟨v.val - 1, by omega⟩
      have he : child i = v := by
        apply Fin.ext
        simp [child, i]
        omega
      have hp : (T.parent i).val < k := by
        have hs := T.smaller i
        rw [he, hv] at hs
        exact hs
      have hh := ih (T.parent i).val hp (T.parent i) rfl
      rw [← he, potential_child, hh]
      unfold RootedTree.coord
      cases hc : T.color (child i) <;> simp <;> omega

-- Each edge coordinate can also be taken from either endpoint to the other.
def edgeValue (T : RootedTree d) (f : Fin (d+1) → Int) (a b : Fin (d+1)) : Int :=
  if T.color b then f b - f a else f a - f b

theorem edgeValue_symm (T : RootedTree d) (f : Fin (d+1) → Int) (a b : Fin (d+1))
    (h : T.color a ≠ T.color b) : edgeValue T f a b = edgeValue T f b a := by
  cases ha : T.color a <;> cases hb : T.color b <;> simp_all [edgeValue]

-- Pairwise constraints for a path of length 2 become differences, not sums,
-- because the two outer vertices have equal color.
def bound (t x : Int) : Prop := -t ≤ x ∧ x ≤ t

theorem bound_neg (t x : Int) : bound t (-x) ↔ bound t x := by unfold bound; omega

theorem path2 (T : RootedTree d) (f : Fin (d+1) → Int) (u v w : Fin (d+1))
    (huv : T.color u ≠ T.color v) (hvw : T.color v ≠ T.color w) (t : Int) :
    bound t (f u - f w) ↔ bound t (edgeValue T f v u - edgeValue T f v w) := by
  cases hu : T.color u <;> cases hv : T.color v <;> cases hw : T.color w <;>
    simp_all [edgeValue, bound] <;> omega

-- Unordered endpoints of the edge indexed by its child.
def incident (T : RootedTree d) (i : Fin d) (a b : Fin (d+1)) : Prop :=
  (a = T.parent i ∧ b = child i) ∨ (a = child i ∧ b = T.parent i)

theorem incident_opposite (T : RootedTree d) (i : Fin d) (a b : Fin (d+1))
    (h : incident T i a b) : T.color a ≠ T.color b := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact T.opposite i
  · exact Ne.symm (T.opposite i)

theorem incident_coord (T : RootedTree d) (f : Fin (d+1) → Int)
    (i : Fin d) (a b : Fin (d+1)) (h : incident T i a b) :
    edgeValue T f a b = T.coord f i := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · rw [edgeValue_symm T f _ _ (Ne.symm (T.opposite i))]
    rfl

theorem tree_edge (T : RootedTree d) (f : Fin (d+1) → Int) (i : Fin d) (t : Int) :
    bound t (f (child i) - f (T.parent i)) ↔ bound t (T.coord f i) := by
  unfold RootedTree.coord bound
  cases hc : T.color (child i) <;> simp <;> omega

-- H contains precisely the pairs of tree edges whose other endpoints
-- are joined by an extra edge (relation extra on original vertices).
def lineAdj (T : RootedTree d) (extra : Fin (d+1) → Fin (d+1) → Prop)
    (i j : Fin d) : Prop := ∃ u v w, incident T i v u ∧ incident T j v w ∧ extra u w

def GraphLip (T : RootedTree d) (extra : Fin (d+1) → Fin (d+1) → Prop)
    (t : Int) (f : Fin (d+1) → Int) : Prop :=
  (∀ i, bound t (f (child i) - f (T.parent i))) ∧
  ∀ u w, extra u w → bound t (f u - f w)

def ConeLip (T : RootedTree d) (extra : Fin (d+1) → Fin (d+1) → Prop)
    (t : Int) (x : Fin d → Int) : Prop :=
  (∀ i, bound t (x i)) ∧ ∀ i j, lineAdj T extra i j → bound t (x i - x j)

-- The literal tree-2-spanner hypothesis: every non-tree edge has a
-- two-edge path in the tree. No restriction on the total graph order.
theorem constraints_iff (T : RootedTree d) (extra : Fin (d+1) → Fin (d+1) → Prop)
    (hspan : ∀ u w, extra u w → ∃ v i j, incident T i v u ∧ incident T j v w)
    (t : Int) (f : Fin (d+1) → Int) : GraphLip T extra t f ↔ ConeLip T extra t (T.coord f) := by
  constructor
  · rintro ⟨ht, he⟩
    refine ⟨fun i => (tree_edge T f i t).mp (ht i), ?_⟩
    intro i j h
    rcases h with ⟨u, v, w, hi, hj, hw⟩
    have hp := (path2 T f u v w (Ne.symm (incident_opposite T i v u hi))
      (incident_opposite T j v w hj) t).mp (he u w hw)
    rwa [incident_coord T f i v u hi, incident_coord T f j v w hj] at hp
  · rintro ⟨ht, he⟩
    refine ⟨fun i => (tree_edge T f i t).mpr (ht i), ?_⟩
    intro u w hw
    rcases hspan u w hw with ⟨v, i, j, hi, hj⟩
    have hp := he i j ⟨u,v,w,hi,hj,hw⟩
    rw [← incident_coord T f i v u hi, ← incident_coord T f j v w hj] at hp
    exact (path2 T f u v w (Ne.symm (incident_opposite T i v u hi))
      (incident_opposite T j v w hj) t).mpr hp

-- Exact finite-lattice maps and inverse witnesses on their ambient domains.
theorem tree2_lattice_bijection (T : RootedTree d)
    (extra : Fin (d+1) → Fin (d+1) → Prop)
    (hspan : ∀ u w, extra u w → ∃ v i j, incident T i v u ∧ incident T j v w)
    (t : Int) : ∃ F : (Fin (d+1) → Int) → (Fin d → Int),
      ∃ I : (Fin d → Int) → (Fin (d+1) → Int),
      (∀ f, f zeroV = 0 → I (F f) = f) ∧
      (∀ x, (I x) zeroV = 0 ∧ F (I x) = x) ∧
      (∀ f, GraphLip T extra t f ↔ ConeLip T extra t (F f)) :=
  ⟨T.coord, T.potential, fun f h => potential_coord T f h,
   fun x => ⟨potential_root T x, coord_potential T x⟩, constraints_iff T extra hspan t⟩

#print axioms potential_root
#print axioms potential_child
#print axioms coord_potential
#print axioms potential_coord
#print axioms path2
#print axioms incident_coord
#print axioms constraints_iff
#print axioms tree2_lattice_bijection

end TreeSpanner101
