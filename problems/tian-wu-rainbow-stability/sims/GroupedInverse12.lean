import Std

/-! Independent literal cross-fiber and product-component bridge for the
rainbow inverse lemma. No measure inequality is postulated as a theorem. -/
namespace GroupedInverse12

variable {E Y G L : Type}

def groupFiber (group : E → G) (H : E → Y → L → Prop)
    (g : G) (y : Y) (l : L) : Prop := ∃ e, group e=g ∧ H e y l

def genuineNonempty (gen : L → Prop) (P : L → Prop) : Prop := ∃ l, P l ∧ gen l

def bad (gen : L → Prop) (P : L → Prop) : Prop :=
  (∃ l, P l ∧ ¬gen l) ∨ (∃ a b, P a ∧ P b ∧ a≠b)

def singleton (gen : L → Prop) (P : L → Prop) (l : L) : Prop :=
  gen l ∧ P l ∧ ∀ x, P x → x=l

def Cross (gen : L → Prop) (P Q : L → Prop) : Prop :=
  ∀ a b, P a → Q b → a=b ∧ gen a

theorem literal_cross_fibers (gen : L → Prop) (group : E → G)
    (adj : G → G → Prop) (misE : E → E → Prop) (misY : Y → Y → Prop)
    (H : E → Y → L → Prop)
    (hgroup : ∀ e f, adj (group e) (group f) → misE e f)
    (hinter : ∀ e f y z a b, H e y a → H f z b → misE e f → misY y z → a=b ∧ gen a)
    (g h : G) (y z : Y) (ha : adj g h) (hy : misY y z) :
    Cross gen (groupFiber group H g y) (groupFiber group H h z) := by
  intro a b ⟨e,he,hea⟩ ⟨f,hf,hfb⟩
  exact hinter e f y z a b hea hfb (hgroup e f (by simpa [he,hf] using ha)) hy

theorem bad_cross_empty (gen : L → Prop) (P Q : L → Prop)
    (hc : Cross gen P Q) (hb : bad gen P) : ∀ x, ¬Q x := by
  intro x hx
  rcases hb with ⟨l,hl,hng⟩ | ⟨a,b,ha,hb,hn⟩
  · exact hng (hc l x hl hx).2
  · exact hn ((hc a x ha hx).1.trans (hc b x hb hx).1.symm)

theorem cross_genuine_singletons (gen : L → Prop) (P Q : L → Prop)
    (hc : Cross gen P Q) (hp : ∃ a, P a) (hq : ∃ b, Q b) :
    ∃ l, singleton gen P l ∧ singleton gen Q l := by
  obtain ⟨a,ha⟩ := hp
  obtain ⟨b,hb⟩ := hq
  obtain ⟨he,hg⟩ := hc a b ha hb
  refine ⟨a, ⟨hg,ha,?_⟩, ⟨hg,he.symm ▸ hb,?_⟩⟩
  · intro x hx; exact (hc x b hx hb).1.trans he.symm
  · intro x hx; exact (hc a x ha hx).1.symm

theorem singleton_cross_nonempty (gen : L → Prop) (P Q : L → Prop)
    (hc : Cross gen P Q) (l : L) (hp : singleton gen P l)
    (hq : genuineNonempty gen Q) : singleton gen Q l := by
  obtain ⟨b,hb,_⟩ := hq
  have he := (hc l b hp.2.1 hb).1
  refine ⟨hp.1,he.symm ▸ hb,?_⟩
  intro x hx; exact (hc l x hp.2.1 hx).1.symm

theorem singleton_unique (gen : L → Prop) (P : L → Prop) (l k : L)
    (hl : singleton gen P l) (hk : singleton gen P k) : l=k :=
  hk.2.2 l hl.2.1

/-- The neighborhood inclusion used for an arbitrary union of label classes. -/
theorem class_neighbor (gen : L → Prop) (P : Y → L → Prop) (Q : Y → L → Prop)
    (R : Y → Y → Prop) (hc : ∀ y z, R y z → Cross gen (P y) (Q z))
    (K : L → Prop) (z : Y)
    (hn : ∃ y l, R y z ∧ K l ∧ singleton gen (P y) l)
    (hq : genuineNonempty gen (Q z)) : ∃ l, K l ∧ singleton gen (Q z) l := by
  obtain ⟨y,l,hy,hk,hs⟩ := hn
  exact ⟨l,hk,singleton_cross_nonempty gen _ _ (hc y z hy) l hs hq⟩

