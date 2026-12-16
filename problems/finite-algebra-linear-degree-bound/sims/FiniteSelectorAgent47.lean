import Std

/-! Agent 47: finite deterministic averaging and product-annihilator core.

For each target block a, a finite family of low-cost operators is identity on a.
Every live vector in another block is killed by at least 1/Q of the operators.
This file establishes the selector-length bound independently of any probability
calculus, with actual finite lists and Boolean predicates. The algebraic pair
surjectivity and local cardinality facts are analytic hypotheses of this core.
-/
namespace FiniteSelectorAgent47

universe u v
variable {E : Type u} {P : Type v}

def tally (xs : List P) (r : P → Bool) : Nat := xs.countP r

theorem tally_cons (x : P) (xs : List P) (r : P → Bool) :
    tally (x :: xs) r = (if r x then 1 else 0) + tally xs r := by
  cases h : r x <;> simp [tally, h, Nat.add_comm]

theorem tally_complement (xs : List P) (r : P → Bool) :
    tally xs r + tally xs (fun x => !r x) = xs.length := by
  induction xs with
  | nil => simp [tally]
  | cons x xs ih =>
    rw [tally_cons, tally_cons, List.length_cons]
    cases h : r x <;> simp_all <;> omega

theorem sum_map_add_nat (xs : List P) (f g : P → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_map_mul_nat (xs : List P) (f : P → Nat) (Q : Nat) :
    (xs.map (fun x => Q * f x)).sum = Q * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sum_map_ge_const (xs : List P) (f : P → Nat) (c : Nat)
    (h : ∀ x ∈ xs, c ≤ f x) : xs.length * c ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem sum_map_lt_const (xs : List P) (f : P → Nat) (c : Nat)
    (hne : xs ≠ []) (h : ∀ x ∈ xs, f x < c) : (xs.map f).sum < xs.length * c := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    have hx := h x (by simp)
    cases xs with
    | nil => simpa using hx
    | cons y ys =>
      have ht := ih (by simp) (fun z hz => h z (by simp [hz]))
      simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul] at *
      omega

theorem sum_indicator (xs : List P) (r : P → Bool) :
    (xs.map (fun x => if r x then 1 else 0)).sum = tally xs r := by
  induction xs with
  | nil => simp [tally]
  | cons x xs ih => simp [tally_cons, ih]

theorem double_count (es : List E) (xs : List P) (r : E → P → Bool) :
    (es.map (fun e => tally xs (r e))).sum =
      (xs.map (fun x => tally es (fun e => r e x))).sum := by
  induction es with
  | nil =>
    induction xs with
    | nil => simp
    | cons x xs ih => simpa [tally] using ih
  | cons e es ih =>
    simp only [List.map_cons, List.sum_cons, tally_cons]
    rw [sum_map_add_nat]
    rw [← ih]
    rw [sum_indicator xs (r e)]

/-- Finite averaging: if every point is killed by at least a 1/Q fraction
of the enumerated selectors, one selector kills that fraction of all points. -/
theorem finite_selector_averaging (Q : Nat) (es : List E) (xs : List P)
    (r : E → P → Bool) (hne : es ≠ [])
    (hk : ∀ x ∈ xs, es.length ≤ Q * tally es (fun e => r e x)) :
    ∃ e ∈ es, xs.length ≤ Q * tally xs (r e) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hlt : ∀ e ∈ es, Q * tally xs (r e) < xs.length := by
    intro e he
    by_cases h : xs.length ≤ Q * tally xs (r e)
    · exact False.elim (hn ⟨e, he, h⟩)
    · omega
  have hlow := sum_map_ge_const xs (fun x => Q * tally es (fun e => r e x)) es.length hk
  have hhigh := sum_map_lt_const es (fun e => Q * tally xs (r e)) xs.length hne hlt
  rw [sum_map_mul_nat] at hlow hhigh
  rw [double_count es xs r] at hhigh
  rw [Nat.mul_comm xs.length es.length] at hlow
  omega

/-- Apply an operator, discarding states which have reached zero. -/
def advance (act : E → P → P) (alive : P → Bool) (e : E) (xs : List P) : List P :=
    (xs.map (act e)).filter alive

