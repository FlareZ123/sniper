import Std
import Std.Tactic

/-! Independent root-level reconstruction of A12's graph fibers.
The row-to-root and real-series bridges are supplied in the review manuscript.
These statements are all for arbitrary infinite Nat-indexed states. -/
namespace GraphReview64
abbrev Root := Nat → Bool
abbrev Edge := Nat → Nat → Prop

def pos (a b : Root) (i : Nat) : Prop := a i = false ∧ b i = true
def neg (a b : Root) (i : Nat) : Prop := a i = true ∧ b i = false

def Compatible (G : Edge) (a b : Root) : Prop :=
  (∀ i j, pos a b i → pos a b j → i = j) ∧
  (∀ i j, neg a b i → neg a b j → i = j) ∧
  (∀ i j, i ≠ j → a i ≠ b i → a j ≠ b j → G i j)

noncomputable def mark (p : Nat → Prop) : Option Nat := by
  classical
  exact if h : ∃ i, p i then some (Classical.choose h) else none

-- The exact set of marked indices is recoverable under the uniqueness hypothesis.
theorem mark_spec (p : Nat → Prop) (h : ∀ i j, p i → p j → i = j) (i : Nat) :
    mark p = some i ↔ p i := by
  classical
  unfold mark
  split
  · rename_i e
    have hc := Classical.choose_spec e
    constructor
    · intro he; simp at he; rw [← he]; exact hc
    · intro hi; have hci := h _ _ hc hi; simp [hci]
  · rename_i e
    constructor
    · intro he; contradiction
    · intro hi; exact False.elim (e ⟨i,hi⟩)

noncomputable def code (a b : Root) : Option Nat × Option Nat := (mark (pos a b), mark (neg a b))

theorem code_injective (G : Edge) (a b c : Root)
    (hb : Compatible G a b) (hc : Compatible G a c) (h : code a b = code a c) : b = c := by
  funext i
  have hp := congrArg Prod.fst h
  have hn := congrArg Prod.snd h
  have hp' : pos a b i ↔ pos a c i := by rw [← mark_spec _ hb.1, ← mark_spec _ hc.1]; exact congrArg (fun x => x = some i) hp |>.to_iff
  have hn' : neg a b i ↔ neg a c i := by rw [← mark_spec _ hb.2.1, ← mark_spec _ hc.2.1]; exact congrArg (fun x => x = some i) hn |>.to_iff
  cases ha : a i <;> cases hbi : b i <;> cases hci : c i <;> simp [pos,neg,ha,hbi,hci] at *

-- If the graph is a union of cliques, differences from the base must all
-- lie in one block, using comparison of TWO alternatives rather than
-- merely the comparisons with the base.
theorem common_block (block : Nat → Nat) (a b c : Root)
    (hab : Compatible (fun i j => block i = block j) a b)
    (hac : Compatible (fun i j => block i = block j) a c)
    (hbc : Compatible (fun i j => block i = block j) b c)
    {i j : Nat} (hi : a i ≠ b i) (hj : a j ≠ c j) : block i = block j := by
  apply Classical.byContradiction
  intro hne
  have hij : i ≠ j := by intro h; exact hne (congrArg block h)
  have hbj : a j = b j := by
    apply Classical.byContradiction; intro hj'; exact hne (hab.2.2 i j hij hi hj')
  have hci : a i = c i := by
    apply Classical.byContradiction; intro hi'; exact hne (hac.2.2 i j hij hi' hj)
  have hi' : b i ≠ c i := by intro he; exact hi (hci.trans he.symm)
  have hj' : b j ≠ c j := by intro he; exact hj (hbj.trans he)
  exact hne (hbc.2.2 i j hij hi' hj')

-- Encode the root restriction on a finite block by a finite prefix;
-- the boundedness hypothesis may be obtained by choosing the block endpoint.
theorem finite_prefix_injective (block : Nat → Nat) (a b c : Root) (B N : Nat)
    (hb : ∀ i, a i ≠ b i → block i = B) (hc : ∀ i, a i ≠ c i → block i = B)
    (hfinite : ∀ i, block i = B → i < N)
    (hpre : ∀ i : Fin N, b i.val = c i.val) : b = c := by
  funext i
  by_cases hi : i < N
  · exact hpre ⟨i,hi⟩
  · have hb' : a i = b i := by apply Classical.byContradiction; intro h; exact hi (hfinite i (hb i h))
    have hc' : a i = c i := by apply Classical.byContradiction; intro h; exact hi (hfinite i (hc i h))
    exact hb'.symm.trans hc'

-- General clique classification: distinguish swaps from singleton moves.
-- Any two swaps must share at least one of their indices.
def swap (a b : Root) (i j : Nat) : Prop :=
  pos a b i ∧ neg a b j ∧ ∀ k, k ≠ i → k ≠ j → a k = b k

theorem swap_shared_index (G : Edge) (a b c : Root) {i j k l : Nat}
    (hb : swap a b i j) (hc : swap a c k l) (hbc : Compatible G b c) : i = k ∨ j = l := by
  by_cases hik : i = k
  · exact Or.inl hik
  by_cases hjl : j = l
  · exact Or.inr hjl
  have hil : i ≠ l := by intro he; subst l; have := hb.1.1; have := hc.2.1.1; simp_all
  have hjk : j ≠ k := by intro he; subst k; have := hb.2.1.1; have := hc.1.1; simp_all
  have hi : neg b c i := ⟨hb.1.2, (hc.2.2 i hik hil).symm.trans hb.1.1⟩
  have hl : neg b c l := ⟨(hb.2.2 l (Ne.symm hil) (Ne.symm hjl)).symm.trans hc.2.1.1, hc.2.1.2⟩
  exact False.elim (hil (hbc.2.1 i l hi hl))

-- The common-added-index star follows purely from the preceding pairwise rule.
theorem star (S : Nat → Nat → Prop)
    (h : ∀ i j k l, S i j → S k l → i = k ∨ j = l)
    {i j k : Nat} (hj : S i j) (hk : S i k) (hjk : j ≠ k) :
    ∀ x y, S x y → x = i := by
  intro x y hs
  by_cases hxi : x = i
  · exact hxi
  have hyj := (h x y i j hs hj).resolve_left hxi
  have hyk := (h x y i k hs hk).resolve_left hxi
  exact False.elim (hjk (hyj.symm.trans hyk))

#print axioms mark_spec
#print axioms code_injective
#print axioms common_block
#print axioms finite_prefix_injective
#print axioms swap_shared_index
#print axioms star
end GraphReview64
