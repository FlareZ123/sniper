import Std

/- A self-contained, finite-graph formalization of the PSD moving-frontier theorem.
   No imported graph library, no native_decide, no added axioms. -/
namespace PSDWellSplit13

noncomputable section
open Classical

abbrev Pred (α : Type) := α → Prop
abbrev Sub {α : Type} (P Q : Pred α) := ∀ x, P x → Q x
abbrev Compl {α : Type} (P : Pred α) : Pred α := fun x => ¬ P x
abbrev Union {α : Type} (P Q : Pred α) : Pred α := fun x => P x ∨ Q x
abbrev Diff {α : Type} (P Q : Pred α) : Pred α := fun x => P x ∧ ¬ Q x
abbrev Sing {α : Type} (a : α) : Pred α := fun x => x = a
abbrev Disj {α : Type} (P Q : Pred α) := ∀ x, P x → Q x → False

noncomputable def count (L : List α) (P : Pred α) : Nat := by
  classical
  exact L.countP (fun x => decide (P x))

@[simp] theorem count_nil (P : Pred α) : count [] P = 0 := rfl

theorem count_cons (x : α) (L : List α) (P : Pred α) :
    count (x :: L) P = count L P + (if P x then 1 else 0) := by
  classical
  by_cases hx : P x <;> simp [count, hx]

theorem count_mono (L : List α) {P Q : Pred α} (h : Sub P Q) :
    count L P ≤ count L Q := by
  classical
  induction L with
  | nil => simp
  | cons x L ih =>
    rw [count_cons, count_cons]
    by_cases hx : P x
    · simp [hx, h x hx, ih]
    · by_cases hq : Q x <;> simp [hx, hq] <;> omega

theorem count_congr (L : List α) {P Q : Pred α} (h : ∀ x, P x ↔ Q x) :
    count L P = count L Q := by
  exact Nat.le_antisymm (count_mono L fun x => (h x).mp) (count_mono L fun x => (h x).mpr)

theorem count_disj (L : List α) {P Q : Pred α} (h : Disj P Q) :
    count L (Union P Q) = count L P + count L Q := by
  classical
  induction L with
  | nil => simp
  | cons x L ih =>
    rw [count_cons, count_cons, count_cons, ih]
    by_cases hp : P x <;> by_cases hq : Q x
    · exact False.elim (h x hp hq)
    · simp [Union, hp, hq] <;> omega
    · simp [Union, hp, hq] <;> omega
    · simp [Union, hp, hq] <;> omega

theorem count_all (L : List α) : count L (fun _ => True) = L.length := by
  classical
  induction L with
  | nil => simp
  | cons x L ih => rw [count_cons, ih]; simp

theorem count_compl (L : List α) (P : Pred α) :
    count L P + count L (Compl P) = L.length := by
  classical
  rw [← count_disj L (P := P) (Q := Compl P) (fun _ hp hnp => hnp hp)]
  rw [count_congr L (Q := fun _ => True) (by intro x; exact ⟨fun _ => trivial, fun _ => Classical.em (P x)⟩), count_all]

theorem count_sing (L : List α) (hL : L.Nodup) (x : α) :
    count L (Sing x) = (if x ∈ L then 1 else 0) := by
  classical
  induction L with
  | nil => simp
  | cons a L ih =>
    have hn := List.nodup_cons.mp hL
    rw [count_cons, ih hn.2]
    by_cases e : a = x
    · subst a
      simp [Sing, hn.1]
    · have hne : x ≠ a := Ne.symm e
      simp [Sing, e, hne]

noncomputable def card {n : Nat} (P : Pred (Fin n)) : Nat := count (List.finRange n) P

theorem card_mono {P Q : Pred (Fin n)} (h : Sub P Q) : card P ≤ card Q :=
  count_mono _ h

theorem card_congr {P Q : Pred (Fin n)} (h : ∀ x, P x ↔ Q x) : card P = card Q :=
  count_congr _ h

theorem card_disj {P Q : Pred (Fin n)} (h : Disj P Q) :
    card (Union P Q) = card P + card Q := count_disj _ h

theorem card_compl (P : Pred (Fin n)) : card P + card (Compl P) = n := by
  unfold card
  rw [count_compl, List.length_finRange]

theorem card_sing (x : Fin n) : card (Sing x) = 1 := by
  classical
  unfold card
  rw [count_sing _ (List.nodup_finRange _) x]
  simp [List.mem_finRange]

theorem card_empty {P : Pred (Fin n)} (h : ∀ x, ¬ P x) : card P = 0 := by
  classical
  unfold card count
  rw [List.countP_eq_zero]
  intro x hx
  simp [h x]