def run (act : E → P → P) (alive : P → Bool) (es : List E) (xs : List P) : List P :=
  match es with
  | [] => xs
  | e :: tail => run act alive tail (advance act alive e xs)

def eval (act : E → P → P) (es : List E) (x : P) : P :=
  match es with
  | [] => x
  | e :: tail => eval act tail (act e x)

theorem advance_alive (act : E → P → P) (alive : P → Bool) (e : E) (xs : List P) :
    ∀ x ∈ advance act alive e xs, alive x = true := by
  intro x hx
  exact (List.mem_filter.mp hx).2

theorem advance_card (act : E → P → P) (alive : P → Bool) (e : E) (xs : List P) :
    (advance act alive e xs).length = tally xs (fun x => alive (act e x)) := by
  simp [advance, tally, List.countP_eq_length_filter, List.filter_map, Function.comp_def]

theorem run_append (act : E → P → P) (alive : P → Bool) (es fs : List E) (xs : List P) :
    run act alive (es ++ fs) xs = run act alive fs (run act alive es xs) := by
  induction es generalizing xs with
  | nil => rfl
  | cons e es ih => simp [run, ih]

theorem run_alive (act : E → P → P) (alive : P → Bool) (es : List E) (xs : List P)
    (ha : ∀ x ∈ xs, alive x = true) : ∀ x ∈ run act alive es xs, alive x = true := by
  induction es generalizing xs with
  | nil => exact ha
  | cons e es ih => exact ih _ (advance_alive act alive e xs)

theorem exists_advance_contraction (Q : Nat) (es : List E) (xs : List P)
    (act : E → P → P) (alive : P → Bool) (hne : es ≠ [])
    (ha : ∀ x ∈ xs, alive x = true)
    (hk : ∀ x, alive x = true → es.length ≤ Q * tally es (fun e => !(alive (act e x)))) :
    ∃ e ∈ es, (advance act alive e xs).length ≤ xs.length ∧
       Q * (advance act alive e xs).length + xs.length ≤ Q * xs.length := by
  obtain ⟨e, he, hkill⟩ := finite_selector_averaging Q es xs (fun e x => !(alive (act e x))) hne
    (fun x hx => hk x (ha x hx))
  refine ⟨e, he, ?_, ?_⟩
  · rw [advance_card]; exact List.countP_le_length
  · have hc := tally_complement xs (fun x => alive (act e x))
    have hmul := congrArg (fun z => Q * z) hc
    simp only [Nat.mul_add] at hmul
    rw [advance_card]
    omega

/-- Accumulated shrinkage: after k selections the final number of survivors
satisfies (Q+k)*final ≤ Q*initial, with no division or real arithmetic. -/
theorem exists_run_contraction (Q k : Nat) (es : List E) (xs : List P)
    (act : E → P → P) (alive : P → Bool) (hne : es ≠ [])
    (ha : ∀ x ∈ xs, alive x = true)
    (hk : ∀ x, alive x = true → es.length ≤ Q * tally es (fun e => !(alive (act e x)))) :
    ∃ fs : List E, fs.length = k ∧ (∀ e ∈ fs, e ∈ es) ∧
      (run act alive fs xs).length ≤ xs.length ∧
      Q * (run act alive fs xs).length + k * (run act alive fs xs).length ≤ Q * xs.length := by
  induction k generalizing xs with
  | zero => exact ⟨[], rfl, by simp, Nat.le_refl _, by simp [run]⟩
  | succ k ih =>
    obtain ⟨e, he, hle, hstep⟩ := exists_advance_contraction Q es xs act alive hne ha hk
    let ys := advance act alive e xs
    obtain ⟨fs, hlen, hmem, hle', htotal⟩ := ih ys (advance_alive act alive e xs)
    refine ⟨e :: fs, by simp [hlen], ?_, ?_, ?_⟩
    · intro f hf
      simp only [List.mem_cons] at hf
      rcases hf with rfl | hf
      · exact he
      · exact hmem f hf
    · exact Nat.le_trans hle' hle
    · change Q * (run act alive fs ys).length + (k+1) * (run act alive fs ys).length ≤ Q * xs.length
      rw [Nat.add_mul, Nat.one_mul]
      change ys.length ≤ xs.length at hle
      change Q * ys.length + xs.length ≤ Q * xs.length at hstep
      omega

