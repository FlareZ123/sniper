import Std

/-! A literal row model for full vertex-distinguishing edge coloring of central
graphs. The finite vertex type is also the color type. A parent map encodes the
direct-edge pseudoforest; fixed points are rooted tree vertices. This file
checks the universal color-repair lemma, not the combinatorial construction
of the parent/target data or the counting lower bound. -/

namespace PseudoforestVD

variable {V : Type} [DecidableEq V]

def swap (a b x : V) : V :=
  if x = a then b else if x = b then a else x

theorem swap_self (a b : V) : swap a b a = b := by simp [swap]

theorem swap_other (a b : V) : swap a b b = a := by
  by_cases h : b = a
  · subst b; simp [swap]
  · simp [swap, h]

theorem swap_invol (a b x : V) : swap a b (swap a b x) = x := by
  by_cases h₁ : x = a
  · subst x; rw [swap_self, swap_other]
  · by_cases h₂ : x = b
    · subst x; rw [swap_other, swap_self]
    · simp [swap, h₁, h₂]

theorem swap_inj (a b : V) : Function.Injective (swap a b) := by
  intro x y h
  have hh := congrArg (swap a b) h
  simpa only [swap_invol] using hh

def Direct (p : V → V) (u v : V) : Prop :=
  u ≠ v ∧ (p u = v ∨ p v = u)

def Red (p : V → V) (u v : V) : Prop :=
  u ≠ v ∧ ¬ Direct p u v

def Repair (M : V → Bool) (t : V → V) (u v : V) : Prop :=
  M u = true ∧ t u = v

def PairEq (a b c d : V) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

omit [DecidableEq V] in
theorem pair_refl (a b : V) : PairEq a b a b := Or.inl ⟨rfl,rfl⟩
omit [DecidableEq V] in
theorem pair_flip (a b : V) : PairEq a b b a := Or.inr ⟨rfl,rfl⟩
omit [DecidableEq V] in
theorem pair_symm {a b c d : V} (h : PairEq a b c d) : PairEq c d a b := by
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · exact Or.inl ⟨h₁.symm,h₂.symm⟩
  · exact Or.inr ⟨h₂.symm,h₁.symm⟩

omit [DecidableEq V] in
theorem pair_trans {a b c d e f : V}
    (h : PairEq a b c d) (k : PairEq c d e f) : PairEq a b e f := by
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩ <;>
    rcases k with ⟨k₁,k₂⟩ | ⟨k₁,k₂⟩
  · exact Or.inl ⟨h₁.trans k₁,h₂.trans k₂⟩
  · exact Or.inr ⟨h₁.trans k₁,h₂.trans k₂⟩
  · exact Or.inr ⟨h₁.trans k₂,h₂.trans k₁⟩
  · exact Or.inl ⟨h₁.trans k₂,h₂.trans k₁⟩

omit [DecidableEq V] in
theorem direct_symm {p : V → V} {u v : V} (h : Direct p u v) :
    Direct p v u := ⟨Ne.symm h.1,h.2.symm⟩

omit [DecidableEq V] in
theorem red_symm {p : V → V} {u v : V} (h : Red p u v) :
    Red p v u := ⟨Ne.symm h.1,fun k => h.2 (direct_symm k)⟩

omit [DecidableEq V] in
theorem direct_pair {p : V → V} {a b c d : V}
    (h : Direct p a b) (e : PairEq a b c d) : Direct p c d := by
  rcases e with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact h
  · exact direct_symm h

def validParent (p : V → V) : Prop :=
  ∀ u, p u ≠ u → p (p u) ≠ u

def validRepair (p : V → V) (M : V → Bool) (t : V → V) : Prop :=
  (∀ u, M u = true → p u ≠ u ∧ Red p u (t u)) ∧
  (∀ u, M u = true → ¬ Repair M t (t u) u)

def missing (p : V → V) (M : V → Bool) (t : V → V) (u : V) : V :=
  if M u then t u else p u

def row (p : V → V) (M : V → Bool) (t : V → V) (u v : V) : V :=
  if M u then swap (p u) (t u) (swap u (p u) v) else swap u (p u) v

def invRow (p : V → V) (M : V → Bool) (t : V → V) (u c : V) : V :=
  if M u then swap u (p u) (swap (p u) (t u) c) else swap u (p u) c

theorem row_inj (p : V → V) (M : V → Bool) (t : V → V) (u : V) :
    Function.Injective (row p M t u) := by
  intro a b h
  cases hm : M u
  · exact swap_inj u (p u) (by simpa [row, hm] using h)
  · apply swap_inj u (p u)
    apply swap_inj (p u) (t u)
    simpa [row, hm] using h

