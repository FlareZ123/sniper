import Std

/-! Independent graph-level formalization for Dettlaff et al.'s last question.
All vertices are Fin n; edges are undirected and loop-free. No mathlib dependency. -/
namespace Shadowless18

open Classical
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

abbrev Set (n : Nat) := Fin n → Prop

def card {n : Nat} (S : Set n) : Nat := (List.finRange n).countP (fun x => decide (S x))

theorem card_mono {n} {S T : Set n} (h : ∀ x, S x → T x) : card S ≤ card T := by
  apply List.countP_mono_left
  intro x _ hx
  simp only [decide_eq_true_eq] at hx ⊢
  exact h x hx

theorem card_congr {n} {S T : Set n} (h : ∀ x, S x ↔ T x) : card S = card T :=
  Nat.le_antisymm (card_mono fun x => (h x).mp) (card_mono fun x => (h x).mpr)

theorem count_union_disjoint {α : Type} (l : List α) (P Q : α → Prop)
    (h : ∀ x, ¬ (P x ∧ Q x)) :
    l.countP (fun x => @decide (P x ∨ Q x) (Classical.propDecidable _)) =
      l.countP (fun x => decide (P x)) + l.countP (fun x => decide (Q x)) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.countP_cons, List.countP_cons, List.countP_cons, ih]
    by_cases hp : P a
    · have hq : ¬ Q a := fun hq => h a ⟨hp,hq⟩
      simp [hp, hq]; omega
    · by_cases hq : Q a <;> simp [hp, hq] <;> omega

theorem card_union_disjoint {n} {P Q : Set n} (h : ∀ x, ¬ (P x ∧ Q x)) :
    card (fun x => P x ∨ Q x) = card P + card Q :=
by
  unfold card
  exact count_union_disjoint (List.finRange n) P Q h

theorem card_pos {n} {S : Set n} (x : Fin n) (hx : S x) : 0 < card S := by
  unfold card
  apply List.countP_pos_iff.mpr
  exact ⟨x, List.mem_finRange x, by simp [hx]⟩

theorem card_strict {n} {P Q : Set n} (h : ∀ x, P x → Q x)
    (x : Fin n) (hQ : Q x) (hP : ¬ P x) : card P < card Q := by
  have he : card Q = card (fun z => P z ∨ (Q z ∧ ¬ P z)) := by
    apply card_congr
    intro z
    constructor
    · intro hz
      by_cases hp : P z
      · exact Or.inl hp
      · exact Or.inr ⟨hz, hp⟩
    · rintro (hp | hq)
      · exact h z hp
      · exact hq.1
  rw [he, card_union_disjoint (fun z hz => hz.2.2 hz.1)]
  have := card_pos (S := fun z => Q z ∧ ¬ P z) x ⟨hQ,hP⟩
  omega

def drop {n} (X : Set n) (v : Fin n) : Set n := fun z => X z ∧ z ≠ v

def insert {n} (X : Set n) (v : Fin n) : Set n := fun z => X z ∨ z = v

theorem card_singleton {n} (v : Fin n) : card (fun z => z = v) = 1 := by
  have h1 := (List.nodup_iff_count.mp (List.nodup_finRange n)) v
  have he : card (fun z => z = v) = (List.finRange n).count v := by
    unfold card
    apply List.countP_congr
    intro z _
    simp [BEq.beq]
  have h2 := card_pos (S := fun z => z = v) v rfl
  omega

theorem card_drop {n} {X : Set n} {v : Fin n} (hv : X v) : card X = card (drop X v) + 1 := by
  have h : card X = card (fun z => drop X v z ∨ z = v) := by
    apply card_congr
    intro z
    unfold drop
    constructor
    · intro hz
      by_cases h : z = v
      · exact Or.inr h
      · exact Or.inl ⟨hz,h⟩
    · rintro (hz | rfl)
      · exact hz.1
      · exact hv
  rw [h, card_union_disjoint (fun z hz => hz.1.2 hz.2), card_singleton]

theorem card_insert {n} {X : Set n} {v : Fin n} (hv : ¬ X v) : card (insert X v) = card X + 1 := by
  unfold insert
  rw [card_union_disjoint (P := X) (Q := fun z => z = v) (fun z h => hv (h.2 ▸ h.1)), card_singleton]

theorem card_zero_iff {n} (X : Set n) : card X = 0 ↔ ∀ v, ¬ X v := by
  unfold card
  rw [List.countP_eq_zero]
  constructor
  · intro h v
    simpa using h v (List.mem_finRange v)
  · intro h v _
    simpa using h v

-- A left-total relation with at most one left preimage per right point
-- gives a cardinal inequality. No choice of a particular injection is assumed.
theorem card_le_of_rel {n} (P Q : Set n) (R : Fin n → Fin n → Prop)
    (ht : ∀ x, P x → ∃ y, Q y ∧ R x y)
    (hu : ∀ x x' y, P x → P x' → Q y → R x y → R x' y → x = x') :
    card P ≤ card Q := by
  generalize he : card P = k
  induction k using Nat.strongRecOn generalizing P Q with
  | ind k ih =>
    by_cases h0 : k = 0
    · omega
    · have hpos : ∃ x, P x := by
        apply Classical.byContradiction
        intro hn
        have hz := (card_zero_iff P).mpr (fun x hx => hn ⟨x,hx⟩)
        omega
      obtain ⟨x,hx⟩ := hpos
      obtain ⟨y,hy,hxy⟩ := ht x hx
      have hp := card_drop hx
      have hq := card_drop hy
      have ht' : ∀ z, drop P x z → ∃ w, drop Q y w ∧ R z w := by
        intro z hz
        obtain ⟨w,hw,hzw⟩ := ht z hz.1
        have hne : w ≠ y := by
          intro h
          subst w
          exact hz.2 (hu z x y hz.1 hx hy hzw hxy)
        exact ⟨w,⟨hw,hne⟩,hzw⟩
      have hu' : ∀ z z' w, drop P x z → drop P x z' → drop Q y w → R z w → R z' w → z = z' :=
        fun z z' w hz hz' hw hr hr' => hu z z' w hz.1 hz'.1 hw.1 hr hr'
      have hlt : card (drop P x) < k := by omega
      have hle := ih _ hlt (drop P x) (drop Q y) ht' hu' rfl
      omega

theorem card_split {n} (P Q : Set n) : card P = card (fun x => P x ∧ Q x) + card (fun x => P x ∧ ¬ Q x) := by
  have he : card P = card (fun x => (P x ∧ Q x) ∨ (P x ∧ ¬ Q x)) := by
    apply card_congr
    intro x
    constructor
    · intro hx
      by_cases hq : Q x
      · exact Or.inl ⟨hx,hq⟩
      · exact Or.inr ⟨hx,hq⟩
    · rintro (h | h) <;> exact h.1
  rw [he,card_union_disjoint (fun x h => h.2.2 h.1.2)]

theorem exists_minimum {α : Type} (P : α → Prop) (f : α → Nat) (hne : ∃ a, P a) :
    ∃ a, P a ∧ ∀ b, P b → f a ≤ f b := by
  obtain ⟨a,ha⟩ := hne
  generalize he : f a = k
  induction k using Nat.strongRecOn generalizing a with
  | ind k ih =>
    by_cases h : ∃ b, P b ∧ f b < k
    · obtain ⟨b,hb,hlt⟩ := h
      exact ih _ hlt b hb rfl
    · refine ⟨a,ha,?_⟩
      intro b hb
      apply Classical.byContradiction
      intro hn
      exact h ⟨b,hb,by omega⟩

-- Graph has arbitrary undirected adjacency on the finite vertex set.
structure Graph (n : Nat) where
  adj : Fin n → Fin n → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

namespace Graph
variable {n : Nat} (G : Graph n)

def leaf (v : Fin n) : Prop := ∃ w, G.adj v w ∧ ∀ z, G.adj v z → z = w