/-- Q greedy choices reduce the live list by at least half. -/
theorem exists_half (Q : Nat) (hQ : 0 < Q) (es : List E) (xs : List P)
    (act : E → P → P) (alive : P → Bool) (hne : es ≠ [])
    (ha : ∀ x ∈ xs, alive x = true)
    (hk : ∀ x, alive x = true → es.length ≤ Q * tally es (fun e => !(alive (act e x)))) :
    ∃ fs : List E, fs.length = Q ∧ (∀ e ∈ fs, e ∈ es) ∧ 2 * (run act alive fs xs).length ≤ xs.length := by
  obtain ⟨fs, hl, hm, _, hc⟩ := exists_run_contraction Q Q es xs act alive hne ha hk
  refine ⟨fs, hl, hm, Nat.le_of_mul_le_mul_left ?_ hQ⟩
  simpa [Nat.two_mul, Nat.mul_add] using hc

/-- A word of Q*t selectors leaves at most a 2^-t fraction of the states. -/
theorem exists_halving_word (Q t : Nat) (hQ : 0 < Q) (es : List E) (xs : List P)
    (act : E → P → P) (alive : P → Bool) (hne : es ≠ [])
    (ha : ∀ x ∈ xs, alive x = true)
    (hk : ∀ x, alive x = true → es.length ≤ Q * tally es (fun e => !(alive (act e x)))) :
    ∃ fs : List E, fs.length = Q*t ∧ (∀ e ∈ fs, e ∈ es) ∧
       2^t * (run act alive fs xs).length ≤ xs.length := by
  induction t generalizing xs with
  | zero => exact ⟨[], by simp, by simp, by simp [run]⟩
  | succ t ih =>
    obtain ⟨first, hl, hm, hhalf⟩ := exists_half Q hQ es xs act alive hne ha hk
    let ys := run act alive first xs
    obtain ⟨tail, ht, hmt, hbound⟩ := ih ys (run_alive act alive first xs ha)
    refine ⟨first ++ tail, ?_, ?_, ?_⟩
    · simp [hl, ht, Nat.mul_succ, Nat.add_comm]
    · intro e he
      rcases List.mem_append.mp he with he | he
      · exact hm e he
      · exact hmt e he
    · rw [run_append, Nat.pow_succ]
      change 2^t * 2 * (run act alive tail ys).length ≤ xs.length
      rw [Nat.mul_comm (2^t) 2, Nat.mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_left 2 hbound) hhalf

/-- Survival in the actual operator word implies membership of its final
value in the live list, provided the dead states are absorbing. -/
theorem eval_alive_mem (act : E → P → P) (alive : P → Bool) (es : List E) (xs : List P)
    (habs : ∀ e x, alive x = false → alive (act e x) = false)
    (x : P) (hx : x ∈ xs) (hl : alive (eval act es x) = true) :
    eval act es x ∈ run act alive es xs := by
  have dead : ∀ (fs : List E) y, alive y = false → alive (eval act fs y) = false := by
    intro fs
    induction fs with
    | nil => intro y hy; exact hy
    | cons e fs ih => intro y hy; exact ih _ (habs e y hy)
  induction es generalizing xs x with
  | nil => exact hx
  | cons e es ih =>
    have hy : alive (act e x) = true := by
      cases h : alive (act e x)
      · have hd := dead es (act e x) h
        change alive (eval act es (act e x)) = true at hl
        simp [hd] at hl
      · rfl
    have hmem : act e x ∈ advance act alive e xs := by
      exact List.mem_filter.mpr ⟨List.mem_map.mpr ⟨x, hx, rfl⟩, hy⟩
    exact ih _ _ hmem hl

