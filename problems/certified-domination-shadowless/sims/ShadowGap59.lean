import Std

/-! Independent graph-level bound for the minimum-shadowless gap.
A finite graph is a symmetric, irreflexive relation on Fin n.
Cardinalities are literal counts over all vertices. -/
namespace ShadowGap59
open Classical
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p
abbrev VSet (n : Nat) := Fin n → Prop

def card {n : Nat} (P : VSet n) : Nat :=
  (List.finRange n).countP (fun x => decide (P x))

theorem card_mono {n} {P Q : VSet n} (h : ∀ x, P x → Q x) :
    card P ≤ card Q := by
  apply List.countP_mono_left
  intro x _ hx
  simp only [decide_eq_true_eq] at hx ⊢
  exact h x hx

theorem card_congr {n} {P Q : VSet n} (h : ∀ x, P x ↔ Q x) :
    card P = card Q :=
  Nat.le_antisymm (card_mono fun x => (h x).mp) (card_mono fun x => (h x).mpr)

theorem card_pos {n} {P : VSet n} {x : Fin n} (h : P x) : 0 < card P := by
  unfold card
  apply List.countP_pos_iff.mpr
  exact ⟨x, List.mem_finRange x, by simp [h]⟩

theorem count_disjoint {α : Type} (xs : List α) (P Q : α → Prop)
    (h : ∀ x, ¬ (P x ∧ Q x)) :
    xs.countP (fun x => @decide (P x ∨ Q x) (Classical.propDecidable _)) =
      xs.countP (fun x => decide (P x)) + xs.countP (fun x => decide (Q x)) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.countP_cons, List.countP_cons, List.countP_cons, ih]
    by_cases hp : P a
    · have hq : ¬ Q a := fun hq => h a ⟨hp,hq⟩
      simp [hp,hq]; omega
    · by_cases hq : Q a <;> simp [hp,hq] <;> omega

theorem card_disjoint {n} {P Q : VSet n} (h : ∀ x, ¬ (P x ∧ Q x)) :
    card (fun x => P x ∨ Q x) = card P + card Q :=
  count_disjoint (List.finRange n) P Q h

theorem card_singleton {n} (x : Fin n) : card (fun y => y = x) = 1 := by
  have hn := (List.nodup_iff_count.mp (List.nodup_finRange n)) x
  have he : card (fun y => y = x) = (List.finRange n).count x := by
    unfold card
    apply List.countP_congr
    intro y _
    simp [BEq.beq]
  have hp := card_pos (P := fun y => y = x) (x := x) rfl
  omega

theorem card_pair {n} {x y : Fin n} (h : x ≠ y) :
    card (fun z => z = x ∨ z = y) = 2 := by
  rw [card_disjoint (P := fun z => z = x) (Q := fun z => z = y)
    (fun z hz => h (hz.1.symm.trans hz.2)), card_singleton, card_singleton]

theorem card_univ (n : Nat) : card (fun _ : Fin n => True) = n := by
  unfold card
  simp

theorem card_partition {n} (P : VSet n) :
    card P + card (fun x => ¬ P x) = n := by
  rw [← card_disjoint (P := P) (Q := fun x => ¬ P x) (fun _ h => h.2 h.1)]
  rw [card_congr (Q := fun _ => True) (fun x => by simp [em (P x)])]
  exact card_univ n

theorem card_diff {n} {P Q : VSet n} (h : ∀ x, P x → Q x) :
    card Q = card P + card (fun x => Q x ∧ ¬ P x) := by
  rw [← card_disjoint (P := P) (Q := fun x => Q x ∧ ¬ P x) (fun _ h => h.2.2 h.1)]
  apply card_congr
  intro x
  constructor
  · intro hx
    by_cases hp : P x
    · exact Or.inl hp
    · exact Or.inr ⟨hx,hp⟩
  · rintro (hp | hq)
    · exact h x hp
    · exact hq.1

theorem two_points_le {n} {P : VSet n} {x y : Fin n} (hx : P x) (hy : P y)
    (hne : x ≠ y) : 2 ≤ card P := by
  rw [← card_pair hne]
  exact card_mono (fun z hz => by rcases hz with h | h <;> subst z <;> assumption)

theorem card_zero {n} {P : VSet n} (h : ∀ x, ¬ P x) : card P = 0 := by
  unfold card
  rw [List.countP_eq_zero]
  intro x _
  simp [h x]

theorem card_drop {n} {P : VSet n} {x : Fin n} (hx : P x) :
    card P = card (fun y => P y ∧ y ≠ x) + 1 := by
  have hh : card P = card (fun y => (P y ∧ y ≠ x) ∨ y = x) := by
    apply card_congr
    intro y
    constructor
    · intro hy
      by_cases he : y = x
      · exact Or.inr he
      · exact Or.inl ⟨hy,he⟩
    · rintro (hy | rfl)
      · exact hy.1
      · exact hx
  rw [hh, card_disjoint (fun y hy => hy.1.2 hy.2), card_singleton]