theorem card_remove {P : Pred (Fin n)} {x : Fin n} (hx : P x) :
    card (Diff P (Sing x)) + 1 = card P := by
  classical
  have he : ∀ y, Union (Diff P (Sing x)) (Sing x) y ↔ P y := by
    intro y
    simp only [Union, Diff, Sing]
    constructor
    · rintro (⟨hy, _⟩ | he)
      · exact hy
      · subst y; exact hx
    · intro hy
      by_cases e : y = x
      · exact Or.inr e
      · exact Or.inl ⟨hy, e⟩
  have hd : Disj (Diff P (Sing x)) (Sing x) := fun y hy he => hy.2 he
  rw [← card_sing x, ← card_disj hd, card_congr he]

theorem card_replace {P : Pred (Fin n)} {u v : Fin n} (hu : P u) (hv : ¬ P v) :
    card (Union (Diff P (Sing u)) (Sing v)) = card P := by
  have hd : Disj (Diff P (Sing u)) (Sing v) := by
    intro x hx he
    subst x
    exact hv hx.1
  rw [card_disj hd, card_sing, card_remove hu]

-- Reachability inside an arbitrary vertex predicate: actual finite graph walks.
inductive Reach (G : α → α → Prop) (W : Pred α) : α → α → Prop where
  | refl (a : α) : W a → Reach G W a a
  | step {a b c : α} : Reach G W a b → G b c → W c → Reach G W a c

theorem Reach.left (h : Reach G W a b) : W a := by
  induction h with
  | refl ha => exact ha
  | step _ _ _ ih => exact ih

theorem Reach.right (h : Reach G W a b) : W b := by
  cases h with
  | refl ha => exact ha
  | step _ _ hc => exact hc

theorem Reach.trans (h₁ : Reach G W a b) (h₂ : Reach G W b c) : Reach G W a c := by
  induction h₂ with
  | refl _ => exact h₁
  | step _ he hw ih => exact .step ih he hw

theorem Reach.symm (hs : ∀ a b, G a b → G b a) (h : Reach G W a b) : Reach G W b a := by
  induction h with
  | refl ha => exact .refl _ ha
  | @step b c hab he hc ih =>
    exact Reach.trans (.step (.refl c hc) (hs _ _ he) hab.right) ih

theorem Reach.mono (h : Reach G W a b) (hm : Sub W Z) : Reach G Z a b := by
  induction h with
  | refl ha => exact .refl _ (hm _ ha)
  | step _ he hw ih => exact .step ih he (hm _ hw)

abbrev Connected (G : α → α → Prop) (C : Pred α) :=
  ∀ a b, C a → C b → Reach G C a b

abbrev Cut (G : α → α → Prop) (S C : Pred α) :=
  ∀ a b, C a → G a b → C b ∨ S b

abbrev Component (G : α → α → Prop) (S : Pred α) (a : α) : Pred α :=
  Reach G (Compl S) a

abbrev Small (G : Fin n → Fin n → Prop) (S : Pred (Fin n)) (h : Nat) :=
  ∀ a, ¬ S a → card (Component G S a) ≤ h

theorem component_closed (G : α → α → Prop) (S : Pred α) (a : α) :
    Cut G S (Component G S a) := by
  classical
  intro x y hx he
  by_cases hy : S y
  · exact Or.inr hy
  · exact Or.inl (.step hx he hy)

theorem component_connected {G : α → α → Prop} (hs : ∀ a b, G a b → G b a) (S : Pred α) (a : α) :
    Connected G (Component G S a) := by
  intro x y hx hy
  -- First lift all walks rooted at a to walks inside its actual component.
  have lift : ∀ b, (h : Component G S a b) → Reach G (Component G S a) a b := by
    intro b h
    induction h with
    | refl ha => exact .refl _ (.refl _ ha)
    | step hab he hw ih => exact .step ih he (.step hab he hw)
  exact Reach.trans (Reach.symm hs (lift x hx)) (lift y hy)

theorem reach_stays {G : α → α → Prop} {S D : Pred α} {a b : α}
    (cut : Cut G S D) (ha : D a) (h : Component G S a b) : D b := by
  induction h with
  | refl _ => exact ha
  | step _ he hw ih => exact (cut _ _ ih he).resolve_right hw

-- The literal sequential PSD color-change rule.  At each step, a blue u
-- has exactly one white neighbor v within v's current white component.
abbrev ColorStep (G : α → α → Prop) (B : Pred α) (u v : α) : Prop :=
  B u ∧ ¬ B v ∧ G u v ∧ ∀ x, Component G B v x → G u x → x = v

inductive Trace (G : α → α → Prop) : Pred α → Prop where
  | done {B : Pred α} : (∀ x, B x) → Trace G B
  | step {B : Pred α} {u v : α} :
      ColorStep G B u v → Trace G (Union B (Sing v)) → Trace G B