/-- Main finite selector lemma: if the initial number of nonzero states is
less than 2^t, Q*t low-cost operators suffice to kill every state. -/
theorem finite_product_annihilator (Q t : Nat) (hQ : 0 < Q) (es : List E) (xs : List P)
    (act : E → P → P) (alive : P → Bool) (hne : es ≠ [])
    (ha : ∀ x ∈ xs, alive x = true)
    (habs : ∀ e x, alive x = false → alive (act e x) = false)
    (hk : ∀ x, alive x = true → es.length ≤ Q * tally es (fun e => !(alive (act e x))))
    (hsize : xs.length < 2^t) :
    ∃ fs : List E, fs.length = Q*t ∧ (∀ e ∈ fs, e ∈ es) ∧
       ∀ x ∈ xs, alive (eval act fs x) = false := by
  obtain ⟨fs, hl, hm, hb⟩ := exists_halving_word Q t hQ es xs act alive hne ha hk
  have hz : (run act alive fs xs).length = 0 := by
    apply Classical.byContradiction
    intro hn
    have hp : 0 < (run act alive fs xs).length := by omega
    have he := Nat.le_mul_of_pos_left (2^t) hp
    rw [Nat.mul_comm] at he
    omega
  have hnil := List.length_eq_zero_iff.mp hz
  refine ⟨fs, hl, hm, ?_⟩
  intro x hx
  cases h : alive (eval act fs x)
  · rfl
  · have hmem := eval_alive_mem act alive fs xs habs x hx h
    rw [hnil] at hmem
    simp at hmem

/- The labelled-block statement uses a different carrier for each local
ideal. The target block is kept separately: every enumerated selector is
already its identity. -/
universe w z
variable {J : Type w} {T : Type z}

def blockAct {V : J → Type v} (act : E → (j : J) → V j → V j)
    (e : E) (x : Sigma V) : Sigma V := ⟨x.1, act e x.1 x.2⟩

def blockAlive {V : J → Type v} [∀ j, DecidableEq (V j)]
    (zero : (j : J) → V j) (x : Sigma V) : Bool := decide (x.2 ≠ zero x.1)

def blockEval {V : J → Type v} (act : E → (j : J) → V j → V j)
    (fs : List E) (j : J) (x : V j) : V j :=
  eval (fun e v => act e j v) fs x

theorem eval_blockAct {V : J → Type v} (act : E → (j : J) → V j → V j)
    (fs : List E) (j : J) (x : V j) :
    eval (blockAct act) fs ⟨j,x⟩ = ⟨j,blockEval act fs j x⟩ := by
  induction fs generalizing x with
  | nil => rfl
  | cons e fs ih => exact ih _

theorem eval_identity_on_target (act : E → T → T) (fs es : List E)
    (hm : ∀ e ∈ fs, e ∈ es) (hid : ∀ e ∈ es, ∀ x, act e x = x) (x : T) :
    eval act fs x = x := by
  induction fs generalizing x with
  | nil => rfl
  | cons e fs ih =>
    change eval act fs (act e x) = x
    rw [hid e (hm e (by simp)) x]
    exact ih (fun f hf => hm f (by simp [hf])) x

/-- A selector word acting as zero on every competing block and as identity
on a separate target block. The kill-fraction hypothesis is supplied in the
manuscript by affine surjectivity and local irreducibility. -/
theorem finite_block_selector {V : J → Type v} [∀ j, DecidableEq (V j)]
    (Q t : Nat) (hQ : 0 < Q) (es : List E) (xs : List (Sigma V))
    (zero : (j : J) → V j) (act : E → (j : J) → V j → V j)
    (targetAct : E → T → T) (hne : es ≠ [])
    (hid : ∀ e ∈ es, ∀ x, targetAct e x = x)
    (hzero : ∀ e j, act e j (zero j) = zero j)
    (hxs : ∀ x ∈ xs, x.2 ≠ zero x.1)
    (hcover : ∀ j (x : V j), x ≠ zero j → (⟨j,x⟩ : Sigma V) ∈ xs)
    (hk : ∀ j (x : V j), x ≠ zero j →
       es.length ≤ Q * tally es (fun e => decide (act e j x = zero j)))
    (hsize : xs.length < 2^t) :
    ∃ fs : List E, fs.length = Q*t ∧ (∀ e ∈ fs, e ∈ es) ∧
       (∀ x, eval targetAct fs x = x) ∧
       ∀ j (x : V j), blockEval act fs j x = zero j := by
  have ha : ∀ x ∈ xs, blockAlive zero x = true := by
    intro x hx
    simpa [blockAlive] using hxs x hx
  have habs : ∀ e x, blockAlive zero x = false → blockAlive zero (blockAct act e x) = false := by
    intro e x hx
    have hz : x.2 = zero x.1 := by simpa [blockAlive] using hx
    simp [blockAlive, blockAct, hz, hzero]
  have hkill : ∀ x, blockAlive zero x = true →
      es.length ≤ Q * tally es (fun e => !(blockAlive zero (blockAct act e x))) := by
    intro x hx
    have hne' : x.2 ≠ zero x.1 := by simpa [blockAlive] using hx
    have hfun : (fun e => !(blockAlive zero (blockAct act e x))) =
        (fun e => decide (act e x.1 x.2 = zero x.1)) := by
      funext e
      by_cases h : act e x.1 x.2 = zero x.1 <;> simp [blockAlive, blockAct, h]
    rw [hfun]
    exact hk x.1 x.2 hne'
  obtain ⟨fs, hl, hm, hall⟩ := finite_product_annihilator Q t hQ es xs
    (blockAct act) (blockAlive zero) hne ha habs hkill hsize
  refine ⟨fs, hl, hm, eval_identity_on_target targetAct fs es hm hid, ?_⟩
  intro j x
  by_cases hx : x = zero j
  · subst x
    have hz : ∀ ws : List E, blockEval act ws j (zero j) = zero j := by
      intro ws
      induction ws with
      | nil => rfl
      | cons e ws ih =>
        change eval (fun e v => act e j v) ws (act e j (zero j)) = zero j
        rw [hzero]
        exact ih
    exact hz fs
  · have hh := hall ⟨j,x⟩ (hcover j x hx)
    rw [eval_blockAct] at hh
    simpa [blockAlive] using hh