-- Counting a left-total relation with at most one left preimage per right point.
-- The proof removes one pair and recurses on the cardinality of the source.
theorem card_rel_le {n} (P Q : VSet n) (R : Fin n → Fin n → Prop)
    (ht : ∀ x, P x → ∃ y, Q y ∧ R x y)
    (hu : ∀ x x' y, P x → P x' → Q y → R x y → R x' y → x = x') :
    card P ≤ card Q := by
  generalize he : card P = k
  induction k using Nat.strongRecOn generalizing P Q with
  | ind k ih =>
    by_cases hz : k = 0
    · omega
    · have hex : ∃ x, P x := by
        apply Classical.byContradiction
        intro hn
        have h0 := card_zero (P := P) (fun x hx => hn ⟨x,hx⟩)
        omega
      obtain ⟨x,hx⟩ := hex
      obtain ⟨y,hy,hxy⟩ := ht x hx
      have hp := card_drop hx
      have hq := card_drop hy
      have ht' : ∀ z, P z ∧ z ≠ x → ∃ w, (Q w ∧ w ≠ y) ∧ R z w := by
        intro z hz
        obtain ⟨w,hw,hzw⟩ := ht z hz.1
        refine ⟨w,⟨hw,?_⟩,hzw⟩
        intro h
        subst w
        exact hz.2 (hu z x y hz.1 hx hy hzw hxy)
      have hu' : ∀ z z' w, (P z ∧ z ≠ x) → (P z' ∧ z' ≠ x) →
          (Q w ∧ w ≠ y) → R z w → R z' w → z = z' :=
        fun z z' w hz hz' hw hr hr' => hu z z' w hz.1 hz'.1 hw.1 hr hr'
      have hl : card (fun z => P z ∧ z ≠ x) < k := by omega
      have hi := ih _ hl (fun z => P z ∧ z ≠ x) (fun w => Q w ∧ w ≠ y)
        ht' hu' rfl
      omega

structure Graph (n : Nat) where
  adj : Fin n → Fin n → Prop
  symm : ∀ {v w}, adj v w → adj w v
  loopless : ∀ v, ¬ adj v v

namespace Graph
variable {n : Nat} (G : Graph n)

def leaf (v : Fin n) : Prop :=
  ∃ w, G.adj v w ∧ ∀ z, G.adj v z → z = w
def support (v : Fin n) : Prop := ∃ l, G.leaf l ∧ G.adj v l
def weak (v : Fin n) : Prop :=
  ∃ l, G.leaf l ∧ G.adj v l ∧ ∀ l', G.leaf l' → G.adj v l' → l' = l
def dominates (D : VSet n) : Prop :=
  ∀ v, D v ∨ ∃ w, D w ∧ G.adj v w
def outside (D : VSet n) (v w : Fin n) : Prop := G.adj v w ∧ ¬ D w
def twoOut (D : VSet n) (v : Fin n) : Prop :=
  ∃ y z, G.outside D v y ∧ G.outside D v z ∧ y ≠ z
def shadowless (D : VSet n) : Prop :=
  G.dominates D ∧ ∀ v, D v → G.twoOut D v
def certified (D : VSet n) : Prop :=
  G.dominates D ∧ ∀ v, D v → (∀ w, ¬ G.outside D v w) ∨ G.twoOut D v
def minimalCert (D : VSet n) : Prop :=
  G.certified D ∧ ∀ C, G.certified C → card D ≤ card C
def minimalShadowless (D : VSet n) : Prop :=
  G.shadowless D ∧ ∀ C, G.shadowless C → card D ≤ card C

theorem leaf_unique {v x y} (hl : G.leaf v) (hx : G.adj v x)
    (hy : G.adj v y) : x = y := by
  obtain ⟨w,_,hu⟩ := hl
  exact (hu x hx).trans (hu y hy).symm

theorem supports_forced {D : VSet n} (hD : G.certified D) :
    ∀ v, G.support v → D v := by
  intro v hv
  obtain ⟨l,hl,ha⟩ := hv
  apply Classical.byContradiction
  intro hn
  obtain hd | ⟨w,hw,hlw⟩ := hD.1 l
  · obtain hz | ht := hD.2 l hd
    · exact hz v ⟨G.symm ha,hn⟩
    · obtain ⟨a,b,ha',hb',hne⟩ := ht
      exact hne (G.leaf_unique hl ha'.1 hb'.1)
  · have h : w = v := G.leaf_unique hl hlw (G.symm ha)
    exact hn (h ▸ hw)

