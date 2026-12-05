import Std

/-! Combinatorial core of squarefree wedge codimension comparison.
The ambient finite type is Fin n; each edge is listed without multiplicity
in the mathematical application. We use a factorial-scaled height weight.
No scheme-theoretic or Ehrhart theorem is asserted by this file. -/
namespace WedgeDimensionsAgent51

def W : Nat → Nat → Nat
  | 0, a => a
  | d+1, a => W d a * (a+d+1)

theorem w_zero (d : Nat) : W d 0 = 0 := by
  induction d with
  | zero => rfl
  | succ d ih => simp [W, ih]

theorem w_pos (d a : Nat) (ha : 0 < a) : 0 < W d a := by
  induction d with
  | zero => exact ha
  | succ d ih => exact Nat.mul_pos ih (by omega)

theorem w_super (d a b : Nat) : W d a + W d b ≤ W d (a+b) := by
  induction d with
  | zero => exact Nat.le_refl _
  | succ d ih =>
    simp only [W]
    calc
      W d a * (a+d+1) + W d b * (b+d+1)
        ≤ W d a * (a+b+d+1) + W d b * (a+b+d+1) :=
          Nat.add_le_add (Nat.mul_le_mul_left _ (by omega)) (Nat.mul_le_mul_left _ (by omega))
      _ = (W d a + W d b) * (a+b+d+1) := (Nat.add_mul ..).symm
      _ ≤ W d (a+b) * (a+b+d+1) := Nat.mul_le_mul_right _ ih