/-- Explicit linear-in-n size exponent. All logarithms are replaced by
integer upper bounds L,H with q≤2^L and d≤2^H. -/
theorem competitor_size_bound (q d n L H N : Nat) (hn : 0 < n)
    (hq : q ≤ 2^L) (hd : d ≤ 2^H)
    (hN : N ≤ d * q^(d^3+d*n)) :
    N * q^d < 2^(((d^3+2*d)*L+H+1)*n) := by
  have h1 := Nat.mul_le_mul_right (q^d) hN
  rw [Nat.mul_assoc, ← Nat.pow_add] at h1
  have h2 := Nat.mul_le_mul hd (Nat.pow_le_pow_left hq (d^3+d*n+d))
  rw [← Nat.pow_mul, ← Nat.pow_add] at h2
  have hn1 : 1 ≤ n := hn
  have hd3 := Nat.le_mul_of_pos_right (d^3) hn
  have hdd := Nat.le_mul_of_pos_right d hn
  have hh := Nat.le_mul_of_pos_right H hn
  have hex : d^3+d*n+d ≤ (d^3+2*d)*n := by
    rw [Nat.add_mul, Nat.mul_assoc]
    omega
  have hmul := Nat.mul_le_mul_left L hex
  have hsum : H+L*(d^3+d*n+d) < ((d^3+2*d)*L+H+1)*n := by
    rw [Nat.add_mul, Nat.add_mul, Nat.one_mul]
    rw [Nat.mul_comm (d^3+2*d) L, Nat.mul_assoc]
    omega
  exact Nat.lt_of_le_of_lt (Nat.le_trans h1 h2) (Nat.pow_lt_pow_right (by decide) hsum)

#print axioms finite_selector_averaging
#print axioms exists_run_contraction
#print axioms exists_halving_word
#print axioms finite_product_annihilator
#print axioms finite_block_selector
#print axioms competitor_size_bound
end FiniteSelectorAgent47

/-! Strengthening: each group of tests can discard a (1-1/q) fraction of
competing blocks. This avoids an additional log q in the final estimate. -/
namespace FiniteSelectorAgent47
universe u v
variable {E : Type u} {P : Type v}

theorem sum_map_le_const (xs : List P) (f : P → Nat) (c : Nat)
    (h : ∀ x ∈ xs, f x ≤ c) : (xs.map f).sum ≤ xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem sum_map_gt_const (xs : List P) (f : P → Nat) (c : Nat)
    (hne : xs ≠ []) (h : ∀ x ∈ xs, c < f x) : xs.length * c < (xs.map f).sum := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    have hx := h x (by simp)
    cases xs with
    | nil => simpa using hx
    | cons y ys =>
      have ht := ih (by simp) (fun z hz => h z (by simp [hz]))
      simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul] at *
      omega

