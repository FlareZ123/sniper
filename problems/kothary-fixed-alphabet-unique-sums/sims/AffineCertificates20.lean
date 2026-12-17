import Std

namespace AffineCertificates20

-- A tree of ordered choices with possible state-dependent next lists.
def routes {α σ : Type} (step : σ → α → σ) (choices : σ → List α) :
    Nat → σ → List (List α)
  | 0, _ => [[]]
  | h+1, s => (choices s).flatMap fun a => (routes step choices h (step s a)).map (a :: ·)

def words {α : Type} (P : List α) (h : Nat) : List (List α) :=
  routes (fun (_ : Unit) (_ : α) => ()) (fun _ => P) h ()

theorem words_len {α : Type} (P : List α) (h : Nat) : (words P h).length = P.length^h := by
  induction h with
  | zero => simp [words, routes]
  | succ h ih =>
    have hh : ∀ Q : List α, (Q.flatMap fun p => (words P h).map (p :: ·)).length = Q.length * (words P h).length := by
      intro Q; induction Q with
      | nil => simp
      | cons q qs iq => simp [iq, Nat.add_mul, Nat.add_comm]
    change (P.flatMap fun p => (words P h).map (p :: ·)).length = P.length^(h+1)
    rw [hh, ih, Nat.pow_succ, Nat.mul_comm]

theorem words_mem {α : Type} (P : List α) {xs : List α} {h : Nat}
    (hlen : xs.length = h) (hsub : xs ⊆ P) : xs ∈ words P h := by
  induction xs generalizing h with
  | nil => subst h; simp [words, routes]
  | cons x xs ih =>
    cases h with
    | zero => simp at hlen
    | succ h =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hlen
      change x::xs ∈ P.flatMap (fun p => (words P h).map (p :: ·))
      exact List.mem_flatMap.mpr ⟨x, hsub (by simp), List.mem_map.mpr ⟨xs, ih hlen (fun a ha => hsub (List.mem_cons_of_mem _ ha)), rfl⟩⟩

-- If every branch contributes at least q leaves, flatMap contributes at
-- least q times the number of branches. No distinctness needed for this step.
theorem flatMap_length_lower {α β : Type} (P : List α) (f : α → List β) (q : Nat)
    (h : ∀ a ∈ P, q ≤ (f a).length) : P.length * q ≤ (P.flatMap f).length := by
  induction P with
  | nil => simp
  | cons a P ih =>
    simp only [List.length_cons, List.flatMap_cons, List.length_append, Nat.add_mul, Nat.one_mul]
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    omega

-- Distinct labels at each node make the recursively generated words distinct.
theorem routes_nodup {α σ : Type} (step : σ → α → σ) (choices : σ → List α)
    (good : σ → Prop) (hn : ∀ s, good s → (choices s).Nodup)
    (hg : ∀ s, good s → ∀ a ∈ choices s, good (step s a))
    (h : Nat) {s : σ} (hs : good s) : (routes step choices h s).Nodup := by
  induction h generalizing s with
  | zero => simp [routes]
  | succ h ih =>
    simp only [routes]
    have hh : ∀ Q : List α, Q.Nodup → Q ⊆ choices s →
        (Q.flatMap fun a => (routes step choices h (step s a)).map (a :: ·)).Nodup := by
      intro Q hQ hsub
      induction Q with
      | nil => simp
      | cons a Q iq =>
        have hqa := List.nodup_cons.mp hQ
        have ha : a ∈ choices s := hsub (by simp)
        have hqs : Q ⊆ choices s := fun b hb => hsub (List.mem_cons_of_mem _ hb)
        simp only [List.flatMap_cons]
        apply List.nodup_append.mpr
        refine ⟨?_, iq hqa.2 hqs, ?_⟩
        · apply List.pairwise_map.mpr
          exact (ih (hg s hs a ha)).imp (fun hne he => hne (List.cons.inj he).2)
        · intro x hx y hy he
          obtain ⟨xs, hxs, rfl⟩ := List.mem_map.mp hx
          obtain ⟨b, hb, hby⟩ := List.mem_flatMap.mp hy
          obtain ⟨ys, hys, rfl⟩ := List.mem_map.mp hby
          have hab := (List.cons.inj he).1
          subst b
          exact hqa.1 hb
    exact hh _ (hn s hs) (fun _ ha => ha)

