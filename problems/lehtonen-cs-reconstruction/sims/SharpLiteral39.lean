import Std

/-! Literal all-size lower obstruction for strong cs reconstruction.
The finite word is a natural-number-valued function on positions [0,2r-1),
with alphabet [0,r]. Values outside the position range are ignored.
No Mathlib, axioms, sorry, native reflection, or bounded enumeration. -/
namespace SharpLiteral39

def arity (r : Nat) := 2*r-1
def support (r : Nat) (x : Nat → Nat) : List Nat :=
  (List.range (arity r)).filter (fun i => x i != 0)
def active (r : Nat) (x : Nat → Nat) : Prop :=
  (List.map x (support r x)).Perm (List.range' 1 r)
def special (r : Nat) (x : Nat → Nat) : Prop :=
  ∀ i, i < arity r → (x i ≠ 0 ↔ i < r)
def rankSwap (r i : Nat) : Nat :=
  if i = r-2 then r-1 else if i = r-1 then r-2 else i

def endpoint (r : Nat) (x rank : Nat → Nat) : Prop :=
  ∃ h j, h < arity r ∧ j < arity r ∧ x h = 1 ∧ x j = r ∧
    ∀ t, t < arity r → x t ≠ 0 → rank h ≤ rank t ∧ rank t ≤ rank j

def orderedF (r : Nat) (x rank : Nat → Nat) : Prop :=
  active r x ∧ endpoint r x rank

def f (r : Nat) (x : Nat → Nat) : Prop := orderedF r x id

def g (r : Nat) (x : Nat → Nat) : Prop :=
  active r x ∧ (ifSpecial r x)
where ifSpecial (r : Nat) (x : Nat → Nat) : Prop :=
  (special r x ∧ endpoint r x (rankSwap r)) ∨
  (¬special r x ∧ endpoint r x id)

-- All nonzero labels occur once, and there are exactly r nonzero slots.
theorem support_mem {r x i} : i ∈ support r x ↔ i < arity r ∧ x i ≠ 0 := by
  simp [support]

theorem support_nodup (r) (x) : (support r x).Nodup :=
  List.nodup_range.sublist (by exact List.filter_sublist)

theorem support_length {r x} (h : active r x) : (support r x).length = r := by
  simpa [active] using h.length_eq

theorem active_nodup_labels {r x} (h : active r x) : (List.map x (support r x)).Nodup :=
  h.nodup_iff.mpr List.nodup_range'

theorem active_unique {r x i j} (h : active r x) (hi : i < arity r)
    (hj : j < arity r) (hne : i ≠ j) (heq : x i = x j) : x i = 0 := by
  by_cases hn : x i = 0
  · exact hn
  exfalso
  have mi : i ∈ support r x := support_mem.mpr ⟨hi, hn⟩
  have mj : j ∈ support r x := support_mem.mpr ⟨hj, by simpa [← heq] using hn⟩
  have qi := List.idxOf_lt_length_iff.mpr mi
  have qj := List.idxOf_lt_length_iff.mpr mj
  have ei := List.getElem_idxOf qi
  have ej := List.getElem_idxOf qj
  have nd := active_nodup_labels h
  have li : (List.idxOf i (support r x)) < (List.map x (support r x)).length := by simpa using qi
  have lj : (List.idxOf j (support r x)) < (List.map x (support r x)).length := by simpa using qj
  have eq : (List.map x (support r x))[List.idxOf i (support r x)] =
      (List.map x (support r x))[List.idxOf j (support r x)] := by
    simpa [List.getElem_map, ei, ej] using heq
  have qeq := (nd.getElem_inj (hi := li) (hj := lj)).mp eq
  exact hne (by simpa [qeq] using ei.symm.trans (by simp [qeq]))

-- At n=2r-1, all r nonzero positions lie in the initial r positions iff
-- the support equals the special initial block.
theorem no_late_special {r x} (h : active r x) (hr : 3 ≤ r)
    (hl : ∀ i, i < arity r → x i ≠ 0 → i < r) : special r x := by
  have he : support r x = (List.range r).filter (fun i => x i != 0) := by
    apply List.Perm.eq_of_pairwise (le := (· ≤ ·))
    · intro a b _ _ hab hba; omega
    · exact (List.pairwise_filter.mpr (List.pairwise_lt_range.imp (by intro a b h _ _; omega)))
    · exact (List.pairwise_filter.mpr (List.pairwise_lt_range.imp (by intro a b h _ _; omega)))
    · apply (List.perm_ext_iff_of_nodup (support_nodup r x) (List.nodup_range.sublist List.filter_sublist)).mpr
      intro i
      simp only [support_mem, List.mem_filter, List.mem_range, bne_iff_ne]
      constructor
      · rintro ⟨hi, hn⟩; exact ⟨hl i hi hn, hn⟩
      · rintro ⟨hi, hn⟩; exact ⟨by unfold arity; omega, hn⟩
  have hlen := support_length h
  rw [he] at hlen
  have all := List.length_filter_eq_length_iff.mp (by simpa using hlen : ((List.range r).filter (fun i => x i != 0)).length = (List.range r).length)
  intro i hi
  constructor
  · exact hl i hi
  · intro hir; simpa using all i (List.mem_range.mpr hir)

-- If the repeated pair is outside the initial block, at least one nonzero
-- coordinate precedes the swapped positions. This is the actual size argument.
theorem has_early {r x i j} (hr : 3 ≤ r) (h : active r x)
    (hi : r ≤ i) (hj : r ≤ j) (hin : i < arity r) (hjn : j < arity r)
    (hne : i ≠ j) (hz : x i = 0) (hw : x j = 0) :
    ∃ t, t < r-2 ∧ x t ≠ 0 := by
  apply Classical.byContradiction
  intro no
  have hiL : i ∈ List.range' (r-2) (r+1) := by
    apply List.mem_range'.mpr
    refine ⟨i-(r-2), ?_, ?_⟩ <;> simp [arity] at * <;> omega
  have hjL : j ∈ (List.range' (r-2) (r+1)).erase i := by
    apply (List.mem_erase_of_ne hne.symm).mpr
    apply List.mem_range'.mpr
    refine ⟨j-(r-2), ?_, ?_⟩ <;> simp [arity] at * <;> omega
  have sub : support r x ⊆ ((List.range' (r-2) (r+1)).erase i).erase j := by
    intro t ht
    obtain ⟨htn, htx⟩ := support_mem.mp ht
    have htlo : r-2 ≤ t := by
      apply Classical.byContradiction
      intro hlow
      exact no ⟨t, by omega, htx⟩
    have nei : t ≠ i := by intro e; exact htx (e ▸ hz)
    have nej : t ≠ j := by intro e; exact htx (e ▸ hw)
    apply (List.mem_erase_of_ne nej).mpr
    apply (List.mem_erase_of_ne nei).mpr
    apply List.mem_range'.mpr
    refine ⟨t-(r-2), ?_, ?_⟩ <;> simp [arity] at * <;> omega
  have bound := (support_nodup r x).length_le_of_subset sub
  rw [support_length h, List.length_erase_of_mem hjL, List.length_erase_of_mem hiL, List.length_range'] at bound
  omega

-- A swap of adjacent ranks can alter only their mutual comparison.
theorem swap_order {r a b} (hr : 3 ≤ r)
    (h₁ : ¬ (a = r-2 ∧ b = r-1))
    (h₂ : ¬ (a = r-1 ∧ b = r-2)) :
    rankSwap r a ≤ rankSwap r b ↔ a ≤ b := by
  unfold rankSwap
  split <;> split <;> (try split) <;> (try split) <;> omega

theorem swap_invol {r} (hr : 3 ≤ r) (i : Nat) : rankSwap r (rankSwap r i) = i := by
  unfold rankSwap
  split <;> split <;> (try split) <;> omega

theorem swap_bound {r i} (hr : 3 ≤ r) (hi : i < arity r) : rankSwap r i < arity r := by
  unfold rankSwap arity at *
  split <;> (try split) <;> omega

theorem swap_fixed {r i} (hi : r ≤ i) : rankSwap r i = i := by
  by_cases hr : 2 ≤ r
  · unfold rankSwap; split <;> (try split) <;> omega
  · cases r <;> simp_all [rankSwap] <;> omega

-- The extrema predicate agrees whenever both swapped positions are not
-- simultaneously occupied, or they lie strictly inside the occupied range.
theorem swap_endpoint {r x} (hr : 3 ≤ r)
    (h : x (r-2) = 0 ∨ x (r-1) = 0 ∨
      (∃ l u, l < r-2 ∧ r-1 < u ∧ u < arity r ∧ x l ≠ 0 ∧ x u ≠ 0)) :
    endpoint r x (rankSwap r) ↔ endpoint r x id := by
  have ar : r-2 < arity r := by unfold arity; omega
  have br : r-1 < arity r := by unfold arity; omega
  have hlt : ∀ l, l < r-2 → rankSwap r l = l := by
    intro l hl; unfold rankSwap; split <;> (try split) <;> omega
  have hgt : ∀ u, r-1 < u → rankSwap r u = u := by
    intro u hu; unfold rankSwap; split <;> (try split) <;> omega
  have hn : ∀ a b, x a ≠ 0 → x b ≠ 0 →
      (a ≠ r-2 ∨ b ≠ r-1) → (a ≠ r-1 ∨ b ≠ r-2) →
      (rankSwap r a ≤ rankSwap r b ↔ a ≤ b) := by
    intro a b _ _ h1 h2
    apply swap_order hr <;> omega
  constructor
  · rintro ⟨a,b,ha,hb,ha1,hbr,H⟩
    have hax : x a ≠ 0 := by omega
    have hbx : x b ≠ 0 := by omega
    refine ⟨a,b,ha,hb,ha1,hbr,?_⟩
    intro t ht htx
    obtain ⟨hat, tb⟩ := H t ht htx
    change a ≤ t ∧ t ≤ b
    constructor
    · by_cases eq1 : a = r-2 ∧ t = r-1
      · omega
      by_cases eq2 : a = r-1 ∧ t = r-2
      · rw [eq2.1] at hax
        rw [eq2.2] at htx
        rcases h with hz | hw | ⟨l,u,hl,hu,hun,hlx,hux⟩
        · contradiction
        · contradiction
        · have al := (H l (by omega) hlx).1
          rw [hlt l hl] at al
          simp [rankSwap, eq2.1, show r-1 ≠ r-2 by omega] at al
          omega
      exact (swap_order hr eq1 eq2).mp hat
    · by_cases eq1 : t = r-2 ∧ b = r-1
      · omega
      by_cases eq2 : t = r-1 ∧ b = r-2
      · rw [eq2.1] at htx
        rw [eq2.2] at hbx
        rcases h with hz | hw | ⟨l,u,hl,hu,hun,hlx,hux⟩
        · contradiction
        · contradiction
        · have ub := (H u hun hux).2
          rw [hgt u hu] at ub
          simp [rankSwap, eq2.2] at ub
          omega
      exact (swap_order hr eq1 eq2).mp tb
  · rintro ⟨a,b,ha,hb,ha1,hbr,H⟩
    have hax : x a ≠ 0 := by omega
    have hbx : x b ≠ 0 := by omega
    refine ⟨a,b,ha,hb,ha1,hbr,?_⟩
    intro t ht htx
    obtain ⟨hat,tb⟩ := H t ht htx
    change a ≤ t at hat
    change t ≤ b at tb
    constructor
    · by_cases eq1 : a = r-2 ∧ t = r-1
      · rw [eq1.1] at hax
        rw [eq1.2] at htx
        rcases h with hz | hw | ⟨l,u,hl,hu,hun,hlx,hux⟩
        · contradiction
        · contradiction
        · have al := (H l (by omega) hlx).1
          change a ≤ l at al
          omega
      by_cases eq2 : a = r-1 ∧ t = r-2
      · omega
      exact (swap_order hr eq1 eq2).mpr hat
    · by_cases eq1 : t = r-2 ∧ b = r-1
      · rw [eq1.1] at htx
        rw [eq1.2] at hbx
        rcases h with hz | hw | ⟨l,u,hl,hu,hun,hlx,hux⟩
        · contradiction
        · contradiction
        · have ub := (H u hun hux).2
          change u ≤ b at ub
          omega
      by_cases eq2 : t = r-1 ∧ b = r-2
      · omega
      exact (swap_order hr eq1 eq2).mpr tb

-- Equalities on *all* diagonal inputs, not merely an order-profile test.
theorem local_card {r x i j} (hr : 3 ≤ r) (hi : i < arity r)
    (hj : j < arity r) (hne : i ≠ j) (heq : x i = x j) :
    g r x ↔ orderedF r x (if r ≤ i ∧ r ≤ j then rankSwap r else id) := by
  unfold g orderedF g.ifSpecial
  by_cases act : active r x
  · simp only [act, true_and]
    have zi := active_unique act hi hj hne heq
    have zj : x j = 0 := heq ▸ zi
    by_cases sp : special r x
    · have hri : r ≤ i := by
        by_cases h : i < r
        · exact False.elim ((sp i hi).mpr h zi)
        · omega
      have hrj : r ≤ j := by
        by_cases h : j < r
        · exact False.elim ((sp j hj).mpr h zj)
        · omega
      simp [sp, hri, hrj]
    · simp [sp]
      by_cases outside : r ≤ i ∧ r ≤ j
      · rw [ite_eq_left outside]
        symm
        apply swap_endpoint hr
        by_cases a : x (r-2) = 0
        · exact Or.inl a
        by_cases b : x (r-1) = 0
        · exact Or.inr (Or.inl b)
        right; right
        obtain ⟨l,hl,hlx⟩ := has_early hr act outside.1 outside.2 hi hj hne zi zj
        have late : ∃ u, r-1 < u ∧ u < arity r ∧ x u ≠ 0 := by
          apply Classical.byContradiction
          intro no
          apply sp (no_late_special act hr ?_)
          intro u hun hux
          by_cases hur : u < r
          · exact hur
          · exact False.elim (no ⟨u, by omega, hun, hux⟩)
        obtain ⟨u,hu,hun,hux⟩ := late
        exact ⟨l,u,hl,hu,hun,hlx,hux⟩
      · rw [ite_eq_right outside]
  · simp [act]

-- A useful literal characterization of the active content.
theorem active_exists {r x a} (h : active r x) (ha : 1 ≤ a) (har : a ≤ r) :
    ∃ p, p < arity r ∧ x p = a := by
  have m : a ∈ List.range' 1 r := by
    apply List.mem_range'.mpr
    exact ⟨a-1, by omega, by simp; omega⟩
  have mm := h.mem_iff.mpr m
  obtain ⟨p,hp,hpx⟩ := List.mem_map.mp mm
  exact ⟨p,(support_mem.mp hp).1,hpx⟩

theorem active_bounded {r x} (h : active r x) {i} (hi : i < arity r) : x i ≤ r := by
  by_cases z : x i = 0
  · omega
  have m : x i ∈ List.map x (support r x) := List.mem_map.mpr ⟨i,support_mem.mpr ⟨hi,z⟩,rfl⟩
  obtain ⟨j,hj,hjv⟩ := List.mem_range'.mp (h.mem_iff.mp m)
  simp at hjv
  omega

theorem active_intro {r x} (hb : ∀ i, i < arity r → x i ≤ r)
    (he : ∀ a, 1 ≤ a → a ≤ r → ∃ p, p < arity r ∧ x p = a)
    (hu : ∀ i j, i < arity r → j < arity r → x i ≠ 0 → x i = x j → i = j) : active r x := by
  unfold active
  have nd : (List.map x (support r x)).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_iff_getElem]
    intro i j hi hj hij hEq
    have h₁ : i < (support r x).length := by simpa using hi
    have h₂ : j < (support r x).length := by simpa using hj
    have mi := support_mem.mp (List.getElem_mem h₁)
    have mj := support_mem.mp (List.getElem_mem h₂)
    have eq : x (support r x)[i] = x (support r x)[j] := by simpa using hEq
    have eq' := hu _ _ mi.1 mj.1 mi.2 eq
    have e := (support_nodup r x).getElem_inj.mp eq'
    omega
  apply (List.perm_ext_iff_of_nodup nd List.nodup_range').mpr
  intro a
  constructor
  · intro hm
    obtain ⟨p,hp,eq⟩ := List.mem_map.mp hm
    have pm := support_mem.mp hp
    have bound := hb p pm.1
    apply List.mem_range'.mpr
    exact ⟨a-1,by omega,by simp; omega⟩
  · intro hm
    obtain ⟨i,hi,hiv⟩ := List.mem_range'.mp hm
    simp at hiv
    obtain ⟨p,hp,eq⟩ := he a (by omega) (by omega)
    exact List.mem_map.mpr ⟨p,support_mem.mpr ⟨hp,by omega⟩,eq⟩

-- A two-sided inverse on the exact finite position range, not on all Nat.
def finitePerm (r : Nat) (σ τ : Nat → Nat) : Prop :=
  (∀ i, i < arity r → σ i < arity r) ∧
  (∀ i, i < arity r → τ i < arity r) ∧
  (∀ i, i < arity r → σ (τ i) = i) ∧
  (∀ i, i < arity r → τ (σ i) = i)

theorem active_reorder {r x σ τ} (h : finitePerm r σ τ) :
    active r (fun i => x (σ i)) ↔ active r x := by
  obtain ⟨bs,bt,st,ts⟩ := h
  have aux : ∀ (y a b : Nat → Nat), finitePerm r a b →
      active r y → active r (fun i => y (a i)) := by
    intro y a b H act
    obtain ⟨ba,bb,ab,baa⟩ := H
    apply active_intro
    · intro i hi; exact active_bounded act (ba i hi)
    · intro l hl hrl
      obtain ⟨p,hp,hpl⟩ := active_exists act hl hrl
      exact ⟨b p,bb p hp,by rw [ab p hp]; exact hpl⟩
    · intro i j hi hj hn eq
      have equal : a i = a j := by
        by_cases e : a i = a j
        · exact e
        · exact False.elim (hn (active_unique act (ba i hi) (ba j hj) e eq))
      calc
        i = b (a i) := (baa i hi).symm
        _ = b (a j) := congrArg b equal
        _ = j := baa j hj
  constructor
  · intro act
    have act' := aux (fun i => x (σ i)) τ σ ⟨bt,bs,ts,st⟩ act
    apply active_intro
    · intro i hi
      have b := active_bounded act' hi
      simpa only [st i hi] using b
    · intro l hl hrl
      obtain ⟨p,hp,eq⟩ := active_exists act' hl hrl
      exact ⟨p,hp,by simpa only [st p hp] using eq⟩
    · intro i j hi hj hn eq
      by_cases e : i = j
      · exact e
      · have bad := active_unique act' hi hj e (by simpa only [st i hi, st j hj] using eq)
        exact False.elim (hn (by simpa only [st i hi] using bad))
  · exact aux x σ τ ⟨bs,bt,st,ts⟩

-- Reordering coordinates by σ is exactly evaluation in inverse rank order τ.
theorem literal_reorder {r x σ τ} (h : finitePerm r σ τ) :
    f r (fun i => x (σ i)) ↔ orderedF r x τ := by
  unfold f orderedF
  rw [active_reorder h]
  obtain ⟨bs,bt,st,ts⟩ := h
  apply and_congr_right
  intro _
  unfold endpoint
  constructor
  · rintro ⟨a,b,ha,hb,hxa,hxb,H⟩
    refine ⟨σ a,σ b,bs a ha,bs b hb,hxa,hxb,?_⟩
    intro t ht hn
    have ht' := bt t ht
    have H' := H (τ t) ht' (by simpa only [st t ht] using hn)
    simpa only [ts a ha,ts b hb,id_eq] using H'
  · rintro ⟨a,b,ha,hb,hxa,hxb,H⟩
    refine ⟨τ a,τ b,bt a ha,bt b hb,?_,?_,?_⟩
    · simpa only [st a ha] using hxa
    · simpa only [st b hb] using hxb
    · intro t ht hn
      have H' := H (σ t) (bs t ht) hn
      simpa only [ts t ht,id_eq] using H'

theorem swap_perm {r} (hr : 3 ≤ r) : finitePerm r (rankSwap r) (rankSwap r) :=
  ⟨fun _ h => swap_bound hr h,fun _ h => swap_bound hr h,fun i _ => swap_invol hr i,fun i _ => swap_invol hr i⟩

def localSwap (r i j : Nat) : Nat → Nat := if r ≤ i ∧ r ≤ j then rankSwap r else id

theorem local_perm {r i j} (hr : 3 ≤ r) : finitePerm r (localSwap r i j) (localSwap r i j) := by
  unfold localSwap
  split
  · exact swap_perm hr
  · exact ⟨fun _ h => h,fun _ h => h,fun _ _ => rfl,fun _ _ => rfl⟩

theorem local_fixed {r i j} : localSwap r i j i = i ∧ localSwap r i j j = j := by
  unfold localSwap
  split
  · rename_i h; exact ⟨swap_fixed h.1,swap_fixed h.2⟩
  · exact ⟨rfl,rfl⟩

-- Every labelled pair has the same minor similarity class, by an actual
-- involutive permutation of coordinates fixing the identified pair.
theorem literal_card {r x i j} (hr : 3 ≤ r) (hi : i < arity r)
    (hj : j < arity r) (hne : i ≠ j) (heq : x i = x j) :
    g r x ↔ f r (fun t => x (localSwap r i j t)) := by
  exact (local_card hr hi hj hne heq).trans (literal_reorder (local_perm hr)).symm

-- Explicit witness words: intervalWord has one copy of each nonzero label.
def intervalWord (r off i : Nat) : Nat :=
  if off ≤ i ∧ i < off+r then i-off+1 else 0

theorem interval_active {r off} (h : off+r ≤ arity r) : active r (intervalWord r off) := by
  apply active_intro
  · intro i hi
    unfold intervalWord
    split <;> omega
  · intro a ha har
    refine ⟨off+a-1,by omega,?_⟩
    unfold intervalWord
    split <;> omega
  · intro i j hi hj hn eq
    unfold intervalWord at hn eq
    split at eq <;> (try split at eq) <;> simp_all <;> omega

theorem interval_support {r off i} : intervalWord r off i ≠ 0 ↔ off ≤ i ∧ i < off+r := by
  unfold intervalWord
  split <;> omega

theorem interval_label {r off i} (h : off ≤ i ∧ i < off+r) :
    intervalWord r off i = i-off+1 := by simp [intervalWord,h]

def witnessS (r : Nat) (i : Nat) := intervalWord r 0 (rankSwap r i)
def witnessT (r : Nat) := intervalWord r (r-2)

theorem witnessS_active {r} (hr : 3 ≤ r) : active r (witnessS r) :=
  (active_reorder (swap_perm hr)).mpr (interval_active (by unfold arity; omega))

theorem witnessT_active {r} (hr : 3 ≤ r) : active r (witnessT r) :=
  interval_active (by unfold arity; omega)

theorem witnessS_support {r i} (hr : 3 ≤ r) : witnessS r i ≠ 0 ↔ i < r := by
  unfold witnessS
  rw [interval_support]
  unfold rankSwap
  split <;> (try split) <;> omega

theorem witnessS_one {r} (hr : 3 ≤ r) : witnessS r 0 = 1 := by
  unfold witnessS
  have e : rankSwap r 0 = 0 := by unfold rankSwap; split <;> (try split) <;> omega
  rw [e,interval_label (by omega)]

theorem witnessS_last {r} (hr : 3 ≤ r) : witnessS r (r-2) = r := by
  unfold witnessS
  have e : rankSwap r (r-2) = r-1 := by simp [rankSwap]
  rw [e,interval_label (by omega)]
  omega

theorem witnessS_g {r} (hr : 3 ≤ r) : g r (witnessS r) := by
  refine ⟨witnessS_active hr,Or.inl ⟨fun _ _ => witnessS_support hr,?_⟩⟩
  refine ⟨0,r-2,by unfold arity; omega,by unfold arity; omega,witnessS_one hr,witnessS_last hr,?_⟩
  intro t ht hn
  have e : rankSwap r 0 = 0 := by unfold rankSwap; split <;> (try split) <;> omega
  have d : rankSwap r (r-2) = r-1 := by simp [rankSwap]
  rw [e,d]
  have h := (witnessS_support hr).mp hn
  unfold rankSwap
  split <;> (try split) <;> omega

theorem witnessT_first {r} (hr : 3 ≤ r) : witnessT r (r-2) = 1 := by
  unfold witnessT
  rw [interval_label (by omega)]
  omega

theorem witnessT_last {r} (hr : 3 ≤ r) : witnessT r (2*r-3) = r := by
  unfold witnessT
  rw [interval_label (by omega)]
  omega

theorem witnessT_g {r} (hr : 3 ≤ r) : g r (witnessT r) := by
  refine ⟨witnessT_active hr,Or.inr ⟨?_,?_⟩⟩
  · intro h
    have z := (h 0 (by unfold arity; omega)).mpr (by omega)
    have z' := (interval_support.mp z).1
    omega
  · refine ⟨r-2,2*r-3,by unfold arity; omega,by unfold arity; omega,witnessT_first hr,witnessT_last hr,?_⟩
    intro t ht hn
    have H := interval_support.mp hn
    change r-2 ≤ t ∧ t ≤ 2*r-3
    omega

-- A global order would have to put the two swapped positions in both orders.
-- The two actual witness words suffice; no enumeration of permutations.
theorem no_global_rank {r} (hr : 3 ≤ r) (rank : Nat → Nat)
    (inj : ∀ i j, i < arity r → j < arity r → rank i = rank j → i = j)
    (agree : ∀ x : Nat → Nat, (∀ i, i < arity r → x i ≤ r) →
      (g r x ↔ orderedF r x rank)) : False := by
  have a : r-2 < arity r := by unfold arity; omega
  have b : r-1 < arity r := by unfold arity; omega
  have s := (agree (witnessS r) (fun _ hi => active_bounded (witnessS_active hr) hi)).mp (witnessS_g hr)
  obtain ⟨act,h,j,hh,hj,hx,hjx,H⟩ := s
  have jeq : j = r-2 := by
    by_cases ne : j = r-2
    · exact ne
    · have z := active_unique act hj a ne (hjx.trans (witnessS_last hr).symm)
      omega
  have xb : witnessS r (r-1) ≠ 0 := (witnessS_support hr).mpr (by omega)
  have ba := (H (r-1) b xb).2
  rw [jeq] at ba
  have t := (agree (witnessT r) (fun _ hi => active_bounded (witnessT_active hr) hi)).mp (witnessT_g hr)
  obtain ⟨act',h',j',hh',hj',hx',hjx',H'⟩ := t
  have heq : h' = r-2 := by
    by_cases ne : h' = r-2
    · exact ne
    · have z := active_unique act' hh' a ne (hx'.trans (witnessT_first hr).symm)
      omega
  have xb' : witnessT r (r-1) ≠ 0 := interval_support.mpr (by omega)
  have ab := (H' (r-1) b xb').1
  rw [heq] at ab
  have e := inj (r-2) (r-1) a b (Nat.le_antisymm ab ba)
  omega

theorem no_global_permutation {r} (hr : 3 ≤ r) (σ τ : Nat → Nat)
    (p : finitePerm r σ τ) :
    ¬ (∀ x : Nat → Nat, (∀ i, i < arity r → x i ≤ r) →
      (g r x ↔ f r (fun i => x (σ i)))) := by
  intro h
  apply no_global_rank hr τ
  · intro i j hi hj e
    calc
      i = σ (τ i) := (p.2.2.1 i hi).symm
      _ = σ (τ j) := congrArg σ e
      _ = j := p.2.2.1 j hj
  · intro x hb
    exact (h x hb).trans (literal_reorder p)

-- Exact statement: two binary truth-valued functions over an (r+1)-letter
-- alphabet, pointwise matching minor classes, no possible global similarity.
theorem lower_obstruction (r : Nat) (hr : 3 ≤ r) :
    (∀ i j, i < arity r → j < arity r → i ≠ j →
      ∃ σ τ, finitePerm r σ τ ∧ σ i = i ∧ σ j = j ∧
      ∀ x, x i = x j → (g r x ↔ f r (fun t => x (σ t)))) ∧
    (∀ σ τ, finitePerm r σ τ →
      ¬ (∀ x, (∀ i, i < arity r → x i ≤ r) → (g r x ↔ f r (fun t => x (σ t))))) := by
  constructor
  · intro i j hi hj ne
    exact ⟨localSwap r i j,localSwap r i j,local_perm hr,local_fixed.1,local_fixed.2,
      fun _ eq => literal_card hr hi hj ne eq⟩
  · intro σ τ p
    exact no_global_permutation hr σ τ p

#print axioms lower_obstruction
#print axioms literal_card
#print axioms no_global_permutation

end SharpLiteral39
