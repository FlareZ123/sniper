import Std

namespace RelativeQuotients115
abbrev Mon (n : Nat) := Fin n → Nat

def leM {n : Nat} (a b : Mon n) : Prop := ∀ j, a j ≤ b j

def quo {n : Nat} (a b : Mon n) : Mon n := fun j => a j - b j

def unit {n : Nat} (i : Fin n) : Mon n := fun j => if j = i then 1 else 0

def shift {n : Nat} (a : Mon n) (i : Fin n) : Mon n := fun j => a j + unit i j

def deg {n : Nat} (a : Mon n) : Nat := ((List.finRange n).map a).sum

def appendOK {n : Nat} (P : Mon n → Prop) (b : Mon n) : Prop :=
  ∀ a, P a → ∃ c, P c ∧ ∃ i, quo c b = unit i ∧ leM (unit i) (quo a b)

def shadow {n : Nat} (P : Mon n → Prop) (b : Mon n) : Prop :=
  ∃ a, P a ∧ ∃ i, b = shift a i

def earlier {n : Nat} (P : Mon n → Prop) (b : Mon n) (S : Fin n → Prop) (v : Mon n) : Prop :=
  shadow P v ∨ ∃ i, S i ∧ v = shift b i

private theorem sum_add {α : Type} (xs : List α) (a b : α → Nat) :
    (xs.map (fun x => a x + b x)).sum = (xs.map a).sum + (xs.map b).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem sum_zero {α : Type} (xs : List α) (a : α → Nat) (h : (xs.map a).sum = 0) :
    ∀ x ∈ xs, a x = 0 := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    simp only [List.map_cons, List.sum_cons] at h
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · subst x; omega
    · exact ih (by omega) x hm

