import Std
set_option autoImplicit false

namespace PowerLogic96

-- Every strictly increasing self-map of an n-element chain is the identity.
theorem increasing_lower (n : Nat) (f : Fin n → Fin n)
    (hf : ∀ i j, i.val < j.val → (f i).val < (f j).val) :
    ∀ i : Fin n, i.val ≤ (f i).val := by
  intro i
  have aux : ∀ k (hk : k < n), k ≤ (f ⟨k, hk⟩).val := by
    intro k
    induction k with
    | zero => intro hk; omega
    | succ k ih =>
      intro hk
      have hk' : k < n := by omega
      have h := ih hk'
      have hs := hf ⟨k,hk'⟩ ⟨k+1,hk⟩ (by simp)
      omega
  exact aux i.val i.isLt

theorem increasing_upper (n : Nat) (f : Fin n → Fin n)
    (hf : ∀ i j, i.val < j.val → (f i).val < (f j).val) :
    ∀ i : Fin n, (f i).val ≤ i.val := by
  intro i
  let rev : Fin n → Fin n := fun j => ⟨n-1-j.val, by omega⟩
  let g : Fin n → Fin n := fun j => rev (f (rev j))
  have hg : ∀ a b : Fin n, a.val < b.val → (g a).val < (g b).val := by
    intro a b hab
    have hr : (rev b).val < (rev a).val := by
      dsimp [rev]
      omega
    have h := hf (rev b) (rev a) hr
    dsimp [g,rev] at *
    omega
  have hl := increasing_lower n g hg (rev i)
  have he : rev (rev i) = i := by
    apply Fin.ext
    dsimp [rev]
    omega
  change (rev i).val ≤ (rev (f (rev (rev i)))).val at hl
  rw [he] at hl
  dsimp [rev] at hl
  omega

theorem increasing_identity (n : Nat) (f : Fin n → Fin n)
    (hf : ∀ i j, i.val < j.val → (f i).val < (f j).val) :
    ∀ i, f i = i := by
  intro i
  apply Fin.ext
  exact Nat.le_antisymm (increasing_upper n f hf i) (increasing_lower n f hf i)

-- The FO constraints on a monadic set of the square: totality, functionality,
-- and order preservation. Surjectivity is redundant on equal finite chains.
def MonotoneGraph {n : Nat} (D : Fin n → Fin n → Prop) : Prop :=
  (∀ i, ∃ j, D i j) ∧
  (∀ i j k, D i j → D i k → j = k) ∧
  (∀ i j k l, D i j → D k l → i.val < k.val → j.val < l.val)

theorem graph_diagonal {n : Nat} (D : Fin n → Fin n → Prop)
    (h : MonotoneGraph D) :
    ∀ i j, D i j ↔ i = j := by
  classical
  let f : Fin n → Fin n := fun i => Classical.choose (h.1 i)
  have hf : ∀ i, D i (f i) := fun i => Classical.choose_spec (h.1 i)
  have hinc : ∀ i k, i.val < k.val → (f i).val < (f k).val :=
    fun i k hik => h.2.2 i (f i) k (f k) (hf i) (hf k) hik
  have hfix := increasing_identity n f hinc
  intro i j
  constructor
  · intro hij
    have he := h.2.1 i j (f i) hij (hf i)
    rw [hfix i] at he
    exact he.symm
  · intro hij
    have hi := hf i
    rw [hfix i] at hi
    simpa only [← hij] using hi

theorem diagonal_witness (n : Nat) :
    MonotoneGraph (fun (i j : Fin n) => i = j) := by
  refine ⟨fun i => ⟨i,rfl⟩, ?_, ?_⟩
  · intro i j k hj hk
    exact hj.symm.trans hk
  · intro i j k l hij hkl hik
    simpa [← hij, ← hkl] using hik

theorem cross_compare {n : Nat} (D : Fin n → Fin n → Prop)
    (h : MonotoneGraph D) (i j : Fin n) :
    (∃ q, D i q ∧ q.val < j.val) ↔ i.val < j.val := by
  constructor
  · rintro ⟨q,hq,hlt⟩
    have he := (graph_diagonal D h i q).mp hq
    simpa [he] using hlt
  · intro hij
    exact ⟨i,(graph_diagonal D h i i).mpr rfl,hij⟩

#print axioms increasing_lower
#print axioms increasing_upper
#print axioms increasing_identity
#print axioms graph_diagonal
#print axioms diagonal_witness
#print axioms cross_compare

end PowerLogic96
