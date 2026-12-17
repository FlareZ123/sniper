import Frozen80

namespace Frozen80

variable {α β : Type}

-- Mapping a square preserves its two nonempty permuted halves.
theorem square_map (e : α → β) {w : List α} (hs : Square w) : Square (w.map e) := by
  obtain ⟨a,u,v,b,hn,hp,he⟩ := hs
  refine ⟨a.map e,u.map e,v.map e,b.map e,?_,hp.map e,?_⟩
  · intro hm
    exact hn (List.map_eq_nil_iff.mp hm)
  · rw [he]
    simp

theorem safe_map (e : α → β) (g : β → α) (hi : ∀ x, g (e x) = x)
    {w : List α} (hs : Safe w) : Safe (w.map e) := by
  intro h
  apply hs
  have hm := square_map g h
  simpa [List.map_map, Function.comp_def, hi] using hm

-- A smaller strategy lifts through an injection, with no surjectivity needed.
theorem survive_map (e : α → β) (g : β → α) (hi : ∀ x, g (e x) = x)
    {A : α → Prop} {B : β → Prop} (hAB : ∀ x, A x → B (e x))
    {h : Nat} {w : List α} (hs : Survive A h w) : Survive B h (w.map e) := by
  induction h generalizing w with
  | zero => exact safe_map e g hi hs
  | succ h ih =>
    refine ⟨safe_map e g hi hs.1, ?_⟩
    intro l r he
    obtain ⟨u,v,hw,hl,hr⟩ := List.map_eq_append_iff.mp he
    obtain ⟨x,hx,hc⟩ := hs.2 u v hw
    refine ⟨e x,hAB x hx,?_⟩
    simpa [List.map_append, hl, hr] using ih hc

theorem nodup_safe {w : List α} (hn : w.Nodup) : Safe w := by
  intro hs
  obtain ⟨a,u,v,b,hu,hp,he⟩ := hs
  have hnd := he ▸ hn
  have huv := (List.nodup_append.mp (List.nodup_append.mp hnd).1).2.2
  cases u with
  | nil => exact hu rfl
  | cons x xs =>
    exact huv x (by simp) x (hp.mem_iff.mp (by simp)) rfl

-- The square on two adjacent equal colors is forbidden.
theorem double_bad (x : α) : Square [x,x] := by
  exact ⟨[],[x],[x],[],by simp,List.Perm.refl _,rfl⟩

theorem safe_pair_ne {x y : α} (hs : Safe [x,y]) : x ≠ y := by
  intro e
  subst y
  exact hs (double_bad x)

def Palette (q : Nat) (x : Nat) : Prop := x < q

def swapColor (a b x : Nat) : Nat := if x=a then b else if x=b then a else x

theorem swap_left (a b : Nat) : swapColor a b a = b := by simp [swapColor]

theorem swap_right (a b : Nat) : swapColor a b b = a := by
  by_cases h : a=b
  · subst b; simp [swapColor]
  · simp [swapColor, Ne.symm h]

theorem swap_other {a b x : Nat} (ha : x ≠ a) (hb : x ≠ b) : swapColor a b x = x := by
  simp [swapColor, ha, hb]

theorem swap_invol (a b x : Nat) : swapColor a b (swapColor a b x) = x := by
  by_cases ha : x=a
  · subst x; rw [swap_left, swap_right]
  · by_cases hb : x=b
    · subst x; rw [swap_right, swap_left]
    · rw [swap_other ha hb, swap_other ha hb]

theorem swap_preserves {A : Nat → Prop} {a b : Nat} (ha : A a) (hb : A b) :
    ∀ x, A x → A (swapColor a b x) := by
  intro x hx
  by_cases he : x=a
  · subst x; simpa [swap_left] using hb
  · by_cases hf : x=b
    · subst x; simpa [swap_right] using ha
    · simpa [swap_other he hf] using hx