/-- If every point survives at most a 1/q fraction of tests, one test leaves
at most a 1/q fraction of all points. -/
theorem finite_survivor_averaging (q : Nat) (es : List E) (xs : List P)
    (r : E → P → Bool) (hne : es ≠ [])
    (hk : ∀ x ∈ xs, q * tally es (fun e => r e x) ≤ es.length) :
    ∃ e ∈ es, q * tally xs (r e) ≤ xs.length := by
  classical
  apply Classical.byContradiction
  intro hn
  have hgt : ∀ e ∈ es, xs.length < q * tally xs (r e) := by
    intro e he
    by_cases h : q * tally xs (r e) ≤ xs.length
    · exact False.elim (hn ⟨e, he, h⟩)
    · omega
  have hhigh := sum_map_le_const xs (fun x => q * tally es (fun e => r e x)) es.length hk
  have hlow := sum_map_gt_const es (fun e => q * tally xs (r e)) xs.length hne hgt
  rw [sum_map_mul_nat] at hlow hhigh
  rw [double_count es xs r] at hlow
  rw [Nat.mul_comm xs.length es.length] at hhigh
  omega

def coverRun (r : E → P → Bool) (fs : List E) (xs : List P) : List P :=
  match fs with
  | [] => xs
  | e :: tail => coverRun r tail (xs.filter (r e))

theorem coverRun_mem (r : E → P → Bool) (fs : List E) (xs : List P) (x : P) :
    x ∈ coverRun r fs xs ↔ x ∈ xs ∧ ∀ e ∈ fs, r e x = true := by
  induction fs generalizing xs with
  | nil => simp [coverRun]
  | cons e fs ih =>
    rw [coverRun, ih, List.mem_filter]
    constructor
    · intro ⟨⟨hx, he⟩, ht⟩
      refine ⟨hx, ?_⟩
      intro f hf
      rcases List.mem_cons.mp hf with rfl | hf
      · exact he
      · exact ht f hf
    · intro ⟨hx, h⟩
      exact ⟨⟨hx, h e (by simp)⟩, fun f hf => h f (by simp [hf])⟩

theorem exists_cover_run (q t : Nat) (es : List E) (xs : List P)
    (r : E → P → Bool) (hne : es ≠ [])
    (hk : ∀ x, q * tally es (fun e => r e x) ≤ es.length) :
    ∃ fs : List E, fs.length = t ∧ (∀ e ∈ fs, e ∈ es) ∧
       q^t * (coverRun r fs xs).length ≤ xs.length := by
  induction t generalizing xs with
  | zero => exact ⟨[], rfl, by simp, by simp [coverRun]⟩
  | succ t ih =>
    obtain ⟨e, he, hfirst⟩ := finite_survivor_averaging q es xs r hne (fun x _ => hk x)
    rw [tally, List.countP_eq_length_filter] at hfirst
    obtain ⟨fs, hl, hm, hb⟩ := ih (xs.filter (r e))
    refine ⟨e :: fs, by simp [hl], ?_, ?_⟩
    · intro f hf
      rcases List.mem_cons.mp hf with rfl | hf
      · exact he
      · exact hm f hf
    · rw [Nat.pow_succ, Nat.mul_comm (q^t) q, Nat.mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_left q hb) hfirst

/-- t tests cover every point if the initial number is less than q^t. -/
theorem finite_cover_word (q t : Nat) (es : List E) (xs : List P)
    (r : E → P → Bool) (hne : es ≠ [])
    (hk : ∀ x, q * tally es (fun e => r e x) ≤ es.length)
    (hsize : xs.length < q^t) :
    ∃ fs : List E, fs.length = t ∧ (∀ e ∈ fs, e ∈ es) ∧
       ∀ x ∈ xs, ∃ e ∈ fs, r e x = false := by
  obtain ⟨fs, hl, hm, hb⟩ := exists_cover_run q t es xs r hne hk
  have hz : (coverRun r fs xs).length = 0 := by
    apply Classical.byContradiction
    intro hn
    have hp : 0 < (coverRun r fs xs).length := by omega
    have he := Nat.le_mul_of_pos_right (q^t) hp
    omega
  refine ⟨fs, hl, hm, ?_⟩
  intro x hx
  apply Classical.byContradiction
  intro hn
  have ht : ∀ e ∈ fs, r e x = true := by
    intro e he
    cases h : r e x
    · exact False.elim (hn ⟨e, he, h⟩)
    · rfl
  have hmem := (coverRun_mem r fs xs x).mpr ⟨hx, ht⟩
  rw [List.length_eq_zero_iff.mp hz] at hmem
  simp at hmem