theorem row_inv (p : V → V) (M : V → Bool) (t : V → V) (u c : V) :
    row p M t u (invRow p M t u c) = c := by
  cases hm : M u <;> simp [row, invRow, hm, swap_invol]

theorem row_diag (p : V → V) (M : V → Bool) (t : V → V) (u : V) :
    row p M t u u = missing p M t u := by
  cases hm : M u <;> simp [row, missing, hm, swap_self]

def OriginalPalette (r : V → V → V) (u c : V) : Prop :=
  ∃ v, v ≠ u ∧ r u v = c

theorem original_palette_iff (p : V → V) (M : V → Bool) (t : V → V) (u c : V) :
    OriginalPalette (row p M t) u c ↔ c ≠ missing p M t u := by
  constructor
  · rintro ⟨v,hv,rfl⟩ he
    apply hv
    apply row_inj p M t u
    rw [row_diag]
    exact he
  · intro h
    refine ⟨invRow p M t u c, ?_, row_inv p M t u c⟩
    intro he
    apply h
    have hh := row_inv p M t u c
    rw [he,row_diag] at hh
    exact hh.symm

omit [DecidableEq V] in
theorem direct_not_target {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (hd : Direct p u v) :
    ¬ Repair M t u v := by
  intro ⟨hm,ht⟩
  have h := (hr.1 u hm).2
  rw [ht] at h
  exact h.2 hd

theorem row_base {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (hne : v ≠ u)
    (hnr : ¬ Repair M t u v) :
    row p M t u v = swap u (p u) v := by
  cases hm : M u
  · simp [row, hm]
  · have hpu := (hr.1 u hm).1
    have hred := (hr.1 u hm).2
    have htne : t u ≠ u := Ne.symm hred.1
    have htp : t u ≠ p u := by
      intro h
      exact hred.2 ⟨hred.1, Or.inl h.symm⟩
    have hvnt : v ≠ t u := by
      intro h
      exact hnr ⟨hm,h.symm⟩
    by_cases hvp : v = p u
    · subst v
      simp only [row,hm,ite_true,swap_other]
      simp [swap,Ne.symm hpu,Ne.symm htne]
    · simp [row, hm, swap, hne, hvp, hvnt]

theorem row_repaired {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (h : Repair M t u v) :
    row p M t u v = p u := by
  rcases h with ⟨hm,rfl⟩
  have hred := (hr.1 u hm).2
  have htne : t u ≠ u := Ne.symm hred.1
  have htp : t u ≠ p u := by
    intro he
    exact hred.2 ⟨hred.1,Or.inl he.symm⟩
  simp [row,hm,swap,htne,htp]

theorem direct_consistency {p : V → V} {M : V → Bool} {t : V → V}
    (hp : validParent p) (hr : validRepair p M t) {u v : V} (hd : Direct p u v) :
    row p M t u v = row p M t v u := by
  rw [row_base hr (Ne.symm hd.1) (direct_not_target hr hd)]
  rw [row_base hr hd.1 (direct_not_target hr (direct_symm hd))]
  rcases hd.2 with huv | hvu
  · have hn : p v ≠ u := by
      have hh := hp u (by rw [huv]; exact Ne.symm hd.1)
      simpa only [huv] using hh
    simp [swap, huv, hd.1, Ne.symm hd.1, Ne.symm hn]
  · have hn : p u ≠ v := by
      have hh := hp v (by rw [hvu]; exact hd.1)
      simpa only [hvu] using hh
    simp [swap, hvu, hd.1, Ne.symm hd.1, Ne.symm hn]

theorem red_row {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (hd : Red p u v)
    (hn : ¬ Repair M t u v) : row p M t u v = v := by
  have hvp : v ≠ p u := by
    intro h
    exact hd.2 ⟨hd.1,Or.inl h.symm⟩
  rw [row_base hr (Ne.symm hd.1) hn]
  simp [swap, Ne.symm hd.1, hvp]

omit [DecidableEq V] in
theorem repair_asymm {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (h : Repair M t u v) :
    ¬ Repair M t v u := by
  rcases h with ⟨hm,rfl⟩
  exact hr.2 u hm

theorem subdivision_proper {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (hd : Red p u v) :
    row p M t u v ≠ row p M t v u := by
  classical
  by_cases h : Repair M t u v
  · rw [row_repaired hr h,red_row hr (red_symm hd) (repair_asymm hr h)]
    exact (hr.1 u h.1).1
  · by_cases k : Repair M t v u
    · rw [red_row hr hd h,row_repaired hr k]
      exact Ne.symm (hr.1 v k.1).1
    · rw [red_row hr hd h,red_row hr (red_symm hd) k]
      exact Ne.symm hd.1

theorem subdivision_image {p : V → V} {M : V → Bool} {t : V → V}
    (hr : validRepair p M t) {u v : V} (hd : Red p u v) :
    PairEq (row p M t u v) (row p M t v u) u v ∨
    ∃ a, M a = true ∧ PairEq u v a (t a) ∧
      PairEq (row p M t u v) (row p M t v u) a (p a) := by
  classical
  by_cases h : Repair M t u v
  · right
    refine ⟨u,h.1,Or.inl ⟨rfl,h.2.symm⟩,?_⟩
    rw [row_repaired hr h,red_row hr (red_symm hd) (repair_asymm hr h)]
    exact pair_flip _ _
  · by_cases k : Repair M t v u
    · right
      refine ⟨v,k.1,Or.inr ⟨k.2.symm,rfl⟩,?_⟩
      rw [red_row hr hd h,row_repaired hr k]
      exact pair_refl _ _
    · left
      rw [red_row hr hd h,red_row hr (red_symm hd) k]
      exact pair_flip _ _

omit [DecidableEq V] in
theorem parent_pair_unique {p : V → V} (hp : validParent p)
    {a b : V} (_ha : p a ≠ a) (hb : p b ≠ b)
    (h : PairEq a (p a) b (p b)) : a = b := by
  rcases h with ⟨h₁,_⟩ | ⟨h₁,h₂⟩
  · exact h₁
  · exfalso
    apply hp b hb
    rw [← h₁,h₂]

theorem subdivision_distinct {p : V → V} {M : V → Bool} {t : V → V}
    (hp : validParent p) (hr : validRepair p M t)
    {u v x y : V} (hu : Red p u v) (hx : Red p x y)
    (eq : PairEq (row p M t u v) (row p M t v u)
                 (row p M t x y) (row p M t y x)) : PairEq u v x y := by
  rcases subdivision_image hr hu with h | ⟨a,ma,ea,pa⟩
  · rcases subdivision_image hr hx with k | ⟨b,mb,eb,pb⟩
    · exact pair_trans (pair_symm h) (pair_trans eq k)
    · exfalso
      have db : Direct p b (p b) := ⟨Ne.symm (hr.1 b mb).1,Or.inl rfl⟩
      exact hu.2 (direct_pair db (pair_trans (pair_symm pb) (pair_trans (pair_symm eq) h)))
  · rcases subdivision_image hr hx with k | ⟨b,mb,eb,pb⟩
    · exfalso
      have da : Direct p a (p a) := ⟨Ne.symm (hr.1 a ma).1,Or.inl rfl⟩
      exact hx.2 (direct_pair da (pair_trans (pair_symm pa) (pair_trans eq k)))
    · have hpar := pair_trans (pair_symm pa) (pair_trans eq pb)
      have hab := parent_pair_unique hp (hr.1 a ma).1 (hr.1 b mb).1 hpar
      subst b
      exact pair_trans ea (pair_symm eb)

theorem original_distinct {p : V → V} {M : V → Bool} {t : V → V}
    (hm : Function.Injective (missing p M t))
    {u v : V} (hne : u ≠ v) :
    ¬ (∀ c, OriginalPalette (row p M t) u c ↔ OriginalPalette (row p M t) v c) := by
  intro h
  have hv : missing p M t u ≠ missing p M t v := fun eq => hne (hm eq)
  have hc := (original_palette_iff p M t v (missing p M t u)).2 hv
  have hu := (h _).2 hc
  exact (original_palette_iff p M t u _).1 hu rfl

def ThreeOthers (V : Type) : Prop :=
  ∀ u : V, ∃ a b c : V,
    a ≠ u ∧ b ≠ u ∧ c ≠ u ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

theorem original_not_pair (p : V → V) (M : V → Bool) (t : V → V)
    (h3 : ThreeOthers V) (u x y : V) :
    ¬ (∀ c, OriginalPalette (row p M t) u c ↔ c = x ∨ c = y) := by
  intro h
  rcases h3 u with ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩
  have ha' := (h _).1 ⟨a,ha,rfl⟩
  have hb' := (h _).1 ⟨b,hb,rfl⟩
  have hc' := (h _).1 ⟨c,hc,rfl⟩
  have iab : row p M t u a ≠ row p M t u b := fun he => hab (row_inj p M t u he)
  have iac : row p M t u a ≠ row p M t u c := fun he => hac (row_inj p M t u he)
  have ibc : row p M t u b ≠ row p M t u c := fun he => hbc (row_inj p M t u he)
  rcases ha' with ha' | ha' <;> rcases hb' with hb' | hb' <;> rcases hc' with hc' | hc'
  all_goals first | exact iab (ha'.trans hb'.symm) | exact iac (ha'.trans hc'.symm) | exact ibc (hb'.trans hc'.symm)

theorem fin_three_others {n : Nat} (hn : 4 ≤ n) : ThreeOthers (Fin n) := by
  intro u
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  let c : Fin n := ⟨2, by omega⟩
  let d : Fin n := ⟨3, by omega⟩
  have hab : a ≠ b := by intro e; have h : (0 : Nat) = 1 := congrArg Fin.val e; omega
  have hac : a ≠ c := by intro e; have h : (0 : Nat) = 2 := congrArg Fin.val e; omega
  have had : a ≠ d := by intro e; have h : (0 : Nat) = 3 := congrArg Fin.val e; omega
  have hbc : b ≠ c := by intro e; have h : (1 : Nat) = 2 := congrArg Fin.val e; omega
  have hbd : b ≠ d := by intro e; have h : (1 : Nat) = 3 := congrArg Fin.val e; omega
  have hcd : c ≠ d := by intro e; have h : (2 : Nat) = 3 := congrArg Fin.val e; omega
  by_cases h₀ : u = a
  · subst u
    exact ⟨b,c,d,Ne.symm hab,Ne.symm hac,Ne.symm had,hbc,hbd,hcd⟩
  · by_cases h₁ : u = b
    · subst u
      exact ⟨a,c,d,hab,Ne.symm hbc,Ne.symm hbd,hac,had,hcd⟩
    · by_cases h₂ : u = c
      · subst u
        exact ⟨a,b,d,hac,hbc,Ne.symm hcd,hab,had,hbd⟩
      · exact ⟨a,b,c,Ne.symm h₀,Ne.symm h₁,Ne.symm h₂,hab,hac,hbc⟩

/-- Literal central-graph VD coloring requirements in row representation.
Direct edges share a color; red edges have two separately colored incidences.
No two original palettes, no two distinct subdivision palettes, and no
original/subdivision palettes coincide. -/
def FullVD (p : V → V) (r : V → V → V) : Prop :=
  (∀ u, Function.Injective (r u)) ∧
  (∀ u v, Direct p u v → r u v = r v u) ∧
  (∀ u v, Red p u v → r u v ≠ r v u) ∧
  (∀ u v, u ≠ v →
    ¬ (∀ c, OriginalPalette r u c ↔ OriginalPalette r v c)) ∧
  (∀ u v x y, Red p u v → Red p x y →
    PairEq (r u v) (r v u) (r x y) (r y x) → PairEq u v x y) ∧
  (∀ u x y, Red p x y →
    ¬ (∀ c, OriginalPalette r u c ↔ c = r x y ∨ c = r y x))

theorem fullVD_repair (p : V → V) (M : V → Bool) (t : V → V)
    (hp : validParent p) (hr : validRepair p M t)
    (hm : Function.Injective (missing p M t)) (h3 : ThreeOthers V) :
    FullVD p (row p M t) := by
  exact ⟨row_inj p M t, fun _ _ h => direct_consistency hp hr h,
    fun _ _ h => subdivision_proper hr h,
    fun _ _ h => original_distinct hm h,
    fun _ _ _ _ h k e => subdivision_distinct hp hr h k e,
    fun u x y _ => original_not_pair p M t h3 u (row p M t x y) (row p M t y x)⟩

theorem fullVD_repair_fin {n : Nat} (hn : 4 ≤ n)
    (p : Fin n → Fin n) (M : Fin n → Bool) (t : Fin n → Fin n)
    (hp : validParent p) (hr : validRepair p M t)
    (hm : Function.Injective (missing p M t)) :
    FullVD p (row p M t) :=
  fullVD_repair p M t hp hr hm (fin_three_others hn)

#print axioms original_palette_iff
#print axioms direct_consistency
#print axioms subdivision_proper
#print axioms subdivision_distinct
#print axioms original_distinct
#print axioms original_not_pair
#print axioms fullVD_repair_fin

end PseudoforestVD