private theorem sum_one {α : Type} [DecidableEq α] (xs : List α) (a : α → Nat)
    (hn : xs.Nodup) (h : (xs.map a).sum = 1) :
    ∃ i ∈ xs, ∀ j ∈ xs, a j = (if j = i then 1 else 0) := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.map_cons, List.sum_cons] at h
    have hnd := List.nodup_cons.mp hn
    by_cases hy : a y = 0
    · obtain ⟨i, hi, hh⟩ := ih hnd.2 (by omega)
      refine ⟨i, List.mem_cons_of_mem _ hi, ?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with he | hm
      · subst j
        have hne : y ≠ i := by intro e; subst i; exact hnd.1 hi
        simp [hy, hne]
      · exact hh j hm
    · have hy' : a y = 1 := by omega
      have hz := sum_zero ys a (by omega)
      refine ⟨y, List.mem_cons_self, ?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with he | hm
      · subst j; simp [hy']
      · have hne : j ≠ y := by intro e; subst j; exact hnd.1 hm
        simp [hne, hz j hm]

private theorem sum_delta {n : Nat} (xs : List (Fin n)) (i : Fin n) (hn : xs.Nodup) :
    (xs.map (unit i)).sum = (if i ∈ xs then 1 else 0) := by
  induction xs with
  | nil => simp
  | cons j js ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases e : j = i
    · subst j
      simp [unit, hnd.1]
      have hh := ih hnd.2
      simpa [hnd.1] using hh
    · have e' : i ≠ j := Ne.symm e
      simp [unit, e, e', ih hnd.2]

-- A degree-one divisibility gap is exactly one variable multiplication.
theorem one_step {n : Nat} {a b : Mon n} (h : leM a b) (hd : deg b = deg a + 1) :
    ∃ i, b = shift a i := by
  have he : b = fun j => a j + (b j - a j) := by
    funext j; have hj := h j; omega
  have hsum : ((List.finRange n).map (fun j => b j - a j)).sum = 1 := by
    have hadd := sum_add (List.finRange n) a (fun j => b j - a j)
    have hm : (List.finRange n).map b = (List.finRange n).map (fun j => a j + (b j - a j)) := by
      exact congrArg (List.map · (List.finRange n)) he
    unfold deg at hd
    rw [hm, hadd] at hd
    omega
  obtain ⟨i, _, hi⟩ := sum_one (List.finRange n) (fun j => b j - a j) (List.nodup_finRange n) hsum
  refine ⟨i, ?_⟩
  funext j
  have hh := hi j (List.mem_finRange j)
  have hj := h j
  unfold shift unit
  omega

theorem degree_shift {n : Nat} (a : Mon n) (i : Fin n) : deg (shift a i) = deg a + 1 := by
  unfold deg shift
  rw [sum_add]
  rw [sum_delta _ _ (List.nodup_finRange n)]
  simp [List.mem_finRange]

theorem cancel_shift {n : Nat} (a b : Mon n) (i : Fin n) :
    quo (shift a i) (shift b i) = quo a b := by
  funext j; unfold quo shift; omega

theorem same_block {n : Nat} (a : Mon n) (i j : Fin n) (hne : i ≠ j) :
    quo (shift a i) (shift a j) = unit i := by
  funext r
  unfold quo shift unit
  by_cases e : r = i <;> by_cases f : r = j
  · exact False.elim (hne (e.symm.trans f))
  · subst r; simp [hne]
  · subst r; simp [Ne.symm hne]
  · simp [e, f]

-- Universal shadow transfer, including repeated factors and arbitrary n.
theorem shadow_append {n : Nat} (P : Mon n → Prop) (b : Mon n) (S : Fin n → Prop) (l : Fin n)
    (hL : appendOK P b) (hdeg : ∀ a, P a → deg a = deg b)
    (he : ¬ shadow P (shift b l)) (hl : ¬ S l) :
    appendOK (earlier P b S) (shift b l) := by
  intro v hv
  rcases hv with ⟨a, ha, k, hk⟩ | ⟨k, hk, hv⟩
  · obtain ⟨c, hc, s, hq, hdiv⟩ := hL a ha
    have hs : s ≠ l := by
      intro e; subst s
      have hle : leM c (shift b l) := by
        intro j
        have hh := congrFun hq j
        unfold quo unit at hh
        unfold shift unit
        by_cases e : j = l <;> simp [e] at hh ⊢ <;> omega
      have hds : deg (shift b l) = deg c + 1 := by rw [degree_shift, hdeg c hc]
      obtain ⟨i, hi⟩ := one_step hle hds
      exact he ⟨c, hc, i, hi⟩
    refine ⟨shift c l, Or.inl ⟨c, hc, l, rfl⟩, s, ?_, ?_⟩
    · rw [cancel_shift, hq]
    · subst v
      intro j
      have hj := hdiv j
      unfold quo unit at hj
      unfold quo shift unit
      by_cases e : j = s
      · subst j
        simp [hs] at hj ⊢
        omega
      · simp [e]
  · have hne : k ≠ l := by intro h; subst k; exact hl hk
    refine ⟨v, Or.inr ⟨k, hk, hv⟩, k, ?_, ?_⟩
    · rw [hv, same_block b k l hne]
    · rw [hv, same_block b k l hne]; intro j; exact Nat.le_refl _

-- Coordinatewise inequality used to move an adjacent lower-degree generator left.
theorem swap_transfer {n : Nat} (t u v : Mon n) (i : Fin n)
    (h : quo t u = unit i) (hiv : leM (unit i) (quo v u)) :
    leM (quo t v) (quo u v) := by
  intro j
  have hj := congrFun h j
  have h2 := hiv j
  unfold quo unit at hj h2
  unfold quo
  by_cases e : j = i
  · subst j; simp at hj h2; omega
  · simp [e] at hj h2; omega

-- The degree gap ensures a higher-degree monomial cannot be a variable witness
-- against a lower-degree incomparable monomial.
theorem no_high_witness {n : Nat} (a b : Mon n) (i : Fin n)
    (hd : deg b < deg a) (hn : ¬ leM b a) : quo a b ≠ unit i := by
  intro h
  have hle : leM a (shift b i) := by
    intro j
    have hj := congrFun h j
    unfold quo unit at hj
    unfold shift unit
    omega
  have hsum : (List.finRange n).map (shift b i) = (List.finRange n).map (fun j => a j + (shift b i j - a j)) := by
    apply List.map_congr_left
    intro j _
    have hj := hle j
    omega
  have hg := congrArg List.sum hsum
  rw [sum_add] at hg
  change deg (shift b i) = deg a + _ at hg
  rw [degree_shift] at hg
  have hz : ((List.finRange n).map (fun j => shift b i j - a j)).sum = 0 := by omega
  apply hn
  intro j
  have hj := sum_zero _ _ hz j (List.mem_finRange j)
  have hh := hle j
  unfold shift at hj hh
  omega

-- Both admissible append tests survive a genuine degree inversion swap.
def insertM {n : Nat} (P : Mon n → Prop) (a : Mon n) (b : Mon n) : Prop := P b ∨ b = a

theorem swap_pair {n : Nat} (P : Mon n → Prop) (u v : Mon n)
    (hd : deg u < deg v) (hn : ¬ leM u v)
    (hv : appendOK P v) (hu : appendOK (insertM P v) u) :
    appendOK P u ∧ appendOK (insertM P u) v := by
  have base : ∀ a, insertM P v a → ∃ c, P c ∧ ∃ i,
      quo c u = unit i ∧ leM (unit i) (quo a u) := by
    intro a ha
    obtain ⟨c, hc, i, hq, hl⟩ := hu a ha
    have hc' : P c := by
      rcases hc with h | h
      · exact h
      · subst c; exact False.elim (no_high_witness v u i hd hn hq)
    exact ⟨c, hc', i, hq, hl⟩
  constructor
  · intro a ha
    exact base a (Or.inl ha)
  · intro a ha
    rcases ha with ha | ha
    · obtain ⟨c, hc, i, hq, hl⟩ := hv a ha
      exact ⟨c, Or.inl hc, i, hq, hl⟩
    · subst a
      obtain ⟨t, ht, i, hq, hl⟩ := base v (Or.inr rfl)
      obtain ⟨c, hc, j, hq', hl'⟩ := hv t ht
      have hx := swap_transfer t u v i hq hl
      refine ⟨c, Or.inl hc, j, hq', ?_⟩
      intro r
      exact Nat.le_trans (hl' r) (hx r)

#print axioms one_step
#print axioms degree_shift
#print axioms cancel_shift
#print axioms same_block
#print axioms shadow_append
#print axioms swap_transfer
#print axioms no_high_witness
#print axioms swap_pair
end RelativeQuotients115