def support (v : Fin n) : Prop := ∃ l, G.leaf l ∧ G.adj v l

def residual (v : Fin n) : Prop := ¬ G.leaf v ∧ ¬ G.support v

def weak (v : Fin n) : Prop := ∃ l, G.leaf l ∧ G.adj v l ∧ ∀ k, G.leaf k → G.adj v k → k = l

def nontrivial : Prop := (∀ v, ∃ w, G.adj v w) ∧ (∀ v, G.leaf v → ¬ G.support v)

def dom (D : Set n) : Prop := ∀ v, D v ∨ ∃ u, D u ∧ G.adj v u

def out (D : Set n) (v w : Fin n) : Prop := G.adj v w ∧ ¬ D w

def twoOutside (D : Set n) (v : Fin n) : Prop := ∃ y z, G.out D v y ∧ G.out D v z ∧ y ≠ z

def shadow (D : Set n) (v : Fin n) : Prop := D v ∧ ∀ w, G.adj v w → D w

def certified (D : Set n) : Prop := G.dom D ∧ ∀ v, D v → (∀ w, ¬ G.out D v w) ∨ G.twoOutside D v

def shadowless (D : Set n) : Prop := G.dom D ∧ ∀ v, D v → G.twoOutside D v

def base (X : Set n) : Set n := fun v => G.support v ∨ X v

def admissible (X : Set n) : Prop := (∀ v, X v → G.residual v) ∧ G.dom (G.base X)

def mark (X : Set n) (w : Fin n) : Prop := G.weak w ∧ ∀ z, G.residual z → G.adj w z → X z

def penalty (X : Set n) : Nat := card (G.mark X)

def cost (X : Set n) : Nat := card X + G.penalty X

def bad (X : Set n) (v : Fin n) : Prop := X v ∧ ¬ G.twoOutside (G.base X) v

theorem weak_support {v} (h : G.weak v) : G.support v := by
  obtain ⟨l,hl,ha,_⟩ := h
  exact ⟨l,hl,ha⟩

theorem not_leaf_of_support (H : G.nontrivial) {v} (hv : G.support v) : ¬ G.leaf v :=
  fun h => H.2 v h hv

theorem leaf_neighbor_support {l v} (hl : G.leaf l) (ha : G.adj l v) : G.support v :=
  ⟨l,hl,G.symm ha⟩

theorem residual_out {X : Set n} {v w} (hv : G.residual v) (hw : G.out (G.base X) v w) : G.residual w := by
  refine ⟨?_, ?_⟩
  · intro hl
    exact hv.2 ⟨w,hl,hw.1⟩
  · intro hs
    exact hw.2 (Or.inl hs)

theorem nonleaf_second {v y} (hn : ¬ G.leaf v) (hy : G.adj v y) :
    ∃ z, G.adj v z ∧ z ≠ y := by
  apply Classical.byContradiction
  intro h
  apply hn
  refine ⟨y,hy,?_⟩
  intro z hz
  apply Classical.byContradiction
  intro hne
  exact h ⟨z,hz,hne⟩

theorem penalty_mono {X Y : Set n} (h : ∀ v, X v → Y v) : G.penalty X ≤ G.penalty Y :=
  card_mono fun _ hw => ⟨hw.1,fun z hz ha => h z (hw.2 z hz ha)⟩

theorem base_drop_iff {X : Set n} {v} (hv : G.residual v) (z : Fin n) :
    G.base (drop X v) z ↔ G.base X z ∧ z ≠ v := by
  unfold base drop
  by_cases h : z = v
  · subst z
    simp [hv.2]
  · simp [h]

