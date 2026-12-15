import Std

namespace RankFour30

/-- A rank-two lower pattern of a coatom obtained inside a large block has
    a retained local interval starting at `p` (inside deletion) or at `p`
    or `p-1` (outside deletion).  The two full-length local intervals, if
    shifted, each have the other's cut strictly in its interior. -/
theorem shifted_full_slices (p L a b : Nat)
    (hL : 2 ≤ L) (ha : a ≤ p ∧ p ≤ a+1) (hb : b ≤ p ∧ p ≤ b+1)
    (hab : a ≠ b) :
    (a < b ∧ b < a+L ∧ b < a+L ∧ a+L < b+L) ∨
    (b < a ∧ a < b+L ∧ a < b+L ∧ b+L < a+L) := by omega

/-- The inside-deleted local slice is contained in the outside-deleted
    full local slice, whichever side loses the single outside position. -/
theorem short_in_full (p L a i : Nat)
    (ha : a ≤ p ∧ p ≤ a+1) (hi : p ≤ i ∧ i < p+(L-1)) :
    a ≤ i ∧ i < a+L := by omega

/-- A cut is an ordering condition between all positions on opposite sides. -/
def Cut (v : Nat → Int) (q : Bool) (n k : Nat) : Prop :=
    ∀ i j, i < k → k ≤ j → j < n → (if q then v i < v j else v j < v i)

def LocalCut (v : Nat → Int) (q : Bool) (start L k : Nat) : Prop :=
    start < k ∧ k < start+L ∧
    ∀ i j, start ≤ i → i < k → k ≤ j → j < start+L →
      (if q then v i < v j else v j < v i)

/-- A global signed cut interior to a retained local interval is a proper
    signed decomposition of that local pattern. -/
theorem cut_restrict (v : Nat → Int) (q : Bool) (n start L k : Nat)
    (h : Cut v q n k) (hin : start < k ∧ k < start+L)
    (bound : start+L ≤ n) : LocalCut v q start L k := by
  refine ⟨hin.1, hin.2, ?_⟩
  intro i j _ hi hj hj'
  exact h i j hi hj (by omega)

/-- The two shifted local patterns cannot both retain their full lengths
    if at least one of them is indecomposable in the root sign. -/
theorem no_shifted_indec (v : Nat → Int) (q : Bool) (n p L a b : Nat)
    (hL : 2 ≤ L) (ha : a ≤ p ∧ p ≤ a+1) (hb : b ≤ p ∧ p ≤ b+1)
    (ba : a+L ≤ n) (bb : b+L ≤ n)
    (ca : Cut v q n a) (ca' : Cut v q n (a+L))
    (cb : Cut v q n b) (cb' : Cut v q n (b+L))
    (hinde : (∀ k, ¬ LocalCut v q a L k) ∨ (∀ k, ¬ LocalCut v q b L k)) : a = b := by
  apply Classical.byContradiction
  intro hab
  rcases shifted_full_slices p L a b hL ha hb hab with h | h
  · have x := cut_restrict v q n a L b cb ⟨h.1,h.2.1⟩ ba
    have y := cut_restrict v q n b L (a+L) ca' ⟨h.2.2.1,h.2.2.2⟩ bb
    exact hinde.elim (fun h => h b x) (fun h => h (a+L) y)
  · have x := cut_restrict v q n b L a ca ⟨h.1,h.2.1⟩ bb
    have y := cut_restrict v q n a L (b+L) cb' ⟨h.2.2.1,h.2.2.2⟩ ba
    exact hinde.elim (fun h => h (b+L) y) (fun h => h a x)

/-- Abstract graph connectedness; the graph can contain nonliteral coatom
    edges. A connected hub dominating all remaining required vertices
    connects the whole required set. -/
inductive Path {A : Type} (adj : A → A → Prop) : A → A → Prop
  | refl (a) : Path adj a a
  | cons {a b c} : adj a b → Path adj b c → Path adj a c

theorem path_append {A : Type} {adj : A → A → Prop} {a b c : A}
    (p : Path adj a b) (r : Path adj b c) : Path adj a c := by
  induction p with
  | refl => exact r
  | cons h _ ih => exact .cons h (ih r)

theorem hub_connect {A : Type} (adj : A → A → Prop) (S H : A → Prop)
    (sym : ∀ a b, adj a b → adj b a)
    (sub : ∀ a, H a → S a)
    (hub : ∀ a b, H a → H b → Path (fun x y => S x ∧ S y ∧ adj x y) a b)
    (dom : ∀ a, S a → ∃ h, H h ∧ (a = h ∨ adj a h))
    {a b : A} (ha : S a) (hb : S b) :
    Path (fun x y => S x ∧ S y ∧ adj x y) a b := by
  obtain ⟨u, hu, au⟩ := dom a ha
  obtain ⟨v, hv, bv⟩ := dom b hb
  have p : Path (fun x y => S x ∧ S y ∧ adj x y) a u := by
    rcases au with e | e
    · subst u; exact .refl _
    · exact .cons ⟨ha, sub u hu, e⟩ (.refl _)
  have r : Path (fun x y => S x ∧ S y ∧ adj x y) v b := by
    rcases bv with e | e
    · subst v; exact .refl _
    · exact .cons ⟨sub v hv, hb, sym b v e⟩ (.refl _)
  exact path_append p (path_append (hub u v hu hv) r)

#print axioms shifted_full_slices
#print axioms short_in_full
#print axioms no_shifted_indec
#print axioms hub_connect
end RankFour30