-- If a residual component is too big, advance a fixed-cardinality frontier
-- along the PSD trace, keeping the component on the white side.
theorem heavy_search {G : Fin n → Fin n → Prop} (hs : ∀ a b, G a b → G b a)
    {B : Pred (Fin n)} (tr : Trace G B) (k h : Nat) (hh : n ≤ k + 2*h)
    (S C : Pred (Fin n)) (hS : card S = k) (hSB : Sub S B)
    (hCB : Sub C (Compl B)) (hcut : Cut G S C) (hconn : Connected G C)
    (hbig : h < card C) : ∃ T : Pred (Fin n), card T = k ∧ Small G T h := by
  classical
  induction tr generalizing S C with
  | @done B all =>
    have hz : card C = 0 := card_empty (fun x hx => hCB x hx (all x))
    omega
  | @step B u v hstep tr ih =>
    obtain ⟨huB, hvB, huv, huniq⟩ := hstep
    by_cases hvC : C v
    · have huS : S u := (hcut v u hvC (hs _ _ huv)).resolve_left (fun huC => hCB u huC huB)
      have hvS : ¬ S v := fun hv => hvB (hSB v hv)
      let T : Pred (Fin n) := Union (Diff S (Sing u)) (Sing v)
      let D : Pred (Fin n) := Diff C (Sing v)
      have hTk : card T = k := (card_replace huS hvS).trans hS
      have hTB : Sub T (Union B (Sing v)) := by
        intro x hx
        exact hx.elim (fun h => Or.inl (hSB _ h.1)) Or.inr
      have hDB : Sub D (Compl (Union B (Sing v))) := by
        intro x hx hBx
        exact hBx.elim (hCB _ hx.1) hx.2
      have hDT : Disj D T := fun x hx hTx => hDB _ hx (hTB _ hTx)
      have hDcard : card D + 1 = card C := card_remove hvC
      have hDcut : Cut G T D := by
        intro x y hx hxy
        rcases hcut x y hx.1 hxy with hy | hy
        · by_cases e : y = v
          · exact Or.inr (Or.inr e)
          · exact Or.inl ⟨hy, e⟩
        · have e : y ≠ u := by
            intro e
            subst y
            have hr : Component G B v x := (hconn v x hvC hx.1).mono hCB
            exact hx.2 (huniq x hr (hs _ _ hxy))
          exact Or.inr (Or.inl ⟨hy, e⟩)
      by_cases good : Small G T h
      · exact ⟨T, hTk, good⟩
      · have bad : ∃ x, ¬T x ∧ h < card (Component G T x) := by
          apply Classical.byContradiction
          intro hn
          apply good
          intro x hx
          apply Classical.byContradiction
          intro hn2
          exact hn ⟨x, hx, by omega⟩
        obtain ⟨x, hxT, hxlarge⟩ := bad
        let E : Pred (Fin n) := Component G T x
        change h < card E at hxlarge
        have hET : Sub E (Compl T) := fun y hy => hy.right
        have hxD : D x := by
          apply Classical.byContradiction
          intro hn
          have hED : Disj E D := by
            intro y hy hd
            exact hn (reach_stays hDcut hd (Reach.symm hs hy))
          have hbound : card (Union E D) ≤ card (Compl T) :=
            card_mono fun y hy => hy.elim (hET y) (fun hd ht => hDT y hd ht)
          rw [card_disj hED] at hbound
          have htotal := card_compl T
          omega
        have hED : Sub E D := fun y hy => reach_stays hDcut hxD hy
        exact ih T E hTk hTB (fun y hy => hDB y (hED y hy))
          (component_closed G T x) (component_connected hs T x) hxlarge
    · have hCB' : Sub C (Compl (Union B (Sing v))) := by
        intro x hx hBx
        rcases hBx with hb | he
        · exact hCB _ hx hb
        · subst x; exact hvC hx
      exact ih S C hS (fun x hx => Or.inl (hSB x hx)) hCB' hcut hconn hbig

-- All finite undirected simple graphs (in fact loops do not matter here).
-- Every PSD forcing set of size k yields an exactly k-vertex separator with
-- the residual-half rounded-up threshold used by GraphCalc.
theorem psd_frontier {G : Fin n → Fin n → Prop} (hs : ∀ a b, G a b → G b a)
    {B : Pred (Fin n)} (tr : Trace G B) :
    ∃ S : Pred (Fin n), card S = card B ∧
      Small G S ((n - card B + 1)/2) := by
  classical
  let k := card B
  let h := (n-k+1)/2
  have hc := card_compl B
  have hh : n ≤ k + 2*h := by
    dsimp [h, k]
    omega
  by_cases good : Small G B h
  · exact ⟨B, rfl, good⟩
  · have bad : ∃ x, ¬B x ∧ h < card (Component G B x) := by
      apply Classical.byContradiction
      intro hn
      apply good
      intro x hx
      apply Classical.byContradiction
      intro hn2
      exact hn ⟨x, hx, by omega⟩
    obtain ⟨x, hx, hlarge⟩ := bad
    exact heavy_search hs tr k h hh B (Component G B x) rfl (fun _ => id)
      (fun _ hy => hy.right) (component_closed G B x) (component_connected hs B x) hlarge

#print axioms count_disj
#print axioms card_replace
#print axioms component_connected
#print axioms heavy_search
#print axioms psd_frontier
end
end PSDWellSplit13
