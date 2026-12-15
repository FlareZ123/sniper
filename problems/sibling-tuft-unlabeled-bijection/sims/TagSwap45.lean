universe u
inductive Tag where
  | none
  | s (k : Nat)
  | t (k : Nat)
  deriving DecidableEq, Repr
namespace Tag
def swap : Tag → Tag
  | .none => .none
  | .s k => .t k
  | .t k => .s k
def isS : Tag → Prop
  | .s _ => True
  | _ => False
def isT : Tag → Prop
  | .t _ => True
  | _ => False
def forbiddenSingleton : Tag → Prop
  | .s 1 => True
  | .t 1 => True
  | _ => False
theorem swap_swap (x : Tag) : swap (swap x) = x := by
  cases x <;> rfl
theorem swap_none_iff (x : Tag) : swap x = .none ↔ x = .none := by
  cases x <;> simp [swap]
theorem isT_swap_iff_isS (x : Tag) : isT (swap x) ↔ isS x := by
  cases x <;> simp [swap, isT, isS]
theorem isS_swap_iff_isT (x : Tag) : isS (swap x) ↔ isT x := by
  cases x <;> simp [swap, isT, isS]
theorem forbiddenSingleton_swap_iff (x : Tag) :
    forbiddenSingleton (swap x) ↔ forbiddenSingleton x := by
  cases x with
  | none => simp [swap, forbiddenSingleton]
  | s k => cases k with
    | zero => simp [swap, forbiddenSingleton]
    | succ k => cases k with
      | zero => simp [swap, forbiddenSingleton]
      | succ k => simp [swap, forbiddenSingleton]
  | t k => cases k with
    | zero => simp [swap, forbiddenSingleton]
    | succ k => cases k with
      | zero => simp [swap, forbiddenSingleton]
      | succ k => simp [swap, forbiddenSingleton]
end Tag
/-- sib u v means distinct vertices with equal closed neighborhoods.
    leaf u v means u is an untagged leaf whose unique neighbor is v.
    These predicates carry the graph-theoretic side conditions. -/
def ValidDecoration {V : Type u} (sib leaf : V → V → Prop)
    (isolated : V → Prop) (tag : V → Tag) : Prop :=
  (∀ v, isolated v → Tag.forbiddenSingleton (tag v)) ∧
  (∀ u v, sib u v → u ≠ v → (Tag.isT (tag u) ∨ Tag.isT (tag v))) ∧
  (∀ u v, leaf u v → tag u = .none → Tag.isS (tag v))
def SwapClosed {V : Type u} (sib leaf : V → V → Prop) (tag : V → Tag) : Prop :=
  (∀ u v, sib u v → u ≠ v → (Tag.isS (tag u) ∨ Tag.isS (tag v))) ∧
  (∀ u v, ¬ (leaf u v ∧ tag u = .none))
theorem valid_swap_iff_swapClosed {V : Type u} (sib leaf : V → V → Prop)
    (isolated : V → Prop) (tag : V → Tag) :
    (ValidDecoration sib leaf isolated tag ∧
      ValidDecoration sib leaf isolated (fun v => Tag.swap (tag v))) ↔
    (ValidDecoration sib leaf isolated tag ∧ SwapClosed sib leaf tag) := by
  constructor
  · rintro ⟨hvalid, hswap⟩
    rcases hvalid with ⟨hi, hsib, hleaf⟩
    rcases hswap with ⟨hi', hsib', hleaf'⟩
    refine ⟨⟨hi, hsib, hleaf⟩, ?_⟩
    constructor
    · intro u v huv hne
      have ht := hsib' u v huv hne
      simpa only [Tag.isT_swap_iff_isS] using ht
    · intro u v hpair
      have hnone : tag u = Tag.none := hpair.2
      have hs := hleaf u v hpair.1 hnone
      have ht := hleaf' u v hpair.1 ((Tag.swap_none_iff (tag u)).2 hnone)
      have htT : Tag.isT (tag v) := (Tag.isS_swap_iff_isT (tag v)).mp ht
      cases hv : tag v <;> simp [Tag.isS, Tag.isT, hv] at hs htT
  · rintro ⟨hvalid, hclosed⟩
    rcases hvalid with ⟨hi, hsib, hleaf⟩
    rcases hclosed with ⟨hsibS, hnoLeaf⟩
    refine ⟨⟨hi, hsib, hleaf⟩, ?_⟩
    constructor
    · intro v hv
      simpa only [Tag.forbiddenSingleton_swap_iff] using hi v hv
    · constructor
      · intro u v huv hne
        have hs := hsibS u v huv hne
        simpa only [Tag.isT_swap_iff_isS] using hs
      · intro u v huv hnone
        have hnone' : tag u = Tag.none := (Tag.swap_none_iff (tag u)).mp hnone
        exact (hnoLeaf u v ⟨huv, hnone'⟩).elim


/-- Concrete simple-graph predicates used to instantiate the abstract theorem. -/
def ClosedNeighborhoodEq {V : Type u} (adj : V → V → Prop) (u v : V) : Prop :=
  ∀ w, (w = u ∨ adj u w) ↔ (w = v ∨ adj v w)

def IsolatedBy {V : Type u} (adj : V → V → Prop) (v : V) : Prop :=
  ∀ w, ¬ adj v w

def HasUniqueNeighbor {V : Type u} (adj : V → V → Prop) (u v : V) : Prop :=
  adj u v ∧ ∀ w, adj u w → w = v

theorem valid_swap_iff_graphCriteria {V : Type u} (adj : V → V → Prop)
    (tag : V → Tag) :
    (ValidDecoration (ClosedNeighborhoodEq adj) (HasUniqueNeighbor adj)
        (IsolatedBy adj) tag ∧
      ValidDecoration (ClosedNeighborhoodEq adj) (HasUniqueNeighbor adj)
        (IsolatedBy adj) (fun v => Tag.swap (tag v))) ↔
    (ValidDecoration (ClosedNeighborhoodEq adj) (HasUniqueNeighbor adj)
        (IsolatedBy adj) tag ∧
      SwapClosed (ClosedNeighborhoodEq adj) (HasUniqueNeighbor adj) tag) := by
  exact valid_swap_iff_swapClosed (ClosedNeighborhoodEq adj)
    (HasUniqueNeighbor adj) (IsolatedBy adj) tag


theorem swapClosed_invariant {V : Type u} (sib leaf : V → V → Prop)
    (isolated : V → Prop) (tag : V → Tag)
    (hvalid : ValidDecoration sib leaf isolated tag)
    (hclosed : SwapClosed sib leaf tag) :
    SwapClosed sib leaf (fun v => Tag.swap (tag v)) := by
  rcases hvalid with ⟨hi, hsib, hleaf⟩
  rcases hclosed with ⟨hsibS, hnoLeaf⟩
  constructor
  · intro u v huv hne
    have ht := hsib u v huv hne
    simpa only [Tag.isS_swap_iff_isT] using ht
  · intro u v hpair
    have hnone : tag u = Tag.none := (Tag.swap_none_iff (tag u)).mp hpair.2
    exact (hnoLeaf u v ⟨hpair.1, hnone⟩).elim
