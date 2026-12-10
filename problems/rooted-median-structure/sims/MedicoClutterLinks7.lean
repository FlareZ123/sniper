import Std

/-! Logical cores of the relative clean-pair and least-witness rules.
The geometric clean-disjoint theorem is an explicit hypothesis, proved
analytically in directional-top-deletion-agent7.md. -/
namespace MedicoClutterLinks7
abbrev Bits (n : Nat) := Fin n → Bool
abbrev Fam (n : Nat) := Bits n → Prop
variable {n : Nat}
def le (a b : Bits n) : Prop := ∀ i, a i = true → b i = true
def inter (a b : Bits n) : Bits n := fun i => a i && b i
def union (a b : Bits n) : Bits n := fun i => a i || b i
def Face (F : Fam n) (i : Bits n) : Fam n := fun x => F x ∧ le i x
def Min (F : Fam n) (a : Bits n) : Prop := F a ∧ ∀ x, F x → le x a → x = a
def HasMin (F : Fam n) : Prop := ∀ x, F x → ∃ m, Min F m ∧ le m x

theorem le_refl (a : Bits n) : le a a := fun _ h => h
theorem le_trans {a b c : Bits n} (ab : le a b) (bc : le b c) : le a c :=
  fun i h => bc i (ab i h)
theorem le_antisymm {a b : Bits n} (ab : le a b) (ba : le b a) : a = b := by
  funext i; have h := ab i; have k := ba i
  cases ea : a i <;> cases eb : b i <;> simp_all

theorem inter_left (a b : Bits n) : le (inter a b) a := by
  intro i h; exact (Bool.and_eq_true_iff.mp h).1
theorem inter_right (a b : Bits n) : le (inter a b) b := by
  intro i h; exact (Bool.and_eq_true_iff.mp h).2
theorem union_left (a b : Bits n) : le a (union a b) := by
  intro i h; simp [union,h]
theorem union_right (a b : Bits n) : le b (union a b) := by
  intro i h; simp [union,h]
theorem union_le {a b c : Bits n} (ha : le a c) (hb : le b c) : le (union a b) c := by
  intro i h
  cases e : a i
  · have h' : b i = true := by simpa [union,e] using h
    exact hb i h'
  · exact ha i e

-- All possible global-minimum extensions inside the pair union are dominated
-- by one of the two proposed relative minima. This proves their exactness
-- in the relative downface, even if x,y are not global minima.
theorem relative_pair (F : Fam n) (cover : HasMin F) (x y : Bits n)
    (hx : F x) (hy : F y) (xy : ¬ le x y) (yx : ¬ le y x)
    (dom : ∀ m, Min F m → le m (union x y) →
       le x (union m (inter x y)) ∨ le y (union m (inter x y))) :
    Min (Face F (inter x y)) x ∧ Min (Face F (inter x y)) y ∧
    (∀ z, Min (Face F (inter x y)) z → le z (union x y) → z = x ∨ z = y) := by
  have covers : ∀ z, Face F (inter x y) z → le z (union x y) → le x z ∨ le y z := by
    intro z hz hzu
    obtain ⟨m,hm,hmz⟩ := cover z hz.1
    have h := dom m hm (le_trans hmz hzu)
    have h' : le (union m (inter x y)) z := union_le hmz hz.2
    exact h.elim (fun h => Or.inl (le_trans h h')) (fun h => Or.inr (le_trans h h'))
  have mx : Min (Face F (inter x y)) x := by
    refine ⟨⟨hx,inter_left x y⟩,?_⟩
    intro z hz hzx
    rcases covers z hz (le_trans hzx (union_left x y)) with h | h
    · exact le_antisymm hzx h
    · exact False.elim (yx (le_trans h hzx))
  have my : Min (Face F (inter x y)) y := by
    refine ⟨⟨hy,inter_right x y⟩,?_⟩
    intro z hz hzy
    rcases covers z hz (le_trans hzy (union_right x y)) with h | h
    · exact False.elim (xy (le_trans h hzy))
    · exact le_antisymm hzy h
  refine ⟨mx,my,?_⟩
  intro z hz hzu
  rcases covers z hz.1 hzu with h | h
  · exact Or.inl (hz.2 x mx.1 h).symm
  · exact Or.inr (hz.2 y my.1 h).symm