theorem shadowless_cert {E : VSet n} (hE : G.shadowless E) : G.certified E :=
  ⟨hE.1,fun v hv => Or.inr (hE.2 v hv)⟩

theorem leaves_outside {E : VSet n} (hE : G.shadowless E) :
    ∀ v, G.leaf v → ¬ E v := by
  intro v hl hv
  obtain ⟨a,b,ha,hb,hne⟩ := hE.2 v hv
  exact hne (G.leaf_unique hl ha.1 hb.1)

theorem weak_support {v} (h : G.weak v) : G.support v := by
  obtain ⟨l,hl,ha,_⟩ := h
  exact ⟨l,hl,ha⟩

theorem weak_leaves : card G.weak ≤ card G.leaf := by
  apply card_rel_le G.weak G.leaf G.adj
  · intro v hv
    obtain ⟨l,hl,ha,_⟩ := hv
    exact ⟨l,hl,ha⟩
  · intro x x' l _ _ hl hx hx'
    exact G.leaf_unique hl (G.symm hx) (G.symm hx')

theorem twoOut_antitone {D E : VSet n} (h : ∀ x, D x → E x) {v}
    (ht : G.twoOut E v) : G.twoOut D v := by
  obtain ⟨y,z,hy,hz,hne⟩ := ht
  exact ⟨y,z,⟨hy.1,fun hd => hy.2 (h y hd)⟩,
    ⟨hz.1,fun hd => hz.2 (h z hd)⟩,hne⟩

-- A shadowless set witnesses that every support already has at least two
-- neighbors outside the entire support set.
theorem support_lit {E : VSet n} (hE : G.shadowless E) :
    ∀ v, G.support v → G.twoOut G.support v := by
  intro v hv
  have hs := G.supports_forced (G.shadowless_cert hE)
  exact G.twoOut_antitone hs (hE.2 v (hs v hv))

theorem has_neighbor {E : VSet n} (hE : G.shadowless E) :
    ∀ v, ∃ w, G.adj v w := by
  intro v
  obtain hv | ⟨w,_,ha⟩ := hE.1 v
  · obtain ⟨y,z,hy,_,_⟩ := hE.2 v hv
    exact ⟨y,hy.1⟩
  · exact ⟨w,ha⟩

-- If no shadowless set is as small as D, D has at least two vertices
-- beyond its forced supports. This argument does NOT use the deletion
-- theorem, and does not assume D is a minimum certified set.
theorem cost_lower {D E : VSet n} (hD : G.certified D) (hE : G.shadowless E)
    (hstrict : ∀ C, G.shadowless C → card D < card C) :
    card G.support + 2 ≤ card D := by
  have hs := G.supports_forced hD
  have heq := card_diff hs
  apply Classical.byContradiction
  intro hn
  have hsmall : card (fun x => D x ∧ ¬ G.support x) ≤ 1 := by omega
  have hsD : ∀ v, G.support v → G.twoOut D v := by
    intro v hv
    obtain hz | ht := hD.2 v (hs v hv)
    · obtain ⟨a,b,ha,hb,hab⟩ := G.support_lit hE v hv
      have hda : D a := by
        apply Classical.byContradiction
        intro hn
        exact hz a ⟨ha.1,hn⟩
      have hdb : D b := by
        apply Classical.byContradiction
        intro hn
        exact hz b ⟨hb.1,hn⟩
      have htwo := two_points_le (P := fun x => D x ∧ ¬ G.support x)
        ⟨hda,ha.2⟩ ⟨hdb,hb.2⟩ hab
      omega
    · exact ht
  have hnot : ¬ G.shadowless D := by
    intro h
    have := hstrict D h
    omega
  have hex : ∃ v, D v ∧ (∀ w, ¬ G.outside D v w) := by
    apply Classical.byContradiction
    intro h
    apply hnot
    refine ⟨hD.1,?_⟩
    intro v hv
    obtain hz | ht := hD.2 v hv
    · exact False.elim (h ⟨v,hv,hz⟩)
    · exact ht
  obtain ⟨v,hv,hzero⟩ := hex
  have hvS : ¬ G.support v := by
    intro h
    obtain ⟨y,z,hy,_,_⟩ := hsD v h
    exact hzero y hy
  have only_v : ∀ x, D x → ¬ G.support x → x = v := by
    intro x hx hxs
    apply Classical.byContradiction
    intro hne
    have htwo := two_points_le (P := fun x => D x ∧ ¬ G.support x)
      ⟨hx,hxs⟩ ⟨hv,hvS⟩ hne
    omega
  have hdS : G.dominates G.support := by
    intro x
    by_cases hx : G.support x
    · exact Or.inl hx
    · by_cases hxd : D x
      · have hvx := only_v x hxd hx
        subst x
        obtain ⟨w,hw⟩ := G.has_neighbor hE v
        have hdw : D w := by
          apply Classical.byContradiction
          intro h
          exact hzero w ⟨hw,h⟩
        have hws : G.support w := by
          apply Classical.byContradiction
          intro h
          have he := only_v w hdw h
          exact G.loopless v (he ▸ hw)
        exact Or.inr ⟨w,hws,hw⟩
      · obtain h | ⟨w,hw,ha⟩ := hD.1 x
        · exact False.elim (hxd h)
        · have hws : G.support w := by
            apply Classical.byContradiction
            intro h
            have he := only_v w hw h
            subst w
            exact hzero x ⟨G.symm ha,hxd⟩
          exact Or.inr ⟨w,hws,ha⟩
  have hshadow : G.shadowless G.support := ⟨hdS,G.support_lit hE⟩
  have hcontr := hstrict _ hshadow
  have hm := card_mono hs
  omega

-- A shadowless set which is larger than a certified set must contain
-- a non-support, non-leaf vertex, whose two outside neighbors are distinct
-- from every leaf. This gives q + |L| + 2 <= n.
theorem shadowless_upper {D E : VSet n} (hD : G.certified D)
    (hE : G.shadowless E) (hlt : card D < card E) :
    card E + card G.leaf + 2 ≤ n := by
  have hsD := G.supports_forced hD
  have hsE := G.supports_forced (G.shadowless_cert hE)
  have heL := G.leaves_outside hE
  have hex : ∃ v, E v ∧ ¬ G.support v := by
    apply Classical.byContradiction
    intro h
    have hsub : ∀ v, E v → G.support v := by
      intro v hv
      apply Classical.byContradiction
      intro hn
      exact h ⟨v,hv,hn⟩
    have hh := card_mono (fun v hv => hsD v (hsub v hv))
    omega
  obtain ⟨v,hv,hvS⟩ := hex
  obtain ⟨a,b,ha,hb,hab⟩ := hE.2 v hv
  have hal : ¬ G.leaf a := fun h => hvS ⟨a,h,ha.1⟩
  have hbl : ¬ G.leaf b := fun h => hvS ⟨b,h,hb.1⟩
  have hu : card (fun x => G.leaf x ∨ (x = a ∨ x = b)) = card G.leaf + 2 := by
    rw [card_disjoint (fun x hx => by
      rcases hx.2 with he | he
      · exact hal (he ▸ hx.1)
      · exact hbl (he ▸ hx.1)), card_pair hab]
  have hm := card_mono (P := fun x => G.leaf x ∨ (x = a ∨ x = b))
    (Q := fun x => ¬ E x) (fun x hx => by
      rcases hx with hl | h
      · exact heL x hl
      · rcases h with he | he
        · exact he.symm ▸ ha.2
        · exact he.symm ▸ hb.2)
  have hp := card_partition E
  omega

-- Direct literal graph statement. Both minimizers are ordinary finite
-- sets, not abstract numerical witnesses. The formula is a truncated
-- natural-number difference, i.e. max(0,n-2k-4).
theorem fixed_weak_gap {D E : VSet n} (hD : G.minimalCert D)
    (hE : G.minimalShadowless E) :
    card E - card D ≤ n - 2 * card G.weak - 4 := by
  by_cases hlt : card D < card E
  · have hstrict : ∀ C, G.shadowless C → card D < card C :=
      fun C hc => Nat.lt_of_lt_of_le hlt (hE.2 C hc)
    have hc := G.cost_lower hD.1 hE.1 hstrict
    have hq := G.shadowless_upper hD.1 hE.1 hlt
    have hs := card_mono (P := G.weak) (Q := G.support) (fun _ hw => G.weak_support hw)
    have hl := G.weak_leaves
    omega
  · omega

theorem fixed_weak_equality_counts {D E : VSet n} (hD : G.minimalCert D)
    (hE : G.minimalShadowless E) (hlt : card D < card E)
    (heq : card E - card D = n - 2 * card G.weak - 4) :
    card G.support = card G.weak ∧ card G.leaf = card G.weak ∧
    card D = card G.weak + 2 ∧ card E + card G.weak + 2 = n := by
  have hstrict : ∀ C, G.shadowless C → card D < card C :=
    fun C hc => Nat.lt_of_lt_of_le hlt (hE.2 C hc)
  have hc := G.cost_lower hD.1 hE.1 hstrict
  have hq := G.shadowless_upper hD.1 hE.1 hlt
  have hs := card_mono (P := G.weak) (Q := G.support) (fun _ hw => G.weak_support hw)
  have hl := G.weak_leaves
  omega

#print axioms weak_leaves
#print axioms cost_lower
#print axioms shadowless_upper
#print axioms fixed_weak_gap
#print axioms fixed_weak_equality_counts
end Graph
end
end ShadowGap59