theorem nodup_map_inj (e : α → β) (hi : Function.Injective e) {w : List α}
    (hn : w.Nodup) : (w.map e).Nodup := by
  induction w with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih hn.2⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    exact hn.1 (hi he ▸ hy)

-- Equal-length distinct seeds are equivalent by successive palette swaps.
-- The already matched prefix p is fixed by each next swap.
theorem distinct_seed_transfer (A : Nat → Prop) (h : Nat)
    (p w v : List Nat) (hnw : (p ++ w).Nodup) (hnv : (p ++ v).Nodup)
    (hw : ∀ x ∈ p ++ w, A x) (hv : ∀ x ∈ p ++ v, A x)
    (hl : w.length = v.length) (hs : Survive A h (p ++ w)) :
    Survive A h (p ++ v) := by
  induction v generalizing p w with
  | nil =>
    have he : w = [] := List.length_eq_zero_iff.mp hl
    simpa [he] using hs
  | cons b v ih =>
    cases w with
    | nil => simp at hl
    | cons a w =>
      have ha : A a := hw a (by simp)
      have hb : A b := hv b (by simp)
      let e := swapColor a b
      have hinv : ∀ x, e (e x) = x := swap_invol a b
      have hinj : Function.Injective e := by
        intro x y he
        have he' := congrArg e he
        simpa [hinv] using he'
      have hpr : p.map e = p := by
        calc
          p.map e = p.map id := by
            apply List.map_congr_left
            intro x hx
            have hxa := (List.nodup_append.mp hnw).2.2 x hx a (by simp)
            have hxb := (List.nodup_append.mp hnv).2.2 x hx b (by simp)
            exact swap_other hxa hxb
          _ = p := by simp
      have hm : (p ++ a :: w).map e = p ++ b :: w.map e := by
        simp [List.map_append, hpr, e, swap_left]
      have hs' := survive_map e e hinv (swap_preserves ha hb) hs
      rw [hm] at hs'
      have hn' := nodup_map_inj e hinj hnw
      rw [hm] at hn'
      have hw' : ∀ x ∈ p ++ b :: w.map e, A x := by
        rw [← hm]
        intro x hx
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
        exact swap_preserves ha hb y (hw y hy)
      have hlen : (w.map e).length = v.length := by simpa using hl
      have hnext := ih (p ++ [b]) (w.map e)
        (by simpa [List.append_assoc] using hn')
        (by simpa [List.append_assoc] using hnv)
        (by simpa [List.append_assoc] using hw')
        (by simpa [List.append_assoc] using hv) hlen
        (by simpa [List.append_assoc] using hs')
      simpa [List.append_assoc] using hnext

-- Bob forces a distinct triple (or an earlier loss) in his first 3 moves.
theorem forced_triple {A : Nat → Prop} {h : Nat} (hs : Survive A (h+3) []) :
    ∃ a b c, A a ∧ A b ∧ A c ∧ [a,b,c].Nodup ∧ Survive A h [a,b,c] := by
  obtain ⟨a,ha,hs1⟩ := hs.2 [] [] rfl
  obtain ⟨c,hc,hs2⟩ := hs1.2 [a] [] rfl
  obtain ⟨b,hb,hs3⟩ := hs2.2 [a] [c] rfl
  have hac := safe_pair_ne (survive_safe hs2)
  have hab := safe_pair_ne (safe_factor (a := []) (b := [c]) (survive_safe hs3))
  have hbc := safe_pair_ne (safe_factor (a := [a]) (b := []) (survive_safe hs3))
  exact ⟨a,b,c,ha,hb,hc,by simp [hab,hac,hbc],hs3⟩

theorem all_triples {A : Nat → Prop} {h : Nat} (hs : Survive A (h+3) [])
    {a b c : Nat} (ha : A a) (hb : A b) (hc : A c) (hn : [a,b,c].Nodup) :
    Survive A h [a,b,c] := by
  obtain ⟨x,y,z,hx,hy,hz,hnd,hss⟩ := forced_triple hs
  exact distinct_seed_transfer A h [] [x,y,z] [a,b,c] hnd hn
    (by intro t ht; simp at ht; rcases ht with rfl|rfl|rfl <;> assumption)
    (by intro t ht; simp at ht; rcases ht with rfl|rfl|rfl <;> assumption) rfl hss

-- A new unused color exists whenever the word is shorter than its palette.
theorem fresh_exists {Q : Nat} {w : List Nat} (hlen : w.length < Q) :
    ∃ x, Palette Q x ∧ x ∉ w := by
  apply Classical.byContradiction
  intro hn
  have hsub : List.range Q ⊆ w := by
    intro x hx
    apply Classical.byContradiction
    intro hw
    exact hn ⟨x,List.mem_range.mp hx,hw⟩
  have hl := List.Nodup.length_le_of_subset List.nodup_range hsub
  simp at hl
  omega

theorem nodup_insert {l r : List Nat} {x : Nat}
    (hn : (l ++ r).Nodup) (hf : x ∉ l ++ r) : (l ++ x :: r).Nodup := by
  obtain ⟨hl,hr,hdis⟩ := List.nodup_append.mp hn
  rw [List.nodup_append]
  refine ⟨hl,List.nodup_cons.mpr ⟨fun h => hf (List.mem_append.mpr (Or.inr h)),hr⟩,?_⟩
  intro a ha b hb
  rcases List.mem_cons.mp hb with rfl | hb'
  · exact fun he => hf (List.mem_append.mpr (Or.inl (he ▸ ha)))
  · exact hdis a ha b hb'

-- Lift a terminal strategy on every distinct word of length N by choosing
-- a fresh color until that length is reached, regardless of Bob's gaps.
theorem fresh_prefix (Q N h n : Nat) (w : List Nat)
    (hQ : N ≤ Q) (hl : w.length+n=N) (hn : w.Nodup)
    (hw : ∀ x ∈ w, Palette Q x)
    (terminal : ∀ v : List Nat, v.length=N → v.Nodup →
      (∀ x ∈ v, Palette Q x) → Survive (Palette Q) h v) :
    Survive (Palette Q) (h+n) w := by
  induction n generalizing w with
  | zero => simpa using terminal w (by simpa using hl) hn hw
  | succ n ih =>
    refine ⟨nodup_safe hn,?_⟩
    intro l r e
    obtain ⟨x,hx,hf⟩ := fresh_exists (Q:=Q) (w:=w) (by omega)
    rw [e] at hf hn hw
    refine ⟨x,hx,ih (l++x::r) ?_ (nodup_insert hn hf) ?_⟩
    · rw [e] at hl
      simp at hl ⊢
      omega
    · intro y hy
      rcases List.mem_append.mp hy with hy | hy
      · exact hw y (List.mem_append.mpr (Or.inl hy))
      · rcases List.mem_cons.mp hy with rfl | hy
        · exact hx
        · exact hw y (List.mem_append.mpr (Or.inr hy))

-- Canonical seven-distinct seed: freeze the new color q at the median.
-- Both sides are forced-three seeds over the q-color palette.
theorem additive_four_seed (q h : Nat) (hq : 6 ≤ q)
    (hs : Survive (Palette q) (h+3) []) :
    Survive (Palette (q+1)) (h+7) [] := by
  let f : Nat → Bool := fun x => decide (q ≤ x)
  have he : ∀ x, Active f x ↔ Palette q x := by
    intro x
    simp [Active, f, Palette]
  have hl : Survive (Palette q) h [0,1,2] :=
    all_triples hs (by unfold Palette; omega) (by unfold Palette; omega)
      (by unfold Palette; omega) (by decide)
  have hr : Survive (Palette q) h [3,4,5] :=
    all_triples hs (by unfold Palette; omega) (by unfold Palette; omega)
      (by unfold Palette; omega) (by decide)
  have hla := survive_mono (fun x hx => (he x).mpr hx) hl
  have hra := survive_mono (fun x hx => (he x).mpr hx) hr
  have hfilter : (([0,1,2] : List Nat) ++ q :: [3,4,5]).filter f = [q] := by
    have h0 : ¬q ≤ 0 := by omega
    have h1 : ¬q ≤ 1 := by omega
    have h2 : ¬q ≤ 2 := by omega
    have h3 : ¬q ≤ 3 := by omega
    have h4 : ¬q ≤ 4 := by omega
    have h5 : ¬q ≤ 5 := by omega
    simp [f, h0,h1,h2,h3,h4,h5]
  have hfp : Safe ((([0,1,2] : List Nat) ++ q :: [3,4,5]).filter f) := by
    rw [hfilter]
    exact nodup_safe (by simp)
  have hj := survive_join f (x:=q) (by simp [f]) hfp hla hra
  have hseed : Survive (Palette (q+1)) h [0,1,2,q,3,4,5] :=
    survive_mono (fun x hx => by have hx' := (he x).mp hx; unfold Palette at *; omega) hj
  apply fresh_prefix (q+1) 7 h 7 [] (by omega) rfl (by simp) (by simp)
  intro v hv hnv hav
  have hnd : ([0,1,2,q,3,4,5] : List Nat).Nodup := by
    simp [List.nodup_cons]
    omega
  have hap : ∀ x ∈ ([0,1,2,q,3,4,5] : List Nat), Palette (q+1) x := by
    intro x hx
    simp [Palette] at hx ⊢
    omega
  exact distinct_seed_transfer (Palette (q+1)) h [] [0,1,2,q,3,4,5] v hnd hnv hap hav
    (by simpa using hv.symm) hseed

-- The exact game-level inequality. No assumption that the first loss exists.
theorem additive_four (q h : Nat) (hq : 6 ≤ q) (hs : Survive (Palette q) h []) :
    Survive (Palette (q+1)) (h+4) [] := by
  by_cases hh : 3 ≤ h
  · have hs' : Survive (Palette q) ((h-3)+3) [] := by
      simpa [Nat.sub_add_cancel hh] using hs
    have ht := additive_four_seed q (h-3) hq hs'
    have he : h-3+7=h+4 := by omega
    rwa [he] at ht
  · have ht := fresh_prefix (q+1) (h+4) 0 (h+4) [] (by omega)
      (by simp) (by simp) (by simp) (fun _ _ hn _ => nodup_safe hn)
    simpa using ht

theorem survive_pred {A : α → Prop} {h : Nat} {w : List α}
    (hs : Survive A (h+1) w) : Survive A h w := by
  obtain ⟨x,_,ht⟩ := hs.2 [] w (by simp)
  exact survive_factor (a:=[x]) (b:=[]) (by simpa using ht)

theorem survive_le {A : α → Prop} {m n : Nat} {w : List α} (hle : m ≤ n)
    (hs : Survive A n w) : Survive A m w := by
  induction n with
  | zero =>
    have he : m=0 := by omega
    simpa [he] using hs
  | succ n ih =>
    by_cases hm : m=n+1
    · simpa [hm] using hs
    · exact ih (by omega) (survive_pred hs)

def FirstLoss (q t : Nat) : Prop := 0 < t ∧ ¬ Survive (Palette q) t [] ∧
  ∀ s, s < t → Survive (Palette q) s []

theorem first_loss_additive_four {q t u : Nat} (hq : 6 ≤ q)
    (ht : FirstLoss q t) (hu : FirstLoss (q+1) u) : t+4 ≤ u := by
  have hs := ht.2.2 (t-1) (by have := ht.1; omega)
  have hx := additive_four q (t-1) hq hs
  apply Classical.byContradiction
  intro hn
  exact hu.2.1 (survive_le (by have := ht.1; omega) hx)

#print axioms distinct_seed_transfer
#print axioms all_triples
#print axioms fresh_prefix
#print axioms additive_four
#print axioms first_loss_additive_four
end Frozen80