-- Membership records the exact length and allowed global alphabet.
theorem routes_member {α σ : Type} (step : σ → α → σ) (choices : σ → List α)
    (good : σ → Prop) (P : List α)
    (hsub : ∀ s, good s → choices s ⊆ P)
    (hg : ∀ s, good s → ∀ a ∈ choices s, good (step s a))
    (h : Nat) {s : σ} (hs : good s) {xs : List α}
    (hx : xs ∈ routes step choices h s) : xs.length = h ∧ xs ⊆ P := by
  induction h generalizing s xs with
  | zero => simp [routes] at hx; subst xs; simp
  | succ h ih =>
    simp only [routes] at hx
    obtain ⟨a, ha, hmem⟩ := List.mem_flatMap.mp hx
    obtain ⟨ys, hy, rfl⟩ := List.mem_map.mp hmem
    obtain ⟨hlen, hss⟩ := ih (hg s hs a ha) hy
    refine ⟨by simp [hlen], ?_⟩
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hb
    · exact hsub s hs ha
    · exact hss hb

theorem routes_length_lower {α σ : Type} (step : σ → α → σ) (choices : σ → List α)
    (good : σ → Prop) (q : Nat)
    (hq : ∀ s, good s → q ≤ (choices s).length)
    (hg : ∀ s, good s → ∀ a ∈ choices s, good (step s a))
    (h : Nat) {s : σ} (hs : good s) : q^h ≤ (routes step choices h s).length := by
  induction h generalizing s with
  | zero => simp [routes]
  | succ h ih =>
    simp only [routes, Nat.pow_succ]
    have h1 : (choices s).length * q^h ≤ ((choices s).flatMap fun a => (routes step choices h (step s a)).map (a :: ·)).length := by
      apply flatMap_length_lower
      intro a ha
      simpa using ih (hg s hs a ha)
    exact Nat.le_trans (by simpa [Nat.mul_comm] using Nat.mul_le_mul_right (q^h) (hq s hs)) h1

-- Every selected transition preserves good state and decreases the remaining
-- rank gap by at least one, or stays at zero. After h steps, any initial
-- gap at most h is exhausted. This includes padding after reaching target.
theorem routes_finish {α σ : Type} (step : σ → α → σ) (choices : σ → List α)
    (good : σ → Prop) (gap : σ → Nat)
    (hg : ∀ s, good s → ∀ a ∈ choices s, good (step s a))
    (hr : ∀ s, good s → ∀ a ∈ choices s, gap (step s a) ≤ gap s - 1)
    (h : Nat) {s : σ} (hs : good s) (hgap : gap s ≤ h)
    {xs : List α} (hx : xs ∈ routes step choices h s) :
    good (xs.foldl step s) ∧ gap (xs.foldl step s) = 0 := by
  induction h generalizing s xs with
  | zero => simp [routes] at hx; subst xs; exact ⟨hs, by simpa using hgap⟩
  | succ h ih =>
    simp only [routes] at hx
    obtain ⟨a, ha, hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨ys, hy, rfl⟩ := List.mem_map.mp hm
    have hb : gap (step s a) ≤ h := Nat.le_trans (hr s hs a ha) (by omega)
    simpa using ih (hg s hs a ha) hb hy

-- Packing disjoint certificate families into one finite list. The label
-- function is global: a certificate cannot describe two different targets.
theorem packing_bound {α β : Type} (P : List α) (targets : List β)
    (ht : targets.Nodup) (label : α → β) (cert : β → List α) (q : Nat)
    (hn : ∀ t ∈ targets, (cert t).Nodup)
    (hs : ∀ t ∈ targets, cert t ⊆ P)
    (hl : ∀ t ∈ targets, ∀ a ∈ cert t, label a = t)
    (hq : ∀ t ∈ targets, q ≤ (cert t).length) :
    targets.length * q ≤ P.length := by
  have hnd : (targets.flatMap cert).Nodup := by
    induction targets with
    | nil => simp
    | cons t ts ih =>
      obtain ⟨hnt, hnts⟩ := List.nodup_cons.mp ht
      simp only [List.flatMap_cons]
      apply List.nodup_append.mpr
      refine ⟨hn t (by simp), ih hnts ?_ ?_ ?_ ?_, ?_⟩
      · intro t' ht'; exact hn t' (List.mem_cons_of_mem _ ht')
      · intro t' ht'; exact hs t' (List.mem_cons_of_mem _ ht')
      · intro t' ht'; exact hl t' (List.mem_cons_of_mem _ ht')
      · intro t' ht'; exact hq t' (List.mem_cons_of_mem _ ht')
      · intro a ha b hb hab
        obtain ⟨u, hu, hbu⟩ := List.mem_flatMap.mp hb
        have ht1 := hl t (by simp) a ha
        have ht2 := hl u (List.mem_cons_of_mem _ hu) b hbu
        have htu : t = u := ht1.symm.trans ((congrArg label hab).trans ht2)
        exact hnt (htu.symm ▸ hu)
  have hsub : targets.flatMap cert ⊆ P := by
    intro a ha
    obtain ⟨t, htm, hma⟩ := List.mem_flatMap.mp ha
    exact hs t htm hma
  exact Nat.le_trans (flatMap_length_lower targets cert q hq) (hnd.length_le_of_subset hsub)