end GroupedInverse12

namespace ProductComponents12

abbrev Word := Nat → Nat

def Valid (n : Nat) (r : Nat → Nat) (x : Word) : Prop := ∀ i, i<n → x i<r i

def Adj (n : Nat) (x y : Word) : Prop := ∀ i, i<n → x i≠y i

def Compatible (n : Nat) (r : Nat → Nat) (x y : Word) : Prop :=
  (∀ i, i<n → r i=2 → x i=y i) ∨ (∀ i, i<n → r i=2 → x i≠y i)

def avoidTwo (x y : Nat) : Nat := if x≠0 ∧ y≠0 then 0 else if x≠1 ∧ y≠1 then 1 else 2

theorem avoidTwo_ne (x y : Nat) : avoidTwo x y≠x ∧ avoidTwo x y≠y := by
  unfold avoidTwo
  split
  · omega
  · split <;> omega

theorem avoidTwo_lt (x y r : Nat) (hr : 3≤r) : avoidTwo x y<r := by
  unfold avoidTwo
  split
  · omega
  · split <;> omega

def middle (r : Nat → Nat) (x y : Word) : Word := fun i =>
  if r i=2 then (if x i=0 then 1 else 0) else avoidTwo (x i) (y i)

theorem path_two (n : Nat) (r : Nat → Nat) (x y : Word)
    (hr : ∀ i, i<n → 2≤r i) (_hx : Valid n r x) (_hy : Valid n r y)
    (he : ∀ i, i<n → r i=2 → x i=y i) :
    ∃ z, Valid n r z ∧ Adj n x z ∧ Adj n z y := by
  refine ⟨middle r x y, ?_, ?_, ?_⟩
  · intro i hi; unfold middle; split
    · split <;> omega
    · exact avoidTwo_lt _ _ _ (by have := hr i hi; omega)
  · intro i hi; unfold middle; split
    · split <;> omega
    · exact (avoidTwo_ne _ _).1.symm
  · intro i hi; unfold middle; split
    · have hxy := he i hi (by assumption)
      split <;> omega
    · exact (avoidTwo_ne _ _).2

def first (r : Nat → Nat) (x y : Word) : Word := fun i =>
  if r i=2 then y i else if x i=0 then 1 else 0

def second (r : Nat → Nat) (x y : Word) : Word := fun i =>
  if r i=2 then x i else avoidTwo (first r x y i) (y i)

theorem path_three (n : Nat) (r : Nat → Nat) (x y : Word)
    (hr : ∀ i, i<n → 2≤r i) (hx : Valid n r x) (hy : Valid n r y)
    (he : ∀ i, i<n → r i=2 → x i≠y i) :
    ∃ u v, Valid n r u ∧ Valid n r v ∧ Adj n x u ∧ Adj n u v ∧ Adj n v y := by
  refine ⟨first r x y, second r x y, ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi; unfold first; split
    · exact hy i hi
    · have := hr i hi; split <;> omega
  · intro i hi; unfold second; split
    · exact hx i hi
    · exact avoidTwo_lt _ _ _ (by have := hr i hi; omega)
  · intro i hi; unfold first; split
    · exact he i hi (by assumption)
    · split <;> omega
  · intro i hi; unfold second; split
    · have hri : r i=2 := by assumption
      simpa [first,hri] using (he i hi hri).symm
    · exact (avoidTwo_ne _ _).1.symm
  · intro i hi; unfold second; split
    · exact he i hi (by assumption)
    · exact (avoidTwo_ne _ _).2

/-- A walk consists only of valid vertices, with pointwise mismatch edges. -/
inductive Walk (n : Nat) (r : Nat → Nat) : Word → Word → Prop where
  | nil (x : Word) (hx : Valid n r x) : Walk n r x x
  | cons {x y z : Word} : Valid n r x → Adj n x y → Walk n r y z → Walk n r x z