theorem drop_admissible {X : Set n} {v} (hX : G.admissible X) (hv : X v)
    (hself : ∃ w, G.base X w ∧ G.adj v w ∧ w ≠ v)
    (hprivate : ∀ y, G.out (G.base X) v y → ∃ w, G.base X w ∧ G.adj y w ∧ w ≠ v) :
    G.admissible (drop X v) := by
  refine ⟨fun z hz => hX.1 z hz.1, ?_⟩
  intro z
  have hvR := hX.1 v hv
  by_cases he : z = v
  · subst z
    obtain ⟨w, hw, ha, hn⟩ := hself
    exact Or.inr ⟨w,(G.base_drop_iff hvR w).2 ⟨hw,hn⟩,ha⟩
  · by_cases hz : G.base X z
    · exact Or.inl ((G.base_drop_iff hvR z).2 ⟨hz,he⟩)
    · obtain hz' | ⟨w,hw,ha⟩ := hX.2 z
      · exact False.elim (hz hz')
      · by_cases hwv : w = v
        · subst w
          obtain ⟨u,hu,huadj,hun⟩ := hprivate z ⟨G.symm ha,hz⟩
          exact Or.inr ⟨u,(G.base_drop_iff hvR u).2 ⟨hu,hun⟩,huadj⟩
        · exact Or.inr ⟨w,(G.base_drop_iff hvR w).2 ⟨hw,hwv⟩,ha⟩

def optimal (X : Set n) : Prop := G.admissible X ∧ ∀ Y, G.admissible Y → G.cost X ≤ G.cost Y

theorem optimal_no_zero (H : G.nontrivial) {X : Set n} (hX : G.optimal X) {v} (hv : X v) :
    ∃ y, G.out (G.base X) v y := by
  apply Classical.byContradiction
  intro h
  have hAll : ∀ y, G.adj v y → G.base X y := by
    intro y hy
    apply Classical.byContradiction
    intro hn
    exact h ⟨y,hy,hn⟩
  obtain ⟨w,hw⟩ := H.1 v
  have hdom := G.drop_admissible hX.1 hv ⟨w,hAll w hw,hw,fun he => G.loopless v (he ▸ hw)⟩ (fun y hy => False.elim (hy.2 (hAll y hy.1)))
  have hcost := hX.2 _ hdom
  have hc := card_drop hv
  have hp := G.penalty_mono (X := drop X v) (Y := X) (fun _ hz => hz.1)
  unfold cost at hcost
  omega

-- Stronger than optimal repair: every admissible residual set has a
-- repaired residual set of no larger size, without creating any marked weak support.
def repairStepBound (X Y : Set n) : Prop := G.admissible Y ∧ card Y ≤ card X ∧
  (∀ w, G.mark Y w → G.mark X w) ∧ card (G.bad Y) < card (G.bad X)

theorem twoOutside_antitone {D E : Set n} (h : ∀ z, E z → D z) {v}
    (hv : G.twoOutside D v) : G.twoOutside E v := by
  obtain ⟨y,z,hy,hz,hne⟩ := hv
  exact ⟨y,z,⟨hy.1,fun hEy => hy.2 (h y hEy)⟩,⟨hz.1,fun hEz => hz.2 (h z hEz)⟩,hne⟩

theorem drop_repair_bound {X : Set n} {v} (hX : G.admissible X) (hv : G.bad X v)
    (hD : G.admissible (drop X v)) : G.repairStepBound X (drop X v) := by
  refine ⟨hD,card_mono (fun _ hz => hz.1),?_,?_⟩
  · intro w hw
    exact ⟨hw.1,fun z hz ha => (hw.2 z hz ha).1⟩
  · apply card_strict (x := v) ?_ hv (fun hv' => hv'.1.2 rfl)
    intro z hz
    refine ⟨hz.1.1,?_⟩
    intro ht
    apply hz.2
    exact G.twoOutside_antitone (fun u hu => (G.base_drop_iff (hX.1 v hv.1) u).mp hu |>.1) ht

def swap (X : Set n) (v y : Fin n) : Set n := insert (drop X v) y

theorem base_swap_iff {X : Set n} {v y} (hv : G.residual v) (z : Fin n) :
    G.base (swap X v y) z ↔ (G.base X z ∧ z ≠ v) ∨ z = y := by
  have h := G.base_drop_iff (X := X) hv z
  unfold base swap insert at *
  -- distribute the fixed support part
  constructor
  · rintro (hs | hx | hy)
    · exact Or.inl (h.mp (Or.inl hs))
    · exact Or.inl (h.mp (Or.inr hx))
    · exact Or.inr hy
  · rintro (hb | hy)
    · obtain hs | hx := h.mpr hb
      · exact Or.inl hs
      · exact Or.inr (Or.inl hx)
    · exact Or.inr (Or.inr hy)

theorem swap_repair_bound {X : Set n} {v y}
    (hX : G.admissible X) (hv : G.bad X v) (hy : G.out (G.base X) v y)
    (hunique : ∀ z, G.out (G.base X) v z → z = y)
    (hprivate : ∀ z, G.base X z → G.adj y z → z = v) :
    G.repairStepBound X (swap X v y) := by
  have hvR := hX.1 v hv.1
  have hyR := G.residual_out hvR hy
  have hvy : v ≠ y := fun h => G.loopless v (h ▸ hy.1)
  have hyX : ¬ X y := fun h => hy.2 (Or.inr h)
  have hysupp : ∀ w, G.support w → ¬ G.adj w y := by
    intro w hw ha
    have he := hprivate w (Or.inl hw) (G.symm ha)
    exact hvR.2 (he ▸ hw)
  have hAd : G.admissible (swap X v y) := by
    refine ⟨?_,?_⟩
    · intro z hz
      obtain hz | rfl := hz
      · exact hX.1 z hz.1
      · exact hyR
    · intro z
      by_cases hzv : z = v
      · subst z
        exact Or.inr ⟨y,(G.base_swap_iff hvR y).2 (Or.inr rfl),hy.1⟩
      · by_cases hzy : z = y
        · subst z
          exact Or.inl ((G.base_swap_iff hvR y).2 (Or.inr rfl))
        · obtain hz | ⟨w,hw,ha⟩ := hX.2 z
          · exact Or.inl ((G.base_swap_iff hvR z).2 (Or.inl ⟨hz,hzv⟩))
          · by_cases hwv : w = v
            · subst w
              by_cases hzb : G.base X z
              · exact Or.inl ((G.base_swap_iff hvR z).2 (Or.inl ⟨hzb,hzv⟩))
              · exact False.elim (hzy (hunique z ⟨G.symm ha,hzb⟩))
            · exact Or.inr ⟨w,(G.base_swap_iff hvR w).2 (Or.inl ⟨hw,hwv⟩),ha⟩
  have hc : card (swap X v y) = card X := by
    unfold swap
    have h1 := card_drop hv.1
    have h2 := card_insert (X := drop X v) (v := y) (fun h => hyX h.1)
    omega
  have hm : ∀ w, G.mark (swap X v y) w → G.mark X w := by
    intro w hw
    refine ⟨hw.1,?_⟩
    intro z hz ha
    obtain h | rfl := hw.2 z hz ha
    · exact h.1
    · exact False.elim (hysupp w (G.weak_support hw.1) ha)
  have hygood : G.twoOutside (G.base (swap X v y)) y := by
    obtain ⟨z,haz,hnz⟩ := G.nonleaf_second hyR.1 (G.symm hy.1)
    have hznot : ¬ G.base X z := fun hb => hnz (hprivate z hb haz)
    have hzy : z ≠ y := fun h => G.loopless y (h ▸ haz)
    refine ⟨v,z,⟨G.symm hy.1,?_⟩,⟨haz,?_⟩,Ne.symm hnz⟩
    · intro h
      obtain h | h := (G.base_swap_iff hvR v).mp h
      · exact h.2 rfl
      · exact hvy h
    · intro h
      obtain h | h := (G.base_swap_iff hvR z).mp h
      · exact hznot h.1
      · exact hzy h
  have hbad : ∀ z, G.bad (swap X v y) z → G.bad X z := by
    intro z hz
    obtain h | rfl := hz.1
    · refine ⟨h.1,?_⟩
      intro hTwo
      obtain ⟨a,b,ha,hb,hab⟩ := hTwo
      have hyNot : ¬ G.adj z y := fun hadj => h.2 (hprivate z (Or.inr h.1) (G.symm hadj))
      have hKeep : ∀ u, G.out (G.base X) z u → G.out (G.base (swap X v y)) z u := by
        intro u hu
        refine ⟨hu.1,?_⟩
        intro hs
        obtain hOld | hEq := (G.base_swap_iff hvR u).mp hs
        · exact hu.2 hOld.1
        · exact hyNot (hEq ▸ hu.1)
      exact hz.2 ⟨a,b,hKeep a ha,hKeep b hb,hab⟩
    · exact False.elim (hz.2 hygood)
  have hvNot : ¬ G.bad (swap X v y) v := by
    intro h
    obtain h | h := h.1
    · exact h.2 rfl
    · exact hvy h
  exact ⟨hAd,Nat.le_of_eq hc,hm,card_strict hbad v hv hvNot⟩

theorem repair_step (H : G.nontrivial) {X : Set n} (hX : G.admissible X)
    {v} (hv : G.bad X v) : ∃ Y, G.repairStepBound X Y := by
  have hvR := hX.1 v hv.1
  by_cases hex : ∃ y, G.out (G.base X) v y
  · obtain ⟨y,hy⟩ := hex
    have hu : ∀ z, G.out (G.base X) v z → z = y := by
      intro z hz
      apply Classical.byContradiction
      intro hn
      exact hv.2 ⟨z,y,hz,hy,hn⟩
    have hs : ∃ w, G.base X w ∧ G.adj v w ∧ w ≠ v := by
      obtain ⟨w,hw,hwy⟩ := G.nonleaf_second hvR.1 hy.1
      refine ⟨w,?_,hw,fun h => G.loopless v (h ▸ hw)⟩
      apply Classical.byContradiction
      intro hn
      exact hwy (hu w ⟨hw,hn⟩)
    by_cases hr : ∃ z, G.base X z ∧ G.adj y z ∧ z ≠ v
    · refine ⟨drop X v,G.drop_repair_bound hX hv (G.drop_admissible hX hv.1 hs ?_)⟩
      intro u hu'
      have he := hu u hu'
      exact he ▸ hr
    · refine ⟨swap X v y,G.swap_repair_bound hX hv hy hu ?_⟩
      intro z hz ha
      apply Classical.byContradiction
      intro hn
      exact hr ⟨z,hz,ha,hn⟩
  · have hs : ∀ w, G.adj v w → G.base X w := by
      intro w hw
      apply Classical.byContradiction
      intro hn
      exact hex ⟨w,hw,hn⟩
    obtain ⟨w,hw⟩ := H.1 v
    refine ⟨drop X v,G.drop_repair_bound hX hv (G.drop_admissible hX hv.1
      ⟨w,hs w hw,hw,fun h => G.loopless v (h ▸ hw)⟩ ?_)⟩
    intro u hu
    exact False.elim (hex ⟨u,hu⟩)

def good (X : Set n) : Prop := ∀ v, X v → G.twoOutside (G.base X) v

theorem repair (H : G.nontrivial) (X : Set n) (hX : G.admissible X) :
    ∃ Y, G.admissible Y ∧ G.good Y ∧ card Y ≤ card X ∧ (∀ w, G.mark Y w → G.mark X w) := by
  generalize he : card (G.bad X) = k
  induction k using Nat.strongRecOn generalizing X with
  | ind k ih =>
    by_cases hg : G.good X
    · exact ⟨X,hX,hg,Nat.le_refl _,fun _ h => h⟩
    · have h : ∃ v, G.bad X v := by
        apply Classical.byContradiction
        intro hnone
        apply hg
        intro v hv
        apply Classical.byContradiction
        intro hn
        exact hnone ⟨v,hv,hn⟩
      obtain ⟨v,hv⟩ := h
      obtain ⟨Y,hY⟩ := G.repair_step H hX hv
      have hk : card (G.bad Y) < k := he ▸ hY.2.2.2
      obtain ⟨Z,hZa,hZg,hZc,hZm⟩ := ih _ hk Y hY.1 rfl
      exact ⟨Z,hZa,hZg,Nat.le_trans hZc hY.2.1,fun w hw => hY.2.2.1 w (hZm w hw)⟩

def chargedLeaf (X : Set n) (l : Fin n) : Prop := G.leaf l ∧ ∃ w, G.mark X w ∧ G.adj l w

def extend (X : Set n) : Set n := fun v => G.base X v ∨ G.chargedLeaf X v

theorem leaf_unique {l x y} (hl : G.leaf l) (hx : G.adj l x) (hy : G.adj l y) : x = y := by
  obtain ⟨w,_,h⟩ := hl
  exact (h x hx).trans (h y hy).symm

theorem weak_unique {w x y} (hw : G.weak w) (hx : G.leaf x) (hy : G.leaf y)
    (hax : G.adj w x) (hay : G.adj w y) : x = y := by
  obtain ⟨l,_,_,h⟩ := hw
  exact (h x hx hax).trans (h y hy hay).symm

theorem charged_card (X : Set n) : card (G.chargedLeaf X) = G.penalty X := by
  unfold penalty
  apply Nat.le_antisymm
  · apply card_le_of_rel (R := G.adj)
    · intro l hl
      exact hl.2
    · intro l l' w hl hl' hw h h'
      exact G.weak_unique hw.1 hl.1 hl'.1 (G.symm h) (G.symm h')
  · apply card_le_of_rel (R := G.adj)
    · intro w hw
      obtain ⟨l,hl,ha,_⟩ := hw.1
      exact ⟨l,⟨hl,⟨w,hw,G.symm ha⟩⟩,ha⟩
    · intro w w' l hw hw' hl ha ha'
      exact G.leaf_unique hl.1 (G.symm ha) (G.symm ha')

theorem base_card {X : Set n} (hX : G.admissible X) : card (G.base X) = card G.support + card X := by
  unfold base
  exact card_union_disjoint (fun x h => (hX.1 x h.2).2 h.1)

theorem base_no_leaf (H : G.nontrivial) {X : Set n} (hX : G.admissible X) {v}
    (hv : G.leaf v) : ¬ G.base X v := by
  rintro (hs | hx)
  · exact H.2 v hv hs
  · exact (hX.1 v hx).1 hv

theorem extend_card (H : G.nontrivial) {X : Set n} (hX : G.admissible X) :
    card (G.extend X) = card G.support + card X + G.penalty X := by
  unfold extend
  rw [card_union_disjoint (P := G.base X) (Q := G.chargedLeaf X) (fun v h => G.base_no_leaf H hX h.2.1 h.1),
    G.base_card hX, G.charged_card X]

theorem outside_extend_residual {X : Set n} {v y} (hv : G.residual v) (hy : G.out (G.base X) v y) :
    G.out (G.extend X) v y := by
  refine ⟨hy.1,?_⟩
  rintro (h | h)
  · exact hy.2 h
  · exact (G.residual_out hv hy).1 h.1

theorem extend_residual_good {X : Set n} (hX : G.admissible X) (hg : G.good X) {v} (hv : X v) :
    G.twoOutside (G.extend X) v := by
  obtain ⟨a,b,ha,hb,hab⟩ := hg v hv
  exact ⟨a,b,G.outside_extend_residual (hX.1 v hv) ha,G.outside_extend_residual (hX.1 v hv) hb,hab⟩

theorem unmarked_leaf_out (H : G.nontrivial) {X : Set n} (hX : G.admissible X)
    {w l} (hl : G.leaf l) (ha : G.adj w l) (hm : ¬ G.mark X w) : G.out (G.extend X) w l := by
  refine ⟨ha,?_⟩
  rintro (hb | hc)
  · exact G.base_no_leaf H hX hl hb
  · obtain ⟨w',hm',ha'⟩ := hc.2
    have he := G.leaf_unique hl (G.symm ha) ha'
    exact hm (he.symm ▸ hm')

theorem mark_shadow {X : Set n} {w} (hm : G.mark X w) : G.shadow (G.extend X) w := by
  refine ⟨Or.inl (Or.inl (G.weak_support hm.1)),?_⟩
  intro z ha
  by_cases hl : G.leaf z
  · exact Or.inr ⟨hl,⟨w,hm,G.symm ha⟩⟩
  · by_cases hs : G.support z
    · exact Or.inl (Or.inl hs)
    · exact Or.inl (Or.inr (hm.2 z ⟨hl,hs⟩ ha))

theorem charged_shadow {X : Set n} {l} (hl : G.chargedLeaf X l) : G.shadow (G.extend X) l := by
  refine ⟨Or.inr hl,?_⟩
  obtain ⟨w,hm,ha⟩ := hl.2
  intro z hz
  have he := G.leaf_unique hl.1 hz ha
  exact he.symm ▸ (Or.inl (Or.inl (G.weak_support hm.1)) : G.extend X w)

theorem unmarked_support_good (H : G.nontrivial) {X : Set n} (hX : G.admissible X) {w}
    (hs : G.support w) (hm : ¬ G.mark X w) : G.twoOutside (G.extend X) w := by
  by_cases hw : G.weak w
  · obtain ⟨l,hl,hal,hu⟩ := hw
    have hex : ∃ z, G.residual z ∧ G.adj w z ∧ ¬ X z := by
      apply Classical.byContradiction
      intro hn
      apply hm
      refine ⟨⟨l,hl,hal,hu⟩,?_⟩
      intro z hz ha
      apply Classical.byContradiction
      intro hnot
      exact hn ⟨z,hz,ha,hnot⟩
    obtain ⟨z,hz,ha,hnot⟩ := hex
    refine ⟨l,z,G.unmarked_leaf_out H hX hl hal hm,⟨ha,?_⟩,?_⟩
    · rintro ((hs' | hx) | hc)
      · exact hz.2 hs'
      · exact hnot hx
      · exact hz.1 hc.1
    · intro he
      exact hz.1 (he ▸ hl)
  · obtain ⟨l,hl,hal⟩ := hs
    have hex : ∃ z, G.leaf z ∧ G.adj w z ∧ z ≠ l := by
      apply Classical.byContradiction
      intro hn
      apply hw
      refine ⟨l,hl,hal,?_⟩
      intro z hz ha
      apply Classical.byContradiction
      intro hnot
      exact hn ⟨z,hz,ha,hnot⟩
    obtain ⟨z,hz,haz,hn⟩ := hex
    exact ⟨l,z,G.unmarked_leaf_out H hX hl hal hm,G.unmarked_leaf_out H hX hz haz hm,Ne.symm hn⟩

theorem no_out_of_shadow {D : Set n} {v} (h : G.shadow D v) : ∀ w, ¬ G.out D v w :=
  fun w hw => hw.2 (h.2 w hw.1)

theorem not_shadow_of_two {D : Set n} {v} (h : G.twoOutside D v) : ¬ G.shadow D v := by
  intro hs
  obtain ⟨a,b,ha,hb,hn⟩ := h
  exact ha.2 (hs.2 a ha.1)

theorem extend_certified (H : G.nontrivial) {X : Set n} (hX : G.admissible X) (hg : G.good X) :
    G.certified (G.extend X) := by
  refine ⟨?_,?_⟩
  · intro v
    obtain hv | ⟨u,hu,ha⟩ := hX.2 v
    · exact Or.inl (Or.inl hv)
    · exact Or.inr ⟨u,Or.inl hu,ha⟩
  · intro v hv
    obtain (hs | hx) | hl := hv
    · by_cases hm : G.mark X v
      · exact Or.inl (G.no_out_of_shadow (G.mark_shadow hm))
      · exact Or.inr (G.unmarked_support_good H hX hs hm)
    · exact Or.inr (G.extend_residual_good hX hg hx)
    · exact Or.inl (G.no_out_of_shadow (G.charged_shadow hl))

theorem extend_shadow_iff (H : G.nontrivial) {X : Set n} (hX : G.admissible X) (hg : G.good X) (v : Fin n) :
    G.shadow (G.extend X) v ↔ G.mark X v ∨ G.chargedLeaf X v := by
  constructor
  · intro hv
    obtain (hs | hx) | hl := hv.1
    · by_cases hm : G.mark X v
      · exact Or.inl hm
      · exact False.elim (G.not_shadow_of_two (G.unmarked_support_good H hX hs hm) hv)
    · exact False.elim (G.not_shadow_of_two (G.extend_residual_good hX hg hx) hv)
    · exact Or.inr hl
  · rintro (hm | hl)
    · exact G.mark_shadow hm
    · exact G.charged_shadow hl

theorem extend_shadow_card (H : G.nontrivial) {X : Set n} (hX : G.admissible X) (hg : G.good X) :
    card (G.shadow (G.extend X)) = 2 * G.penalty X := by
  rw [card_congr (G.extend_shadow_iff H hX hg),card_union_disjoint (P := G.mark X) (Q := G.chargedLeaf X)
    (fun v h => H.2 v h.2.1 (G.weak_support h.1.1)), G.charged_card]
  unfold penalty
  omega

theorem extend_shadowless (H : G.nontrivial) {X : Set n} (hX : G.admissible X) (hg : G.good X)
    (hp : G.penalty X = 0) : G.shadowless (G.extend X) := by
  have hc := G.extend_certified H hX hg
  refine ⟨hc.1,?_⟩
  intro v hv
  obtain hzero | htwo := hc.2 v hv
  · have hs : G.shadow (G.extend X) v := by
      refine ⟨hv,?_⟩
      intro w ha
      apply Classical.byContradiction
      intro hn
      exact hzero w ⟨ha,hn⟩
    have he := G.extend_shadow_card H hX hg
    have hpos := card_pos v hs
    omega
  · exact htwo

-- Recover the admissible residual set directly from a genuine certified set.
def residualPart (D : Set n) : Set n := fun v => D v ∧ G.residual v

theorem support_forced {D : Set n} (hD : G.certified D) {w} (hs : G.support w) : D w := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨l,hl,ha⟩ := hs
  have hdl : D l := by
    obtain hd | ⟨z,hz,haz⟩ := hD.1 l
    · exact hd
    · have he := G.leaf_unique hl haz (G.symm ha)
      exact False.elim (hn (he ▸ hz))
  obtain hzero | htwo := hD.2 l hdl
  · exact hzero w ⟨G.symm ha,hn⟩
  · obtain ⟨a,b,ha',hb',hab⟩ := htwo
    exact hab (G.leaf_unique hl ha'.1 hb'.1)

theorem nonleaf_selected_base {D : Set n} {v} (hD : D v) (hl : ¬ G.leaf v) : G.base (G.residualPart D) v := by
  by_cases hs : G.support v
  · exact Or.inl hs
  · exact Or.inr ⟨hD,hl,hs⟩

theorem admissible_of_dom {D : Set n} (hD : G.dom D) : G.admissible (G.residualPart D) := by
  refine ⟨fun _ h => h.2,?_⟩
  intro v
  by_cases hl : G.leaf v
  · obtain ⟨w,ha,hu⟩ := hl
    exact Or.inr ⟨w,Or.inl ⟨v,⟨w,ha,hu⟩, G.symm ha⟩,ha⟩
  · obtain hv | ⟨w,hw,ha⟩ := hD v
    · exact Or.inl (G.nonleaf_selected_base hv hl)
    · by_cases hwL : G.leaf w
      · exact Or.inl (Or.inl ⟨w,hwL,ha⟩)
      · exact Or.inr ⟨w,G.nonleaf_selected_base hw hwL,ha⟩

theorem mark_forces_leaf {D : Set n} (hD : G.certified D) {w l}
    (hm : G.mark (G.residualPart D) w) (hl : G.leaf l) (ha : G.adj w l) : D l := by
  apply Classical.byContradiction
  intro hnl
  have hw := G.support_forced hD (G.weak_support hm.1)
  have hAll : ∀ z, G.out D w z → z = l := by
    intro z hz
    by_cases hzL : G.leaf z
    · exact G.weak_unique hm.1 hzL hl hz.1 ha
    · by_cases hzS : G.support z
      · exact False.elim (hz.2 (G.support_forced hD hzS))
      · exact False.elim (hz.2 (hm.2 z ⟨hzL,hzS⟩ hz.1).1)
  obtain hzero | htwo := hD.2 w hw
  · exact hzero l ⟨ha,hnl⟩
  · obtain ⟨a,b,ha',hb',hn⟩ := htwo
    exact hn ((hAll a ha').trans (hAll b hb').symm)

theorem extend_subset_certified {D : Set n} (hD : G.certified D) : ∀ v, G.extend (G.residualPart D) v → D v := by
  intro v hv
  obtain (hs | hx) | hl := hv
  · exact G.support_forced hD hs
  · exact hx.1
  · obtain ⟨w,hm,ha⟩ := hl.2
    exact G.mark_forces_leaf hD hm hl.1 (G.symm ha)

theorem certified_cost_bound (H : G.nontrivial) {D : Set n} (hD : G.certified D) :
    card G.support + card (G.residualPart D) + G.penalty (G.residualPart D) ≤ card D := by
  rw [← G.extend_card H (G.admissible_of_dom hD.1)]
  exact card_mono (G.extend_subset_certified hD)

theorem shadowless_certified {D : Set n} (hD : G.shadowless D) : G.certified D :=
  ⟨hD.1,fun v hv => Or.inr (hD.2 v hv)⟩

theorem shadowless_no_mark {D : Set n} (hD : G.shadowless D) : G.penalty (G.residualPart D) = 0 := by
  apply (card_zero_iff _).mpr
  intro w hm
  obtain ⟨l,hl,ha,_⟩ := hm.1
  have hdl := G.mark_forces_leaf (G.shadowless_certified hD) hm hl ha
  obtain ⟨a,b,ha',hb',hn⟩ := hD.2 l hdl
  exact hn (G.leaf_unique hl ha'.1 hb'.1)

theorem relaxed_to_certified (H : G.nontrivial) {X : Set n} (hX : G.admissible X) :
    ∃ D, G.certified D ∧ card D ≤ card G.support + card X + G.penalty X ∧
      (∀ w, G.mark (G.residualPart D) w → G.mark X w) := by
  obtain ⟨Y,hYa,hYg,hYc,hYm⟩ := G.repair H X hX
  have hc := G.extend_card H hYa
  have hp := card_mono hYm
  refine ⟨G.extend Y,G.extend_certified H hYa hYg,by unfold penalty at *; omega,?_⟩
  intro w hw
  apply hYm
  refine ⟨hw.1,?_⟩
  intro z hz ha
  have he := hw.2 z hz ha
  obtain (hs | hY) | hl := he.1
  · exact False.elim (hz.2 hs)
  · exact hY
  · exact False.elim (hz.1 hl.1)

theorem relaxed_to_shadowless (H : G.nontrivial) {X : Set n} (hX : G.admissible X) (hp : G.penalty X = 0) :
    ∃ D, G.shadowless D ∧ card D ≤ card G.support + card X := by
  obtain ⟨Y,hYa,hYg,hYc,hYm⟩ := G.repair H X hX
  have hc := G.extend_card H hYa
  have hple := card_mono hYm
  have hpy : G.penalty Y = 0 := by unfold penalty at *; omega
  exact ⟨G.extend Y,G.extend_shadowless H hYa hYg hpy,by omega⟩

-- The literal vertex-deletion optimization: ordinary domination of the
-- induced graph with all B vertices absent, and the number of missed attachments.
def allowed (B : Set n) : Prop := ∀ v, B v → G.residual v ∧ ∃ w, G.weak w ∧ G.adj w v

def deletedDom (B D : Set n) : Prop := (∀ v, D v → ¬ B v) ∧
  ∀ v, ¬ B v → D v ∨ ∃ u, D u ∧ G.adj v u

def miss (B : Set n) (w : Fin n) : Prop := G.weak w ∧ ∀ z, G.residual z → G.adj w z → ¬ B z

def missed (B : Set n) : Nat := card (G.miss B)

def witnessDeletion (X : Set n) : Set n := fun z => G.residual z ∧ ¬ X z ∧ ∃ w, G.weak w ∧ G.adj w z

theorem witness_allowed (X : Set n) : G.allowed (G.witnessDeletion X) := fun _ h => ⟨h.1,h.2.2⟩

theorem witness_dom {X : Set n} (hX : G.admissible X) : G.deletedDom (G.witnessDeletion X) (G.base X) := by
  refine ⟨?_,fun v _ => hX.2 v⟩
  intro v hv hb
  obtain hs | hx := hv
  · exact hb.1.2 hs
  · exact hb.2.1 hx

theorem witness_miss (X : Set n) (w : Fin n) : G.miss (G.witnessDeletion X) w ↔ G.mark X w := by
  constructor
  · intro hm
    refine ⟨hm.1,?_⟩
    intro z hz ha
    apply Classical.byContradiction
    intro hn
    exact hm.2 z hz ha ⟨hz,hn,⟨w,hm.1,ha⟩⟩
  · intro hm
    refine ⟨hm.1,?_⟩
    intro z hz ha hb
    exact hb.2.1 (hm.2 z hz ha)

theorem witness_missed (X : Set n) : G.missed (G.witnessDeletion X) = G.penalty X :=
  card_congr (G.witness_miss X)

theorem normalize_deleted {B D : Set n} (hb : G.allowed B) (hd : G.deletedDom B D) :
    G.admissible (G.residualPart D) ∧ G.deletedDom B (G.base (G.residualPart D)) ∧
    G.penalty (G.residualPart D) ≤ G.missed B := by
  have hGdom : G.admissible (G.residualPart D) := by
    refine ⟨fun _ hv => hv.2,?_⟩
    intro v
    by_cases hvb : B v
    · obtain ⟨_,w,hw,ha⟩ := hb v hvb
      exact Or.inr ⟨w,Or.inl (G.weak_support hw),G.symm ha⟩
    · by_cases hl : G.leaf v
      · obtain ⟨w,ha,hu⟩ := hl
        exact Or.inr ⟨w,Or.inl ⟨v,⟨w,ha,hu⟩,G.symm ha⟩,ha⟩
      · obtain hv | ⟨w,hw,ha⟩ := hd.2 v hvb
        · exact Or.inl (G.nonleaf_selected_base hv hl)
        · by_cases hwL : G.leaf w
          · exact Or.inl (Or.inl ⟨w,hwL,ha⟩)
          · exact Or.inr ⟨w,G.nonleaf_selected_base hw hwL,ha⟩
  refine ⟨hGdom,⟨?_,fun v _ => hGdom.2 v⟩,?_⟩
  · intro v hv hB
    obtain hs | hx := hv
    · exact (hb v hB).1.2 hs
    · exact hd.1 v hx.1 hB
  · apply card_mono
    intro w hw
    refine ⟨hw.1,?_⟩
    intro z hz ha hB
    exact hd.1 z (hw.2 z hz ha).1 hB

theorem normalized_deleted_card (H : G.nontrivial) {B D : Set n} (hb : G.allowed B) (hd : G.deletedDom B D) :
    card (G.base (G.residualPart D)) ≤ card D := by
  have hmiss : card (fun v => G.support v ∧ ¬ D v) ≤ card (fun v => D v ∧ G.leaf v) := by
    apply card_le_of_rel (R := G.adj)
    · intro w hw
      obtain ⟨l,hl,ha⟩ := hw.1
      have hlB : ¬ B l := fun h => (hb l h).1.1 hl
      obtain hdl | ⟨z,hz,haz⟩ := hd.2 l hlB
      · exact ⟨l,⟨hdl,hl⟩,ha⟩
      · exact False.elim (hw.2 ((G.leaf_unique hl haz (G.symm ha)) ▸ hz))
    · intro w w' l hw hw' hl ha ha'
      exact G.leaf_unique hl.2 (G.symm ha) (G.symm ha')
  have hs := card_split G.support D
  have hdS := card_split D G.support
  have hr := card_split (fun v => D v ∧ ¬ G.support v) G.leaf
  have hA : card (fun v => G.support v ∧ D v) = card (fun v => D v ∧ G.support v) :=
    card_congr fun _ => and_comm
  have hB : card (fun v => (D v ∧ ¬ G.support v) ∧ G.leaf v) = card (fun v => D v ∧ G.leaf v) := by
    apply card_congr
    intro v
    constructor
    · intro h
      exact ⟨h.1.1,h.2⟩
    · intro h
      exact ⟨⟨h.1,H.2 v h.2⟩,h.2⟩
  have hC : card (fun v => (D v ∧ ¬ G.support v) ∧ ¬ G.leaf v) = card (G.residualPart D) := by
    apply card_congr
    intro v
    constructor
    · intro h
      exact ⟨h.1.1,h.2,h.1.2⟩
    · intro h
      exact ⟨⟨h.1,h.2.2⟩,h.2.1⟩
  rw [G.base_card (G.normalize_deleted hb hd).1]
  omega

-- Exact bounded-feasibility equivalence, hence equality of the ordinary
-- deletion minimum and the certified minimum, without assigning infinity a Nat.
theorem certified_deletion_iff (H : G.nontrivial) (k : Nat) :
    (∃ D, G.certified D ∧ card D ≤ k) ↔
    (∃ B D, G.allowed B ∧ G.deletedDom B D ∧ card D + G.missed B ≤ k) := by
  constructor
  · rintro ⟨D,hD,hk⟩
    let X := G.residualPart D
    have hX : G.admissible X := G.admissible_of_dom hD.1
    have hc := G.certified_cost_bound H hD
    refine ⟨G.witnessDeletion X,G.base X,G.witness_allowed X,G.witness_dom hX,?_⟩
    rw [G.base_card hX,G.witness_missed X]
    exact Nat.le_trans hc hk
  · rintro ⟨B,D,hB,hD,hk⟩
    obtain ⟨hX,_,hp⟩ := G.normalize_deleted hB hD
    have hc := G.normalized_deleted_card H hB hD
    rw [G.base_card hX] at hc
    obtain ⟨E,hE,hEc,_⟩ := G.relaxed_to_certified H hX
    exact ⟨E,hE,by omega⟩

theorem shadowless_deletion_iff (H : G.nontrivial) (k : Nat) :
    (∃ D, G.shadowless D ∧ card D ≤ k) ↔
    (∃ B D, G.allowed B ∧ G.deletedDom B D ∧ G.missed B = 0 ∧ card D ≤ k) := by
  constructor
  · rintro ⟨D,hD,hk⟩
    let X := G.residualPart D
    have hX : G.admissible X := G.admissible_of_dom hD.1
    have hc := G.certified_cost_bound H (G.shadowless_certified hD)
    have hp := G.shadowless_no_mark hD
    refine ⟨G.witnessDeletion X,G.base X,G.witness_allowed X,G.witness_dom hX,?_ ,?_⟩
    · rw [G.witness_missed X]
      exact hp
    · rw [G.base_card hX]
      dsimp [X]
      omega
  · rintro ⟨B,D,hB,hD,hmiss,hk⟩
    obtain ⟨hX,_,hp⟩ := G.normalize_deleted hB hD
    have hzero : G.penalty (G.residualPart D) = 0 := by omega
    have hc := G.normalized_deleted_card H hB hD
    rw [G.base_card hX] at hc
    obtain ⟨E,hE,hEc⟩ := G.relaxed_to_shadowless H hX hzero
    exact ⟨E,hE,by omega⟩

-- Minima are defined by attainment and universal comparison, not by an
-- assumed value of a domination-number oracle.
def minCertified (D : Set n) : Prop := G.certified D ∧ ∀ E, G.certified E → card D ≤ card E

def minDeletion (B D : Set n) : Prop := G.allowed B ∧ G.deletedDom B D ∧
  ∀ C E, G.allowed C → G.deletedDom C E → card D + G.missed B ≤ card E + G.missed C

def minOrdinary (B D : Set n) : Prop := G.deletedDom B D ∧ ∀ E, G.deletedDom B E → card D ≤ card E

theorem deletion_opt_ordinary {B D : Set n} (h : G.minDeletion B D) : G.minOrdinary B D := by
  refine ⟨h.2.1,?_⟩
  intro E hE
  have := h.2.2 B E h.1 hE
  omega

theorem min_cert_residual_opt (H : G.nontrivial) {D : Set n} (hD : G.minCertified D) :
    G.optimal (G.residualPart D) := by
  refine ⟨G.admissible_of_dom hD.1.1,?_⟩
  intro Y hY
  have hc := G.certified_cost_bound H hD.1
  obtain ⟨E,hEc,hEs,_⟩ := G.relaxed_to_certified H hY
  have hm := hD.2 E hEc
  unfold cost
  omega

theorem base_subset_certified {D : Set n} (hD : G.certified D) : ∀ v, G.base (G.residualPart D) v → D v := by
  intro v hv
  exact G.extend_subset_certified hD v (Or.inl hv)

theorem min_cert_residual_good (H : G.nontrivial) {D : Set n} (hD : G.minCertified D) :
    G.good (G.residualPart D) := by
  intro v hv
  obtain ⟨y,hy⟩ := G.optimal_no_zero H (G.min_cert_residual_opt H hD) hv
  have hyR := G.residual_out hv.2 hy
  have hyD : ¬ D y := fun h => hy.2 (Or.inr ⟨h,hyR⟩)
  obtain hzero | htwo := hD.1.2 v hv.1
  · exact False.elim (hzero y ⟨hy.1,hyD⟩)
  · exact G.twoOutside_antitone (G.base_subset_certified hD.1) htwo

theorem min_cert_is_extend (H : G.nontrivial) {D : Set n} (hD : G.minCertified D) :
    D = G.extend (G.residualPart D) := by
  have hX := G.admissible_of_dom hD.1.1
  have hGood := G.min_cert_residual_good H hD
  have he := G.extend_certified H hX hGood
  have hmin := hD.2 _ he
  have hsub := G.extend_subset_certified hD.1
  funext v
  apply propext
  constructor
  · intro hv
    apply Classical.byContradiction
    intro hn
    have hlt := card_strict hsub v hv hn
    omega
  · exact hsub v

theorem min_cert_card (H : G.nontrivial) {D : Set n} (hD : G.minCertified D) :
    card D = card G.support + card (G.residualPart D) + G.penalty (G.residualPart D) := by
  calc
    card D = card (G.extend (G.residualPart D)) := congrArg card (G.min_cert_is_extend H hD)
    _ = _ := G.extend_card H (G.admissible_of_dom hD.1.1)

theorem min_cert_shadow_card (H : G.nontrivial) {D : Set n} (hD : G.minCertified D) :
    card (G.shadow D) = 2 * G.penalty (G.residualPart D) := by
  calc
    card (G.shadow D) = card (G.shadow (G.extend (G.residualPart D))) :=
      congrArg (fun E => card (G.shadow E)) (G.min_cert_is_extend H hD)
    _ = _ := G.extend_shadow_card H (G.admissible_of_dom hD.1.1) (G.min_cert_residual_good H hD)

theorem cert_opt_witness (H : G.nontrivial) {D : Set n} (hD : G.minCertified D) :
    G.minDeletion (G.witnessDeletion (G.residualPart D)) (G.base (G.residualPart D)) ∧
    card (G.base (G.residualPart D)) + G.missed (G.witnessDeletion (G.residualPart D)) = card D := by
  let X := G.residualPart D
  have hX : G.admissible X := G.admissible_of_dom hD.1.1
  have he : card (G.base X) + G.missed (G.witnessDeletion X) = card D := by
    rw [G.base_card hX,G.witness_missed X]
    exact (G.min_cert_card H hD).symm
  refine ⟨⟨G.witness_allowed X,G.witness_dom hX,?_⟩,he⟩
  intro B E hB hE
  obtain ⟨C,hC,hc⟩ := (G.certified_deletion_iff H (card E + G.missed B)).mpr ⟨B,E,hB,hE,Nat.le_refl _⟩
  exact he ▸ Nat.le_trans (hD.2 C hC) hc

theorem deletion_opt_realizes (H : G.nontrivial) {B D : Set n} (hD : G.minDeletion B D) :
    ∃ E, G.minCertified E ∧ card E = card D + G.missed B ∧ card (G.shadow E) = 2 * G.missed B := by
  obtain ⟨hX,_,hp⟩ := G.normalize_deleted hD.1 hD.2.1
  have hc := G.normalized_deleted_card H hD.1 hD.2.1
  rw [G.base_card hX] at hc
  obtain ⟨Y,hYa,hYg,hYc,hYm⟩ := G.repair H (G.residualPart D) hX
  let E := G.extend Y
  have hEc : G.certified E := G.extend_certified H hYa hYg
  have hEsize : card E = card G.support + card Y + G.penalty Y := G.extend_card H hYa
  have hYp : G.penalty Y ≤ G.penalty (G.residualPart D) := card_mono hYm
  have hmin : ∀ C, G.certified C → card D + G.missed B ≤ card C := by
    intro C hC
    obtain ⟨A,F,hA,hF,hFsize⟩ := (G.certified_deletion_iff H (card C)).mp ⟨C,hC,Nat.le_refl _⟩
    exact Nat.le_trans (hD.2.2 A F hA hF) hFsize
  have hEmin := hmin E hEc
  have hEquality : card E = card D + G.missed B := by omega
  have hYeq : G.penalty Y = G.missed B := by omega
  refine ⟨E,⟨hEc,?_⟩,hEquality,?_⟩
  · intro C hC
    rw [hEquality]
    exact hmin C hC
  · change card (G.shadow (G.extend Y)) = _
    rw [G.extend_shadow_card H hYa hYg,hYeq]

-- All possible shadow counts, not merely the existence of a shadowless optimum.
theorem exact_shadow_spectrum (H : G.nontrivial) (s : Nat) :
    (∃ D, G.minCertified D ∧ card (G.shadow D) = s) ↔
    (∃ B D, G.minDeletion B D ∧ s = 2 * G.missed B) := by
  constructor
  · rintro ⟨D,hD,hs⟩
    refine ⟨G.witnessDeletion (G.residualPart D),G.base (G.residualPart D),(G.cert_opt_witness H hD).1,?_⟩
    rw [G.witness_missed,← G.min_cert_shadow_card H hD,hs]
  · rintro ⟨B,D,hD,hs⟩
    obtain ⟨E,hE,_,hS⟩ := G.deletion_opt_realizes H hD
    exact ⟨E,hE,hS.trans hs.symm⟩

theorem certified_shadowless_iff_card_zero {D : Set n} (hD : G.certified D) :
    G.shadowless D ↔ card (G.shadow D) = 0 := by
  constructor
  · intro h
    apply (card_zero_iff _).mpr
    intro v hv
    exact G.not_shadow_of_two (h.2 v hv.1) hv
  · intro hz
    refine ⟨hD.1,?_⟩
    intro v hv
    obtain hzero | htwo := hD.2 v hv
    · have hsh : G.shadow D v := by
        refine ⟨hv,?_⟩
        intro w hw
        apply Classical.byContradiction
        intro hn
        exact hzero w ⟨hw,hn⟩
      exact False.elim ((card_zero_iff _).mp hz v hsh)
    · exact htwo

-- The hypotheses of the deletion theorem are necessary for *any* shadowless
-- dominating set. This covers isolated vertices, isolated edges, disconnected
-- graphs, and the empty graph in the original all-graphs characterization.
theorem shadowless_nontrivial {D : Set n} (hD : G.shadowless D) : G.nontrivial := by
  refine ⟨?_,?_⟩
  · intro v
    obtain hv | ⟨w,_,ha⟩ := hD.1 v
    · obtain ⟨y,z,hy,hz,hn⟩ := hD.2 v hv
      exact ⟨y,hy.1⟩
    · exact ⟨w,ha⟩
  · intro v hl hs
    have hv := G.support_forced (G.shadowless_certified hD) hs
    obtain ⟨a,b,ha,hb,hn⟩ := hD.2 v hv
    exact hn (G.leaf_unique hl ha.1 hb.1)

/-- The precise original question: characterize all finite simple graphs having
    a minimum certified dominating set with no shadowed vertex. The right side
    uses only ordinary domination of specified deletions and local weak-support
    attachment counts. No connectivity or cardinality lower bound is assumed. -/
theorem original_characterization :
    (∃ D, G.minCertified D ∧ G.shadowless D) ↔
    (G.nontrivial ∧ ∃ B D, G.minDeletion B D ∧ G.missed B = 0) := by
  constructor
  · rintro ⟨D,hD,hs⟩
    have H := G.shadowless_nontrivial hs
    refine ⟨H,G.witnessDeletion (G.residualPart D),G.base (G.residualPart D),(G.cert_opt_witness H hD).1,?_⟩
    rw [G.witness_missed]
    exact G.shadowless_no_mark hs
  · rintro ⟨H,B,D,hD,hzero⟩
    obtain ⟨E,hE,_,hS⟩ := G.deletion_opt_realizes H hD
    exact ⟨E,hE,(G.certified_shadowless_iff_card_zero hE.1).mpr (by omega)⟩

theorem every_minimum_shadowless (H : G.nontrivial) :
    (∀ D, G.minCertified D → G.shadowless D) ↔
    (∀ B D, G.minDeletion B D → G.missed B = 0) := by
  constructor
  · intro h B D hD
    obtain ⟨E,hE,_,hS⟩ := G.deletion_opt_realizes H hD
    have hz := (G.certified_shadowless_iff_card_zero hE.1).mp (h E hE)
    omega
  · intro h D hD
    have hz := h _ _ (G.cert_opt_witness H hD).1
    rw [G.witness_missed] at hz
    exact (G.certified_shadowless_iff_card_zero hD.1).mpr (by rw [G.min_cert_shadow_card H hD,hz])

theorem min_cert_exists : ∃ D, G.minCertified D := by
  apply exists_minimum G.certified card
  refine ⟨fun _ => True,⟨fun _ => Or.inl trivial,?_⟩⟩
  intro v hv
  exact Or.inl (fun w hw => hw.2 trivial)

theorem min_ordinary_exists (B : Set n) : ∃ D, G.minOrdinary B D := by
  apply exists_minimum (G.deletedDom B) card
  exact ⟨fun v => ¬ B v,⟨fun _ h => h,fun _ h => Or.inl h⟩⟩

theorem min_deletion_exists (H : G.nontrivial) : ∃ B D, G.minDeletion B D := by
  obtain ⟨D,hD⟩ := G.min_cert_exists
  exact ⟨_,_,(G.cert_opt_witness H hD).1⟩

-- Monotonicity is in the direction particular to these allowed deletions;
-- it is not asserted for arbitrary vertex deletion in an arbitrary graph.
theorem deletion_monotone (H : G.nontrivial) {A B D E : Set n}
    (hB : G.allowed B) (hAB : ∀ v, A v → B v)
    (hd : G.minOrdinary A D) (he : G.minOrdinary B E) : card D ≤ card E := by
  obtain ⟨hX,hXB,_⟩ := G.normalize_deleted hB he.1
  have hXA : G.deletedDom A (G.base (G.residualPart E)) :=
    ⟨fun v hv h => hXB.1 v hv (hAB v h),fun v _ => hX.2 v⟩
  exact Nat.le_trans (hd.2 _ hXA) (G.normalized_deleted_card H hB he.1)

-- Eliminate any assumption of an existing optimum for the universal version.
theorem every_minimum_shadowless_all_graphs :
    (∀ D, G.minCertified D → G.shadowless D) ↔
    (G.nontrivial ∧ ∀ B D, G.minDeletion B D → G.missed B = 0) := by
  constructor
  · intro h
    obtain ⟨D,hD⟩ := G.min_cert_exists
    have H := G.shadowless_nontrivial (h D hD)
    exact ⟨H,(G.every_minimum_shadowless H).mp h⟩
  · rintro ⟨H,h⟩
    exact (G.every_minimum_shadowless H).mpr h

-- The prior DD2 existence criterion, independently derived with no
-- minimum-certified-set condition. This clarifies why the original is stronger.
theorem any_shadowless_iff_attachment :
    (∃ D, G.shadowless D) ↔ (G.nontrivial ∧ ∀ w, G.weak w → ∃ z, G.residual z ∧ G.adj w z) := by
  constructor
  · rintro ⟨D,hD⟩
    have H := G.shadowless_nontrivial hD
    refine ⟨H,?_⟩
    intro w hw
    have hp := G.shadowless_no_mark hD
    apply Classical.byContradiction
    intro hn
    have hm : G.mark (G.residualPart D) w := ⟨hw,fun z hz ha => False.elim (hn ⟨z,hz,ha⟩)⟩
    exact (card_zero_iff _).mp hp w hm
  · rintro ⟨H,h⟩
    let X : Set n := fun v => G.residual v ∧ ∀ w, G.support w → ¬ G.adj v w
    have hX : G.admissible X := by
      refine ⟨fun v hv => hv.1,?_⟩
      intro v
      by_cases hs : G.support v
      · exact Or.inl (Or.inl hs)
      · by_cases hl : G.leaf v
        · obtain ⟨w,ha,hu⟩ := hl
          exact Or.inr ⟨w,Or.inl ⟨v,⟨w,ha,hu⟩,G.symm ha⟩,ha⟩
        · by_cases hN : ∃ w, G.support w ∧ G.adj v w
          · obtain ⟨w,hw,ha⟩ := hN
            exact Or.inr ⟨w,Or.inl hw,ha⟩
          · exact Or.inl (Or.inr ⟨⟨hl,hs⟩,fun w hw ha => hN ⟨w,hw,ha⟩⟩)
    have hp : G.penalty X = 0 := by
      apply (card_zero_iff _).mpr
      intro w hm
      obtain ⟨z,hz,ha⟩ := h w hm.1
      exact (hm.2 z hz ha).2 w (G.weak_support hm.1) (G.symm ha)
    obtain ⟨D,hD,_⟩ := G.relaxed_to_shadowless H hX hp
    exact ⟨D,hD⟩

#print axioms repair
#print axioms certified_deletion_iff
#print axioms shadowless_deletion_iff
#print axioms exact_shadow_spectrum
#print axioms original_characterization
#print axioms every_minimum_shadowless
#print axioms min_cert_exists
#print axioms min_ordinary_exists
#print axioms deletion_monotone
#print axioms every_minimum_shadowless_all_graphs
#print axioms any_shadowless_iff_attachment

end Graph
end
end Shadowless18