-- Main abstract affine certificate count. The actual affine partition lemma
-- supplies init, step=affine span, good=contained in target, gap=codimension,
-- and a list of >=q allowed pieces at every state. At most D^(h+1) global
-- words exist, while each target receives at least q^h distinct words.
theorem affine_certificate_bound {α σ : Type} (P : List α) (targets : List σ)
    (ht : targets.Nodup) (init : α → σ) (step : σ → α → σ)
    (h q : Nat)
    (witness : ∀ t ∈ targets, ∃ p ∈ P, ∃ choices : σ → List α,
      ∃ good : σ → Prop, ∃ gap : σ → Nat,
      good (init p) ∧ gap (init p) ≤ h ∧
      (∀ s, good s → (choices s).Nodup) ∧
      (∀ s, good s → choices s ⊆ P) ∧
      (∀ s, good s → q ≤ (choices s).length) ∧
      (∀ s, good s → ∀ a ∈ choices s, good (step s a)) ∧
      (∀ s, good s → ∀ a ∈ choices s, gap (step s a) ≤ gap s - 1) ∧
      (∀ s, good s → gap s = 0 → s = t)) :
    targets.length * q^h ≤ P.length^(h+1) := by
  classical
  by_cases hempty : targets = []
  · subst targets; simp
  let label : List α → σ := fun xs => match xs with
    | [] => targets.head hempty
    | p::xs => xs.foldl step (init p)
  have hex : ∀ t ∈ targets, ∃ cs : List (List α), cs.Nodup ∧
      cs ⊆ words P (h+1) ∧ (∀ xs ∈ cs, label xs = t) ∧ q^h ≤ cs.length := by
    intro t htm
    obtain ⟨p, hp, choices, good, gap, hg0, hr0, hn, hsub, hq, hg, hr, hfin⟩ := witness t htm
    let cs := (routes step choices h (init p)).map (p :: ·)
    refine ⟨cs, ?_, ?_, ?_, ?_⟩
    · apply List.pairwise_map.mpr
      exact (routes_nodup step choices good hn hg h hg0).imp (fun hne he => hne (List.cons.inj he).2)
    · intro xs hx
      obtain ⟨ys, hy, rfl⟩ := List.mem_map.mp hx
      obtain ⟨hlen, hss⟩ := routes_member step choices good P hsub hg h hg0 hy
      apply words_mem P (by simp [hlen])
      intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hp
      · exact hss ha
    · intro xs hx
      obtain ⟨ys, hy, rfl⟩ := List.mem_map.mp hx
      obtain ⟨hgood, hzero⟩ := routes_finish step choices good gap hg hr h hg0 hr0 hy
      exact hfin _ hgood hzero
    · simpa [cs] using routes_length_lower step choices good q hq hg h hg0
  let cert : σ → List (List α) := fun t => if ht : t ∈ targets then Classical.choose (hex t ht) else []
  have hcert : ∀ t ∈ targets, (cert t).Nodup ∧ cert t ⊆ words P (h+1) ∧
      (∀ xs ∈ cert t, label xs = t) ∧ q^h ≤ (cert t).length := by
    intro t ht
    simp only [cert, dite_eq_left ht]
    exact Classical.choose_spec (hex t ht)
  have hb := packing_bound (words P (h+1)) targets ht label cert (q^h)
    (fun t htm => (hcert t htm).1) (fun t htm => (hcert t htm).2.1)
    (fun t htm => (hcert t htm).2.2.1) (fun t htm => (hcert t htm).2.2.2)
  simpa [words_len] using hb

#print axioms affine_certificate_bound

end AffineCertificates20