theorem walk_start (n : Nat) (r : Nat → Nat) {x y : Word} (h : Walk n r x y) : Valid n r x := by
  cases h with
  | nil _ hx => exact hx
  | cons hx _ _ => exact hx

theorem walk_end (n : Nat) (r : Nat → Nat) {x y : Word} (h : Walk n r x y) : Valid n r y := by
  induction h with
  | nil _ hx => exact hx
  | cons _ _ _ ih => exact ih

theorem walk_compatible (n : Nat) (r : Nat → Nat) {x y : Word} (h : Walk n r x y) : Compatible n r x y := by
  induction h with
  | nil => exact Or.inl (by intros; rfl)
  | @cons x y z hx hxy hyz ih =>
    have hy := walk_start n r hyz
    rcases ih with h | h
    · right; intro i hi hr
      rw [← h i hi hr]; exact hxy i hi
    · left; intro i hi hr
      have a := hx i hi; have b := hy i hi
      have c := hxy i hi; have d := h i hi hr
      have hz := walk_end n r hyz
      have e := hz i hi
      omega

theorem compatible_walk (n : Nat) (r : Nat → Nat) (x y : Word)
    (hr : ∀ i, i<n → 2≤r i) (hx : Valid n r x) (hy : Valid n r y)
    (h : Compatible n r x y) : Walk n r x y := by
  rcases h with he | he
  · obtain ⟨z,hz,hxz,hzy⟩ := path_two n r x y hr hx hy he
    exact Walk.cons hx hxz (Walk.cons hz hzy (Walk.nil y hy))
  · obtain ⟨u,v,hu,hv,hxu,huv,hvy⟩ := path_three n r x y hr hx hy he
    exact Walk.cons hx hxu (Walk.cons hu huv (Walk.cons hv hvy (Walk.nil y hy)))

theorem exact_components (n : Nat) (r : Nat → Nat) (x y : Word)
    (hr : ∀ i, i<n → 2≤r i) (hx : Valid n r x) (hy : Valid n r y) :
    Walk n r x y ↔ Compatible n r x y :=
  ⟨walk_compatible n r,compatible_walk n r x y hr hx hy⟩

theorem one_binary_connected (n : Nat) (r : Nat → Nat) (x y : Word)
    (hr : ∀ i, i<n → 2≤r i) (hx : Valid n r x) (hy : Valid n r y)
    (hb : ∀ i j, i<n → j<n → r i=2 → r j=2 → i=j) : Walk n r x y := by
  apply compatible_walk n r x y hr hx hy
  by_cases h : ∃ i, i<n ∧ r i=2 ∧ x i≠y i
  · obtain ⟨i,hi,hri,hxy⟩ := h
    right; intro j hj hrj
    have he := hb i j hi hj hri hrj
    subst j; exact hxy
  · left; intro i hi hri
    by_cases hn : x i=y i
    · exact hn
    · exact False.elim (h ⟨i,hi,hri,hn⟩)

end ProductComponents12

namespace TwoBinaryObstruction12

def label (x : Bool × Bool) : Bool := xor x.1 x.2

theorem all_base_words_have_label : ∀ x : Bool × Bool, ∃ l, label x=l := by
  intro x; exact ⟨label x,rfl⟩

theorem genuine_intersection : ∀ x y : Bool × Bool,
    x.1=y.1 ∨ x.2=y.2 ∨ label x=label y := by
  intro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem no_single_label : ¬∃ l : Bool, ∀ x : Bool × Bool, label x=l := by
  intro ⟨l,h⟩
  cases l
  · have hh := h (false,true); contradiction
  · have hh := h (false,false); contradiction

end TwoBinaryObstruction12

#print axioms GroupedInverse12.literal_cross_fibers
#print axioms GroupedInverse12.bad_cross_empty
#print axioms GroupedInverse12.cross_genuine_singletons
#print axioms GroupedInverse12.singleton_cross_nonempty
#print axioms GroupedInverse12.class_neighbor
#print axioms ProductComponents12.exact_components
#print axioms ProductComponents12.one_binary_connected
#print axioms TwoBinaryObstruction12.genuine_intersection
#print axioms TwoBinaryObstruction12.no_single_label