theorem w_strict (d a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    W (d+1) a + W (d+1) b < W (d+1) (a+b) := by
  simp only [W]
  calc
    W d a * (a+d+1) + W d b * (b+d+1)
      < W d a * (a+b+d+1) + W d b * (a+b+d+1) :=
        Nat.add_lt_add_of_lt_of_le
          (Nat.mul_lt_mul_of_pos_left (by omega) (w_pos d a ha))
          (Nat.mul_le_mul_left _ (by omega))
    _ = (W d a + W d b) * (a+b+d+1) := (Nat.add_mul ..).symm
    _ ≤ W d (a+b) * (a+b+d+1) := Nat.mul_le_mul_right _ (w_super d a b)

theorem w_mono (d a b : Nat) (h : a ≤ b) : W d a ≤ W d b := by
  have t := w_super d a (b-a)
  rw [Nat.add_sub_of_le h] at t
  omega

def total {α : Type} (l : List α) (f : α → Nat) : Nat := (l.map f).sum

theorem total_le {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) : total l f ≤ total l g := by
  induction l with
  | nil => simp [total]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [total] at *
    omega

theorem total_lt {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) (y : α) (hy : y ∈ l) (hylt : f y < g y) :
    total l f < total l g := by
  induction l with
  | nil => simp at hy
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : ∀ z ∈ xs, f z ≤ g z := fun z hz => h z (by simp [hz])
    simp only [List.mem_cons] at hy
    rcases hy with heq | hm
    · subst y
      have ht := total_le xs f g htail
      simp [total] at *
      omega
    · have ht := ih htail hm
      simp [total] at *
      omega

theorem total_add {α : Type} (l : List α) (f g : α → Nat) :
    total l (fun x => f x + g x) = total l f + total l g := by
  induction l with
  | nil => simp [total]
  | cons x xs ih => simp [total] at *; omega

theorem total_scale {α : Type} (l : List α) (f : α → Nat) (k : Nat) :
    total l (fun x => k * f x) = k * total l f := by
  induction l with
  | nil => simp [total]
  | cons x xs ih => simp [total, Nat.mul_add] at *; omega

def ind {α : Type} (c : α → Bool) (x : α) : Nat := if c x then 1 else 0

def count {α : Type} (l : List α) (c : α → Bool) := total l (ind c)

def pure {α : Type} (h : Nat) (c : α → Bool) (x : α) := if c x then h else 0

def mixed {α : Type} (p q : Nat) (c e : α → Bool) (x : α) := pure p c x + pure q e x

def both {α : Type} (c e : α → Bool) (x : α) := c x && e x

def only {α : Type} (c e : α → Bool) (x : α) := c x && !(e x)

theorem pure_scale {α : Type} (h : Nat) (c : α → Bool) (x : α) :
    pure h c x = h * ind c x := by
  cases hcx : c x <;> simp [pure, ind, hcx]

theorem total_pure {α : Type} (l : List α) (h : Nat) (c : α → Bool) :
    total l (pure h c) = h * count l c := by
  have hp : pure h c = fun x => h * ind c x := funext (pure_scale h c)
  rw [hp]
  exact total_scale l (ind c) h

theorem count_split {α : Type} (l : List α) (c e : α → Bool) :
    count l c = count l (both c e) + count l (only c e) := by
  induction l with
  | nil => simp [count, total]
  | cons x xs ih =>
    cases hc : c x <;> cases he : e x <;> simp [count, total, ind, both, only, hc, he] at * <;> omega

theorem count_both_comm {α : Type} (l : List α) (c e : α → Bool) :
    count l (both c e) = count l (both e c) := by
  apply congrArg List.sum
  apply List.map_congr_left
  intro x hx
  simp [ind, both, Bool.and_comm]

theorem total_zero {α : Type} (l : List α) : total l (fun _ => 0) = 0 := by
  induction l with
  | nil => simp [total]
  | cons x xs ih => simp [total] at *; exact ih

theorem count_pos {α : Type} (l : List α) (c : α → Bool) (x : α) (hx : x ∈ l) (hc : c x = true) :
    0 < count l c := by
  have ht := total_lt l (fun _ => 0) (ind c) (by intros; omega) x hx (by simp [ind, hc])
  rw [total_zero] at ht
  exact ht

def cost {α : Type} (l : List α) (d : Nat) (a : α → Nat) := total l (fun x => W d (a x))

theorem cost_pure {α : Type} (l : List α) (d h : Nat) (c : α → Bool) :
    cost l d (pure h c) = W d h * count l c := by
  have hp : (fun x => W d (pure h c x)) = (fun x => W d h * ind c x) := by
    funext x; cases hc : c x <;> simp [pure, ind, hc, w_zero]
  simp [cost, hp, count, total_scale]

theorem mixed_cost {α : Type} (l : List α) (d p q : Nat) (c e : α → Bool) :
    cost l d (mixed p q c e) =
      W d (p+q) * count l (both c e) + W d p * count l (only c e) + W d q * count l (only e c) := by
  have hp : (fun x => W d (mixed p q c e x)) =
      (fun x => (W d (p+q) * ind (both c e) x + W d p * ind (only c e) x) + W d q * ind (only e c) x) := by
    funext x; cases hc : c x <;> cases he : e x <;> simp [mixed, pure, ind, both, only, hc, he, w_zero]
  simp [cost, hp, total_add, total_scale, count]

theorem distinct_equal_cover_cost {α : Type} (l : List α) (d p q : Nat) (c e : α → Bool)
    (hp : 0 < p) (hq : 0 < q) (heq : count l c = count l e)
    (x : α) (hx : x ∈ l) (hc : c x = true) (he : e x = false) :
    cost l (d+1) (mixed p q c e) < cost l (d+1) (pure (p+q) c) := by
  have hsc := count_split l c e
  have hse := count_split l e c
  have hbc := count_both_comm l c e
  have heo : count l (only e c) = count l (only c e) := by omega
  have hpos := count_pos l (only c e) x hx (by simp [only, hc, he])
  rw [mixed_cost, cost_pure, heo, hsc, Nat.mul_add]
  have hstrict := Nat.mul_lt_mul_of_pos_right (w_strict d p q hp hq) hpos
  rw [Nat.add_mul] at hstrict
  omega

def feasible {α : Type} (E : List (List α)) (h : Nat) (a : α → Nat) : Prop :=
    ∀ e ∈ E, h ≤ total e a

def cover {α : Type} (E : List (List α)) (c : α → Bool) : Prop :=
    ∀ e ∈ E, ∃ x ∈ e, c x = true

theorem mixed_feasible {α : Type} (E : List (List α)) (p q : Nat) (c e : α → Bool)
    (hc : cover E c) (he : cover E e) : feasible E (p+q) (mixed p q c e) := by
  intro edge hedge
  obtain ⟨x, hx, hcx⟩ := hc edge hedge
  obtain ⟨y, hy, hey⟩ := he edge hedge
  have h1 := count_pos edge c x hx hcx
  have h2 := count_pos edge e y hy hey
  change p+q ≤ total edge (fun x => pure p c x + pure q e x)
  rw [total_add, total_pure, total_pure]
  have hp : p ≤ p * count edge c := by
    calc p = p * 1 := by simp
         _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  have hq : q ≤ q * count edge e := by
    calc q = q * 1 := by simp
         _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  omega

def minimal {α : Type} (E : List (List α)) (h : Nat) (a : α → Nat) : Prop :=
    feasible E h a ∧ ∀ b : α → Nat, feasible E h b → (∀ x, b x ≤ a x) → b = a

theorem descend_minimal {n : Nat} (E : List (List (Fin n))) (h : Nat) (a : Fin n → Nat)
    (ha : feasible E h a) : ∃ b : Fin n → Nat, minimal E h b ∧ ∀ x, b x ≤ a x := by
  classical
  let l := List.finRange n
  generalize hm : total l a = m
  induction m using Nat.strongRecOn generalizing a with
  | ind m ih =>
    by_cases hmin : minimal E h a
    · exact ⟨a, hmin, fun _ => Nat.le_refl _⟩
    · have hn : ∃ b : Fin n → Nat, feasible E h b ∧ (∀ x, b x ≤ a x) ∧ b ≠ a := by
        apply Classical.byContradiction
        intro hh
        apply hmin
        refine ⟨ha, ?_⟩
        intro b hb hba
        apply Classical.byContradiction
        intro hne
        exact hh ⟨b, hb, hba, hne⟩
      obtain ⟨b, hb, hba, hne⟩ := hn
      have hdiff : ∃ x, b x < a x := by
        apply Classical.byContradiction
        intro hh
        apply hne
        funext x
        have hx := hba x
        apply Classical.byContradiction
        intro hneq
        exact hh ⟨x, by omega⟩
      obtain ⟨x, hx⟩ := hdiff
      have hlt : total l b < m := by
        rw [← hm]
        exact total_lt l b a (fun x _ => hba x) x (List.mem_finRange x) hx
      obtain ⟨c, hc, hcb⟩ := ih (total l b) hlt b hb rfl
      exact ⟨c, hc, fun x => Nat.le_trans (hcb x) (hba x)⟩

theorem cost_mono {α : Type} (l : List α) (d : Nat) (a b : α → Nat)
    (h : ∀ x, a x ≤ b x) : cost l d a ≤ cost l d b :=
  total_le l _ _ (fun x _ => w_mono d _ _ (h x))

theorem smaller_minimal_order {n : Nat} (E : List (List (Fin n))) (d p q : Nat) (c e : Fin n → Bool)
    (hp : 0 < p) (hq : 0 < q) (hc : cover E c) (he : cover E e)
    (heq : count (List.finRange n) c = count (List.finRange n) e)
    (x : Fin n) (hcx : c x = true) (hex : e x = false) :
    ∃ b : Fin n → Nat, minimal E (p+q) b ∧ (∀ v, b v ≤ p+q) ∧
      cost (List.finRange n) (d+1) b < cost (List.finRange n) (d+1) (pure (p+q) c) := by
  obtain ⟨b, hb, hbm⟩ := descend_minimal E (p+q) (mixed p q c e) (mixed_feasible E p q c e hc he)
  have hbound : ∀ v, b v ≤ p+q := by
    intro v
    have hm := hbm v
    cases hcv : c v <;> cases hev : e v <;> simp [mixed, pure, hcv, hev] at hm <;> omega
  refine ⟨b, hb, hbound, ?_⟩
  exact Nat.lt_of_le_of_lt (cost_mono _ _ _ _ hbm)
    (distinct_equal_cover_cost _ d p q c e hp hq heq x (List.mem_finRange x) hcx hex)


def minCover {α : Type} (E : List (List α)) (c : α → Bool) : Prop :=
  cover E c ∧ ∀ b : α → Bool, cover E b → (∀ x, b x = true → c x = true) → b = c

def eraseC {α : Type} [DecidableEq α] (c : α → Bool) (v x : α) : Bool :=
  if x = v then false else c x

theorem private_edge {α : Type} [DecidableEq α] (E : List (List α)) (c : α → Bool)
    (hc : minCover E c) (v : α) (hv : c v = true) :
    ∃ e ∈ E, v ∈ e ∧ ∀ x ∈ e, c x = true → x = v := by
  classical
  have hnot : ¬ cover E (eraseC c v) := by
    intro hcover
    have heq := hc.2 (eraseC c v) hcover (by
      intro x hx
      by_cases h : x = v <;> simp [eraseC, h] at hx <;> assumption)
    have he := congrFun heq v
    simp [eraseC, hv] at he
  have he : ∃ e ∈ E, ¬ ∃ x ∈ e, eraseC c v x = true := by
    apply Classical.byContradiction
    intro hh
    apply hnot
    intro e he
    apply Classical.byContradiction
    intro hn
    exact hh ⟨e, he, hn⟩
  obtain ⟨e, he, hnone⟩ := he
  have huniq : ∀ x ∈ e, c x = true → x = v := by
    intro x hx hcx
    by_cases h : x = v
    · exact h
    · exact False.elim (hnone ⟨x, hx, by simp [eraseC, h, hcx]⟩)
  obtain ⟨x, hx, hcx⟩ := hc.1 e he
  have hxe := huniq x hx hcx
  exact ⟨e, he, hxe ▸ hx, huniq⟩

theorem count_zero_of_false {α : Type} (l : List α) (c : α → Bool)
    (h : ∀ x ∈ l, c x = false) : count l c = 0 := by
  unfold count
  have he : l.map (ind c) = l.map (fun _ => 0) := by
    apply List.map_congr_left
    intro x hx
    simp [ind, h x hx]
  unfold total
  rw [he]
  exact total_zero l

theorem count_single {α : Type} (l : List α) (c : α → Bool) (v : α)
    (hn : l.Nodup) (hv : v ∈ l) (hc : c v = true)
    (huniq : ∀ x ∈ l, c x = true → x = v) : count l c = 1 := by
  induction l with
  | nil => simp at hv
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hv with h | h
    · subst x
      have ht : ∀ y ∈ xs, c y = false := by
        intro y hy
        apply Bool.eq_false_iff.mpr
        intro hyc
        have he := huniq y (by simp [hy]) hyc
        exact hnd.1 (he ▸ hy)
      have hz := count_zero_of_false xs c ht
      simp [count, total, ind, hc] at *
      exact hz
    · have hxc : c x = false := by
        apply Bool.eq_false_iff.mpr
        intro hcx
        have he := huniq x (by simp) hcx
        exact hnd.1 (he ▸ h)
      have ht := ih hnd.2 h (fun y hy => huniq y (by simp [hy]))
      simp [count, total, ind, hxc] at *
      exact ht

theorem pure_feasible {α : Type} (E : List (List α)) (h : Nat) (c : α → Bool)
    (hc : cover E c) : feasible E h (pure h c) := by
  intro e he
  obtain ⟨x, hx, hcx⟩ := hc e he
  have hpos := count_pos e c x hx hcx
  rw [total_pure]
  calc h = h * 1 := by simp
       _ ≤ _ := Nat.mul_le_mul_left _ (by omega)

theorem pure_minimal {α : Type} [DecidableEq α] (E : List (List α)) (h : Nat) (c : α → Bool)
    (hn : ∀ e ∈ E, e.Nodup) (hc : minCover E c) : minimal E h (pure h c) := by
  refine ⟨pure_feasible E h c hc.1, ?_⟩
  intro b hb hba
  funext v
  have hv := hba v
  by_cases hcv : c v = true
  · obtain ⟨e, he, hve, huniq⟩ := private_edge E c hc v hcv
    have hone := count_single e c v (hn e he) hve hcv huniq
    have htot : total e (pure h c) = h := by rw [total_pure, hone, Nat.mul_one]
    have hfeas := hb e he
    apply Classical.byContradiction
    intro hneq
    have hlt : b v < pure h c v := Nat.lt_of_le_of_ne hv hneq
    have ht := total_lt e b (pure h c) (fun x _ => hba x) v hve hlt
    omega
  · have hc0 := Bool.eq_false_iff.mpr hcv
    simp [pure, hc0] at *
    omega

theorem two_covers_nonpure {n : Nat} (E : List (List (Fin n))) (d p q : Nat)
    (c e : Fin n → Bool) (hp : 0 < p) (hq : 0 < q)
    (hn : ∀ f ∈ E, f.Nodup) (hc : minCover E c) (he : minCover E e) (hce : c ≠ e) :
    ∃ a b : Fin n → Nat, minimal E (p+q) a ∧ minimal E (p+q) b ∧
      (∀ v, a v ≤ p+q) ∧ (∀ v, b v ≤ p+q) ∧
      cost (List.finRange n) (d+1) a ≠ cost (List.finRange n) (d+1) b := by
  have bound : ∀ (f : Fin n → Bool) v, pure (p+q) f v ≤ p+q := by
    intro f v
    cases hv : f v <;> simp [pure, hv]
  have hmc := pure_minimal E (p+q) c hn hc
  have hme := pure_minimal E (p+q) e hn he
  by_cases heq : count (List.finRange n) c = count (List.finRange n) e
  · have hx : ∃ x, c x = true ∧ e x = false := by
      apply Classical.byContradiction
      intro hh
      apply hce
      exact he.2 c hc.1 (by
        intro v hv
        cases hve : e v
        · exact False.elim (hh ⟨v, hv, hve⟩)
        · rfl)
    obtain ⟨x, hcx, hex⟩ := hx
    obtain ⟨b, hb, hbound, hlt⟩ := smaller_minimal_order E d p q c e hp hq hc.1 he.1 heq x hcx hex
    exact ⟨b, pure (p+q) c, hb, hmc, hbound, bound c, Nat.ne_of_lt hlt⟩
  · refine ⟨pure (p+q) c, pure (p+q) e, hmc, hme, bound c, bound e, ?_⟩
    rw [cost_pure, cost_pure]
    have hpos := w_pos (d+1) (p+q) (by omega)
    intro hmul
    cases Nat.lt_or_gt_of_ne heq with
    | inl hlt => have ht := Nat.mul_lt_mul_of_pos_left hlt hpos; omega
    | inr hgt => have ht := Nat.mul_lt_mul_of_pos_left hgt hpos; omega

#print axioms two_covers_nonpure
#print axioms w_strict
#print axioms mixed_feasible
#print axioms smaller_minimal_order
end WedgeDimensionsAgent51
