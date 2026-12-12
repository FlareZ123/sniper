import OrderFourSharp67

namespace FinishFour67
open Pattern67 Extremal67 OrderFour67 SharpFour67
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def pair0 (j : Fin 4) : Fin 16 := ⟨1 + (single j).val, by
  rcases fin4_cases j with h|h|h|h <;> subst j <;> decide⟩

theorem pair0_bit : ∀ j : Fin 4, j ≠ 0 → ∀ i : Fin 4,
    bit (pair0 j) i = decide (i=0 ∨ i=j) := by decide

theorem pair0_other : ∀ j : Fin 4, j ≠ 0 → pair0 j ≠ 0 ∧ pair0 j ≠ 2 ∧ pair0 j ≠ 4 ∧ pair0 j ≠ 8 := by decide

theorem tail_single : ∀ j : Fin 4, j ≠ 0 → single j=2 ∨ single j=4 ∨ single j=8 := by decide

theorem tail_reindex : ∀ j : Fin 4, j ≠ 0 → ∃ t : Fin 3, t.succ=j := by decide

theorem normalized_profile_one {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (hn : n ≤ 22) (u : Fin n) (hu : Private adj d 0 u)
    (uu : ∀ v, Private adj d 0 v → v=u) :
    ∀ m, card adj d m = if m=0 then 4 else if m=2 ∨ m=4 ∨ m=8 then 2 else 1 := by
  have hp := card_pos adj d symm tri dinj indep dom noColor
  have ge : ∀ j : Fin 4, j ≠ 0 → 2 ≤ card adj d (single j) := by
    intro j hj
    have hpos := hp (single j) (by rcases fin4_cases j with h|h|h|h <;> subst j <;> decide)
    apply Classical.byContradiction
    intro hlt
    have he : card adj d (single j) = 1 := by omega
    obtain ⟨v,hv,uv⟩ := (unique_card_private adj d indep j).mp he
    exact two_unique_impossible adj d symm irrefl tri dinj indep dom noColor hn 0 j (Ne.symm hj) u v hu hv uu uv
  exact budget_one (card adj d) (by rwa [sum_card]) (card0 adj d dinj indep dom) hp
    (ge 1 (by decide)) (ge 2 (by decide)) (ge 3 (by decide))

theorem residual_private {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (hn : n ≤ 22) (u : Fin n) (hu : Private adj d 0 u)
    (uu : ∀ v, Private adj d 0 v → v=u)
    (prof : ∀ m, card adj d m = if m=0 then 4 else if m=2 ∨ m=4 ∨ m=8 then 2 else 1)
    (j : Fin 4) (hj : j ≠ 0) :
    ∃ r, Private adj d j r ∧ ¬ adj u r ∧ ∀ v, Private adj d j v → ¬ adj u v → v=r := by
  classical
  have notall : ¬ ∀ v, Private adj d j v → adj u v := by
    intro all
    let d' := swapAnchor d 0 u
    obtain ⟨di',in',do'⟩ := swap_properties adj d symm irrefl dinj indep dom 0 u hu uu
    obtain ⟨hself,uself⟩ := swap_unique_self adj d symm dinj indep dom 0 u hu uu
    obtain ⟨hm0,hm2,hm4,hm8⟩ := pair0_other j hj
    have hc : card adj d (pair0 j) = 1 := by simp [prof,hm0,hm2,hm4,hm8]
    obtain ⟨x,hx⟩ := card_one adj d (pair0 j) hc
    have xp : Pattern adj d (fun a => a=0 ∨ a=j) x := by
      have pat : ∀ a, adj x (d a) ↔ a=0 ∨ a=j := by
        intro a
        have h := (mask_eq_iff adj d x (pair0 j)).mp ((hx x).mpr rfl) a
        rw [pair0_bit j hj] at h
        simpa using h
      exact ⟨fun a he => indep a 0 (he.symm ▸ (pat 0).mpr (Or.inl rfl)),pat⟩
    have ux : ∀ v, Pattern adj d (fun a => a=0 ∨ a=j) v → v=x := by
      intro v hv
      apply (hx v).mp
      apply (mask_eq_iff adj d v (pair0 j)).mpr
      intro a
      rw [pair0_bit j hj]
      simpa using hv.2 a
    obtain ⟨hother,uother⟩ := swap_unique_other adj d symm tri indep 0 j (Ne.symm hj) u x hu xp ux all
    exact two_unique_impossible adj d' symm irrefl tri di' in' do' noColor hn 0 j (Ne.symm hj)
      (d 0) x hself hother uself uother
  have exr : ∃ r, Private adj d j r ∧ ¬ adj u r := by
    apply Classical.byContradiction
    intro h
    apply notall
    intro v hv
    apply Classical.byContradiction
    intro hne
    exact h ⟨v,hv,hne⟩
  obtain ⟨r,hr,hnr⟩ := exr
  obtain ⟨w,hw,hwadj⟩ := unique_private_neighbors adj d symm irrefl tri dinj indep dom noColor
    0 u hu uu (fun a => a=j) ⟨j,rfl⟩ (Ne.symm hj)
  have hne : r ≠ w := fun he => hnr (he.symm ▸ hwadj)
  have hc : card adj d (single j) = 2 := by
    rw [prof]
    rcases tail_single j hj with h|h|h <;> rw [h] <;> decide
  have hall := two_exact adj d (single j) hc r w hne ((private_mask adj d indep j r).mp hr)
    ((private_mask adj d indep j w).mp hw)
  refine ⟨r,hr,hnr,?_⟩
  intro v hv hnv
  rcases hall v ((private_mask adj d indep j v).mp hv) with he|he
  · exact he
  · exact False.elim (hnv (he.symm ▸ hwadj))

theorem residual_coverage {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (u : Fin n) (hu : Private adj d 0 u)
    (uu : ∀ v, Private adj d 0 v → v=u)
    (prof : ∀ m, card adj d m = if m=0 then 4 else if m=2 ∨ m=4 ∨ m=8 then 2 else 1)
    (v : Fin n) (hv : Outside d v) (hna : ¬ adj v (d 0)) (hnu : ¬ adj u v) :
    ∃ j : Fin 3, Private adj d j.succ v := by
  let m := mask adj d v
  have hm0 : m ≠ 0 := fun h => by
    obtain ⟨i,hi⟩ := (mask0_anchor adj d indep dom v).mp h
    exact hv i hi
  have hmb : bit m 0 = false := by
    cases h : bit m 0
    · rfl
    · exact False.elim (hna ((mask_spec adj d v 0).mpr h))
  have hcase : m=2 ∨ m=4 ∨ m=8 := by
    apply Classical.byContradiction
    intro h
    have hc : card adj d m = 1 := by simp [prof,hm0,h]
    have hne := mask_nonempty (k:=4) m (fun he => hm0 (Fin.ext he))
    obtain ⟨w,hw,ha⟩ := unique_private_neighbors adj d symm irrefl tri dinj indep dom noColor
      0 u hu uu _ hne (by rw [show m.val.testBit (0:Fin 4).val = false from hmb]; decide)
    have hw' := (mask_eq_iff adj d w m).mpr hw.2
    obtain ⟨x,hx⟩ := card_one adj d m hc
    have he : v=w := ((hx v).mp rfl).trans ((hx w).mp hw').symm
    exact hnu (he.symm ▸ ha)
  rcases hcase with h|h|h
  · exact ⟨0,(private_mask adj d indep 1 v).mpr h⟩
  · exact ⟨1,(private_mask adj d indep 2 v).mpr h⟩
  · exact ⟨2,(private_mask adj d indep 3 v).mpr h⟩

-- A triangle-free graph on three named vertices has an explicit two-coloring.
theorem fin3_cases : ∀ i : Fin 3, i=0 ∨ i=1 ∨ i=2 := by decide

theorem color_three {V : Type} (adj : Graph V) (r : Fin 3 → V)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False) :
    ∃ c : Fin 3 → Fin 2, ∀ i j, adj (r i) (r j) → c i ≠ c j := by
  have aux : ∀ i j l : Fin 3, i ≠ j → i ≠ l → j ≠ l →
      ∃ (c : Fin 3 → Fin 2), ∀ p q, p ≠ q → c p = c q → (p=i ∧ q=j) ∨ (p=j ∧ q=i) := by
    intro i j l hij hil hjl
    let c : Fin 3 → Fin 2 := fun t => if t=l then 1 else 0
    refine ⟨c,?_⟩
    intro p q hpq he
    rcases fin3_cases i with h|h|h <;> subst i <;>
      rcases fin3_cases j with h|h|h <;> subst j <;>
      rcases fin3_cases l with h|h|h <;> subst l <;>
      rcases fin3_cases p with h|h|h <;> subst p <;>
      rcases fin3_cases q with h|h|h <;> subst q <;> simp_all [c]
  have nonedge : ∃ i j l : Fin 3, i ≠ j ∧ i ≠ l ∧ j ≠ l ∧ ¬ adj (r i) (r j) := by
    by_cases h : adj (r 0) (r 1)
    · by_cases h' : adj (r 0) (r 2)
      · exact ⟨1,2,0,by decide,by decide,by decide,fun h'' => tri _ _ _ h h' h''⟩
      · exact ⟨0,2,1,by decide,by decide,by decide,h'⟩
    · exact ⟨0,1,2,by decide,by decide,by decide,h⟩
  obtain ⟨i,j,l,hij,hil,hjl,hno⟩ := nonedge
  obtain ⟨c,hc⟩ := aux i j l hij hil hjl
  refine ⟨c,?_⟩
  intro p q h he
  have hpq : p ≠ q := fun hh => irrefl (r p) (hh.symm ▸ h)
  rcases hc p q hpq he with ⟨hp,hq⟩|⟨hp,hq⟩
  · exact hno (hp ▸ hq ▸ h)
  · exact hno (symm _ _ (hp ▸ hq ▸ h))


def lift2 (c : Fin 2) : Fin 4 := Fin.castLE (by decide) c

def anchorColor (c : Fin 3 → Fin 2) (j : Fin 4) : Fin 4 :=
  Fin.cases 0 (fun i => if c i=0 then 1 else 0) j

theorem anchor_lt (c : Fin 3 → Fin 2) (j : Fin 4) : (anchorColor c j).val < 2 := by
  refine Fin.cases ?_ (fun i => ?_) j
  · change (0:Fin 4).val < 2; decide
  · change (if c i=0 then (1:Fin 4) else 0).val < 2
    split <;> decide

theorem anchor_ne (c : Fin 3 → Fin 2) (j : Fin 3) : anchorColor c j.succ ≠ lift2 (c j) := by
  change (if c j=0 then (1:Fin 4) else 0) ≠ lift2 (c j)
  cases h : c j using Fin.cases with
  | zero => decide
  | succ a =>
    have he : a=0 := Fin.ext (by have := a.isLt; omega)
    subst a
    decide

-- The two neighborhoods are independent; only three residual private
-- neighbors and the independent anchors remain. Two colors suffice there.
theorem residual_coloring {V : Type} (adj : Graph V) (d : Fin 4 → V) (u : V) (r : Fin 3 → V)
    (symm : ∀ a b, adj a b → adj b a) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ a b w, adj a b → adj a w → adj b w → False)
    (indep : Indep adj d) (pr : ∀ j, Private adj d j.succ (r j))
    (cover : ∀ v, Outside d v → ¬ adj v (d 0) → ¬ adj u v → ∃ j, v=r j) : Colorable adj 4 := by
  classical
  obtain ⟨c,hc⟩ := color_three adj r symm irrefl tri
  let valid := fun v (a : Fin 4) => (∃ j, d j=v ∧ a=anchorColor c j) ∨
    (Outside d v ∧ adj v (d 0) ∧ a=2) ∨
    (Outside d v ∧ ¬ adj v (d 0) ∧ adj u v ∧ a=3) ∨
    (∃ j, v=r j ∧ a=lift2 (c j))
  have ex : ∀ v, ∃ a, valid v a := by
    intro v
    by_cases h : ∃ j, d j=v
    · obtain ⟨j,hj⟩ := h
      exact ⟨anchorColor c j,Or.inl ⟨j,hj,rfl⟩⟩
    · have ho : Outside d v := fun j hj => h ⟨j,hj⟩
      by_cases ha : adj v (d 0)
      · exact ⟨2,Or.inr (Or.inl ⟨ho,ha,rfl⟩)⟩
      · by_cases hu : adj u v
        · exact ⟨3,Or.inr (Or.inr (Or.inl ⟨ho,ha,hu,rfl⟩))⟩
        · obtain ⟨j,hj⟩ := cover v ho ha hu
          exact ⟨lift2 (c j),Or.inr (Or.inr (Or.inr ⟨j,hj,rfl⟩))⟩
  let f := fun v => Classical.choose (ex v)
  have hf : ∀ v, valid v (f v) := fun v => Classical.choose_spec (ex v)
  have hvlt : ∀ j, (lift2 (c j)).val < 2 := fun j => (c j).isLt
  have ar : ∀ a j, adj (d a) (r j) → anchorColor c a ≠ lift2 (c j) := by
    intro a j h
    have he := ((pr j).2 a).mp (symm _ _ h)
    rw [he]
    exact anchor_ne c j
  refine ⟨f,?_⟩
  intro x y heq hxy
  have ht := congrArg Fin.val hxy
  rcases hf x with ⟨i,hi,ci⟩|⟨_,ha,ci⟩|⟨_,_,ha,ci⟩|⟨i,hi,ci⟩ <;>
    rcases hf y with ⟨j,hj,cj⟩|⟨_,hb,cj⟩|⟨_,_,hb,cj⟩|⟨j,hj,cj⟩
  · exact indep i j (hi.symm ▸ hj.symm ▸ heq)
  · rw [ci,cj] at ht; have := anchor_lt c i; omega
  · rw [ci,cj] at ht; have := anchor_lt c i; omega
  · exact ar i j (hi.symm ▸ hj ▸ heq) (ci.symm.trans (hxy.trans cj))
  · rw [ci,cj] at ht; have := anchor_lt c j; omega
  · exact tri x y (d 0) heq ha hb
  · rw [ci,cj] at ht; omega
  · rw [ci,cj] at ht; have := hvlt j; omega
  · rw [ci,cj] at ht; have := anchor_lt c j; omega
  · rw [ci,cj] at ht; omega
  · exact tri x y u heq (symm _ _ ha) (symm _ _ hb)
  · rw [ci,cj] at ht; have := hvlt j; omega
  · exact ar j i (hj.symm ▸ hi ▸ symm _ _ heq) (cj.symm.trans (hxy.symm.trans ci))
  · rw [ci,cj] at ht; have := hvlt i; omega
  · rw [ci,cj] at ht; have := hvlt i; omega
  · have hh := ci.symm.trans (hxy.trans cj)
    exact hc i j (hi ▸ hj ▸ heq) (Fin.ext (congrArg (fun z : Fin 4 => z.val) hh))

theorem normalized_one_impossible {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (indep : Indep adj d) (dom : Dom adj d)
    (noColor : ¬ Colorable adj 4) (hn : n ≤ 22) (u : Fin n) (hu : Private adj d 0 u)
    (uu : ∀ v, Private adj d 0 v → v=u) : False := by
  classical
  have prof := normalized_profile_one adj d symm irrefl tri dinj indep dom noColor hn u hu uu
  have ex : ∀ j : Fin 3, ∃ r, Private adj d j.succ r ∧ ¬ adj u r ∧ ∀ v, Private adj d j.succ v → ¬ adj u v → v=r :=
    fun j => residual_private adj d symm irrefl tri dinj indep dom noColor hn u hu uu prof j.succ (by
      intro h; have hv := congrArg Fin.val h; simp at hv)
  let r := fun j => Classical.choose (ex j)
  have hr : ∀ j, Private adj d j.succ (r j) ∧ ¬ adj u (r j) ∧ ∀ v, Private adj d j.succ v → ¬ adj u v → v=r j :=
    fun j => Classical.choose_spec (ex j)
  apply noColor
  apply residual_coloring adj d u r symm irrefl tri indep (fun j => (hr j).1)
  intro v hv hna hnu
  obtain ⟨j,hj⟩ := residual_coverage adj d symm irrefl tri dinj indep dom noColor u hu uu prof v hv hna hnu
  exact ⟨j,(hr j).2.2 v hj hnu⟩

theorem independent_required {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (dom : Dom adj d) (noColor : ¬ Colorable adj k) : Indep adj d := by
  intro i j h
  apply noColor
  apply global_coloring adj d symm irrefl tri dinj dom
  intro v hv
  by_cases hi : adj v (d i)
  · exact ⟨j,fun hj => tri (d i) (d j) v h (symm _ _ hi) (symm _ _ hj)⟩
  · exact ⟨i,hi⟩

theorem unique_exists (f : Fin 16 → Nat) (hs : sum16 f ≤ 22) (h0 : f 0 = 4)
    (hp : ∀ m, m ≠ 0 → 0 < f m) : ∃ i : Fin 4, f (single i) = 1 := by
  apply Classical.byContradiction
  intro h
  have hge : ∀ i : Fin 4, 2 ≤ f (single i) := by
    intro i
    have hpos := hp (single i) (by rcases fin4_cases i with h|h|h|h <;> subst i <;> decide)
    have hn : f (single i) ≠ 1 := fun hh => h ⟨i,hh⟩
    omega
  have h1 : 2 ≤ f 1 := hge 0
  have h2 : 2 ≤ f 2 := hge 1
  have h4 : 2 ≤ f 4 := hge 2
  have h8 : 2 ≤ f 8 := hge 3
  have h3 := hp 3 (by decide)
  have h5 := hp 5 (by decide)
  have h6 := hp 6 (by decide)
  have h7 := hp 7 (by decide)
  have h9 := hp 9 (by decide)
  have h10 := hp 10 (by decide)
  have h11 := hp 11 (by decide)
  have h12 := hp 12 (by decide)
  have h13 := hp 13 (by decide)
  have h14 := hp 14 (by decide)
  have h15 := hp 15 (by decide)
  unfold sum16 at hs
  omega

theorem trans0_spec : ∀ i : Fin 4, transposition 0 i 0 = i := by decide

-- Exact lower bound: any triangle-free finite graph with a four-vertex
-- dominating set and no four-coloring has at least 23 vertices.
theorem order_four_lower {n : Nat} (adj : Graph (Fin n)) (d : Fin 4 → Fin n)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (dom : Dom adj d) (noColor : ¬ Colorable adj 4) : 23 ≤ n := by
  apply Classical.byContradiction
  intro h
  have hn : n ≤ 22 := by omega
  have indep := independent_required adj d symm irrefl tri dinj dom noColor
  obtain ⟨i,hi⟩ := unique_exists (card adj d) (by rwa [sum_card]) (card0 adj d dinj indep dom)
    (card_pos adj d symm tri dinj indep dom noColor)
  obtain ⟨u,hu,uu⟩ := (unique_card_private adj d indep i).mp hi
  let e := transposition 0 i
  let d' := d ∘ e
  obtain ⟨di',in',do',pr⟩ := relabel adj d dinj indep dom e (trans_inj 0 i) (trans_surj 0 i)
  have e0 : e 0 = i := trans0_spec i
  exact normalized_one_impossible adj d' symm irrefl tri di' in' do' noColor hn u
    ((pr 0 u).mpr (e0.symm ▸ hu)) (fun v hv => uu v (e0 ▸ (pr 0 v).mp hv))

#print axioms residual_private
#print axioms residual_coverage
#print axioms color_three
#print axioms residual_coloring
#print axioms order_four_lower
end FinishFour67