/-- For q≥3, failure fraction ≤1/(q−1) implies four independent failures
have fraction at most 1/q. Counts are exact integers. -/
theorem four_failure_large_q (q bad total : Nat) (hq : 3 ≤ q)
    (h : (q-1)*bad ≤ total) : q*bad^4 ≤ total^4 := by
  have hpow := Nat.pow_le_pow_left h 4
  rw [Nat.mul_pow] at hpow
  have h2 : 2 ≤ q-1 := by omega
  have hsq : q ≤ (q-1)^2 := by
    have hh := Nat.mul_le_mul_right (q-1) h2
    rw [Nat.pow_succ, Nat.pow_one]
    omega
  have h4 : (q-1)^2 ≤ (q-1)^4 := Nat.pow_le_pow_right (by omega) (by decide)
  exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.le_trans hsq h4)) hpow

theorem four_failure_binary (bad total : Nat) (h : 4*bad ≤ 3*total) :
    2*bad^4 ≤ total^4 := by
  have hpow := Nat.pow_le_pow_left h 4
  rw [Nat.mul_pow, Nat.mul_pow] at hpow
  change 256 * bad^4 ≤ 81 * total^4 at hpow
  omega

/-- A q-ary exponent linear in generator rank n exceeds the number of
local coordinate models. -/
theorem competitor_q_size_bound (q d n H N : Nat) (hq : 1 < q) (hn : 0 < n)
    (hd : d ≤ q^H) (hN : N ≤ d*q^(d^3+d*n)) :
    N < q^((d^3+d+H+1)*n) := by
  have h1 := Nat.mul_le_mul_right (q^(d^3+d*n)) hd
  rw [← Nat.pow_add] at h1
  have hd3 := Nat.le_mul_of_pos_right (d^3) hn
  have hh := Nat.le_mul_of_pos_right H hn
  have hsum : H+d^3+d*n < (d^3+d+H+1)*n := by
    rw [Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.one_mul]
    omega
  exact Nat.lt_of_le_of_lt (Nat.le_trans hN h1) (Nat.pow_lt_pow_right hq (by simpa [Nat.add_assoc] using hsum))

/-- Arithmetic bound for the universal invertible-annihilating polynomial.
The triangular sum equals Σ_{r=1}^d (d-r+1)q^r. -/
def geo (q : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => geo q d + q^(d+1)

def triangle (q : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => triangle q d + geo q (d+1)

theorem geo_le (q d : Nat) (hq : 2 ≤ q) : geo q d ≤ 2*q^d := by
  induction d with
  | zero => simp [geo]
  | succ d ih =>
    rw [geo]
    have hmul := Nat.mul_le_mul_right (q^d) hq
    have hpow : 2*q^d ≤ q^(d+1) := by simpa [Nat.pow_succ, Nat.mul_comm] using hmul
    omega

theorem triangle_le_geo (q d : Nat) (hq : 2 ≤ q) : triangle q d ≤ 2*geo q d := by
  induction d with
  | zero => simp [triangle, geo]
  | succ d ih =>
    rw [triangle, geo]
    have hgeo := geo_le q d hq
    have hmul := Nat.mul_le_mul_right (q^d) hq
    have hpow : 2*q^d ≤ q^(d+1) := by simpa [Nat.pow_succ, Nat.mul_comm] using hmul
    omega

theorem triangle_degree_bound (q d : Nat) (hq : 2 ≤ q) : triangle q d ≤ 4*q^d := by
  have h1 := triangle_le_geo q d hq
  have h2 := geo_le q d hq
  omega

#print axioms finite_survivor_averaging
#print axioms finite_cover_word
#print axioms four_failure_large_q
#print axioms four_failure_binary
#print axioms competitor_q_size_bound
#print axioms triangle_degree_bound
end FiniteSelectorAgent47