-- The exact geometric conclusion in a fixed-one face: a clean disjoint
-- relative pair are its only minima. State this premise explicitly.
def RelativeCleanDisjoint (F : Fam n) : Prop := ∀ x y,
  ¬ le x y → ¬ le y x →
  Min (Face F (inter x y)) x → Min (Face F (inter x y)) y →
  (∀ z, Min (Face F (inter x y)) z → le z (union x y) → z = x ∨ z = y) →
  ∀ z, Min (Face F (inter x y)) z → z = x ∨ z = y

theorem relative_pair_implication (F : Fam n) (cover : HasMin F)
    (faceCover : ∀ i, HasMin (Face F i)) (geom : RelativeCleanDisjoint F)
    (x y : Bits n) (hx : F x) (hy : F y) (xy : ¬ le x y) (yx : ¬ le y x)
    (dom : ∀ m, Min F m → le m (union x y) →
       le x (union m (inter x y)) ∨ le y (union m (inter x y))) :
    ∀ w, F w → le (inter x y) w → le x w ∨ le y w := by
  obtain ⟨mx,my,clean⟩ := relative_pair F cover x y hx hy xy yx dom
  intro w hw hi
  obtain ⟨z,hz,hzw⟩ := faceCover (inter x y) w ⟨hw,hi⟩
  rcases geom x y xy yx mx my clean z hz with h | h
  · exact Or.inl (h ▸ hzw)
  · exact Or.inr (h ▸ hzw)

-- Upper-witness least elements are monotone in their requirements.
def LeastAbove (F : Fam n) (S : Bits n → Prop) (u : Bits n) : Prop :=
  F u ∧ (∀ x, S x → le x u) ∧
  ∀ v, F v → (∀ x, S x → le x v) → le u v

theorem least_monotone (F : Fam n) (S T : Bits n → Prop) (u v : Bits n)
    (st : ∀ x, S x → T x) (hu : LeastAbove F S u) (hv : LeastAbove F T v) : le u v :=
  hu.2.2 v hv.1 (fun x hx => hv.2.1 x (st x hx))

-- Triple characterization, non-Helly direction. A finite inclusion-minimal
-- non-Helly family has at least three members with distinct private witnesses
-- in the intersections obtained by omitting one member. The purely logical
-- core below shows that every member meets at least two of these three.
theorem triple_obstruction {α : Type} {ι : Type} (P : ι → α → Prop)
    (a b c : ι) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (u v w : α) (hu : ∀ j, j ≠ a → P j u)
    (hv : ∀ j, j ≠ b → P j v) (hw : ∀ j, j ≠ c → P j w)
    (empty : ¬ ∃ x, ∀ j, P j x) :
    ¬ ∃ x, ∀ j, ((P j u ∧ P j v) ∨ (P j u ∧ P j w) ∨ (P j v ∧ P j w)) → P j x := by
  intro h; obtain ⟨x,hx⟩ := h
  apply empty; refine ⟨x,?_⟩; intro j
  by_cases ja : j = a
  · subst j; exact hx a (Or.inr (Or.inr ⟨hv a ab,hw a ac⟩))
  · by_cases jb : j = b
    · subst j; exact hx b (Or.inr (Or.inl ⟨hu b ab.symm,hw b bc⟩))
    · exact hx j (Or.inl ⟨hu j ja,hv j jb⟩)

#print axioms relative_pair
#print axioms relative_pair_implication
#print axioms least_monotone
#print axioms triple_obstruction
end MedicoClutterLinks7
