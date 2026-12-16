import Std

/-! Graph-theoretic necessary conditions used by the exact-square search.
    No finite enumeration or game-specific source correspondence is claimed here. -/
namespace DominoResidualDirector

variable {V : Type} (adj : V → V → Prop)

def Walk (n : Nat) (v : Fin (n+1) → V) : Prop :=
  ∀ (j : Nat) (h : j < n), adj (v ⟨j, by omega⟩) (v ⟨j+1, by omega⟩)

def InImage (n : Nat) (v : Fin (n+1) → V) (x : V) : Prop :=
  ∃ i, v i = x

def AtMostOneNeighbor (n : Nat) (v : Fin (n+1) → V) (x : V) : Prop :=
  ∀ a b, InImage n v a → InImage n v b → adj x a → adj x b → a = b

theorem internal_two_neighbors (n : Nat) (v : Fin (n+1) → V)
    (inj : Function.Injective v) (sym : ∀ a b, adj a b → adj b a)
    (walk : Walk adj n v) (i : Fin (n+1)) (hpos : 0 < i.val) (hlt : i.val < n) :
    ∃ a b, InImage n v a ∧ InImage n v b ∧ adj (v i) a ∧ adj (v i) b ∧ a ≠ b := by
  let p : Fin (n+1) := ⟨i.val-1, by omega⟩
  let q : Fin (n+1) := ⟨i.val+1, by omega⟩
  have hp := walk (i.val-1) (by omega)
  have hq := walk i.val hlt
  have he : (⟨i.val-1+1, by omega⟩ : Fin (n+1)) = i := by
    apply Fin.ext
    simp
    omega
  rw [he] at hp
  refine ⟨v p,v q,⟨p,rfl⟩,⟨q,rfl⟩,sym _ _ hp,hq,?_⟩
  intro h
  have e := congrArg Fin.val (inj h)
  change i.val-1=i.val+1 at e
  omega

theorem leaf_only_endpoint (n : Nat) (v : Fin (n+1) → V)
    (inj : Function.Injective v) (sym : ∀ a b, adj a b → adj b a)
    (walk : Walk adj n v) (i : Fin (n+1)) (hpos : 0 < i.val)
    (leaf : AtMostOneNeighbor adj n v (v i)) : i.val = n := by
  by_cases h : i.val = n
  · exact h
  · have hlt : i.val < n := by omega
    obtain ⟨a,b,ha,hb,hxa,hxb,hne⟩ := internal_two_neighbors adj n v inj sym walk i hpos hlt
    exact False.elim (hne (leaf a b ha hb hxa hxb))

theorem at_most_one_leaf_away_from_start (n : Nat) (v : Fin (n+1) → V)
    (inj : Function.Injective v) (sym : ∀ a b, adj a b → adj b a)
    (walk : Walk adj n v) (i j : Fin (n+1)) (hi : 0 < i.val) (hj : 0 < j.val)
    (li : AtMostOneNeighbor adj n v (v i)) (lj : AtMostOneNeighbor adj n v (v j)) :
    i = j := by
  apply Fin.ext
  rw [leaf_only_endpoint adj n v inj sym walk i hi li,
      leaf_only_endpoint adj n v inj sym walk j hj lj]

theorem no_isolated_vertex (n : Nat) (v : Fin (n+1) → V)
    (sym : ∀ a b, adj a b → adj b a) (walk : Walk adj n v)
    (hn : 0 < n) (i : Fin (n+1)) : ∃ a, InImage n v a ∧ adj (v i) a := by
  by_cases h : i.val < n
  · let q : Fin (n+1) := ⟨i.val+1, by omega⟩
    exact ⟨v q,⟨q,rfl⟩,walk i.val h⟩
  · let p : Fin (n+1) := ⟨i.val-1, by omega⟩
    have hp := walk (i.val-1) (by omega)
    have he : (⟨i.val-1+1, by omega⟩ : Fin (n+1)) = i := by
      apply Fin.ext
      simp
      omega
    rw [he] at hp
    exact ⟨v p,⟨p,rfl⟩,sym _ _ hp⟩

#print axioms internal_two_neighbors
#print axioms leaf_only_endpoint
#print axioms at_most_one_leaf_away_from_start
#print axioms no_isolated_vertex
end DominoResidualDirector
