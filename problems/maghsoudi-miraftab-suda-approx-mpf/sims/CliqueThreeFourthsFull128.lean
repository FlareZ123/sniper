import Std

/-
Agent128: unrestricted clique Hamming lower bound, fully kernel checked.
For simple undirected Boolean adjacency matrices B,C on Fin n, n % 4 != 1:
  n*n <= 10000*orderedErrorCount B C*orderedErrorCount B C*orderedErrorCount B C.
Ordinary matrix multiplication; wrong ordered positions each count once.

Attribution:
* Agent14 supplies the exact finite Boolean-span base, archive Git blob
  656284c4363d0eeb2fcff9f60b254ad3b4fc0427.
* The Director supplies CliqueReciprocityDirector, archive Git blob
  1a8bf602b116c92e528bd3351ce3f8f622a3f343.
* Agent48 supplies the clean-degree/support and block-cancellation strategy,
  manuscript blob 62517f34363aeb5aebd1059ee234475db89f4e1d at commit
  2f9cee2af1d4edc76657c9fe6e8d8794f4a2c6e0.
* This persistent Agent128 invocation supplies the union-core/one-sided
  weighting improvement and its new complete finite graph formalization,
  including explicit Gaussian elimination, exact weighted Cauchy, all graph
  count bridges, canonical cases, and the natural-number graph endpoint.

This standalone file concatenates the exact module snapshots in its manifest;
only redundant import lines are removed. A14's existing style lint diagnostics
are disabled in its own section. All other source proof terms are unchanged.
The final graph theorem has no callback, rank, support-count, or scalar-bound
premise. No sorry, admission, or added mathematical axiom is used.
-/

set_option warningAsError true
set_option linter.unusedSectionVars false

/- BEGIN MPFClique14.lean; SHA256 cb11e31de0929be47a7f626753687f3c348f5d8c16ea45e14c3bc5971c54e213 -/
set_option linter.unusedSimpArgs false

namespace MPFClique14

variable {α β γ : Type}

def nsum (l : List α) (f : α → Nat) : Nat := (l.map f).sum

@[simp] theorem nsum_nil (f : α → Nat) : nsum [] f = 0 := rfl
@[simp] theorem nsum_cons (a : α) (l : List α) (f : α → Nat) :
    nsum (a::l) f = f a + nsum l f := rfl

theorem nsum_congr (l : List α) {f g : α → Nat}
    (h : ∀ a ∈ l, f a = g a) : nsum l f = nsum l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [nsum_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem nsum_mono (l : List α) {f g : α → Nat}
    (h : ∀ a ∈ l, f a ≤ g a) : nsum l f ≤ nsum l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [nsum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem nsum_add (l : List α) (f g : α → Nat) :
    nsum l (fun x => f x + g x) = nsum l f + nsum l g := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [nsum_cons, ih]; omega

theorem nsum_mul_left (l : List α) (f : α → Nat) (k : Nat) :
    nsum l (fun x => k * f x) = k * nsum l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [nsum_cons, ih, Nat.mul_add]

theorem nsum_mul_right (l : List α) (f : α → Nat) (k : Nat) :
    nsum l (fun x => f x * k) = nsum l f * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [nsum_cons, ih, Nat.add_mul]

@[simp] theorem nsum_const (l : List α) (k : Nat) :
    nsum l (fun _ => k) = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [nsum_cons, ih, List.length_cons, Nat.add_mul, Nat.one_mul]; omega

theorem nsum_swap (l : List α) (m : List β) (f : α → β → Nat) :
    nsum l (fun a => nsum m (f a)) = nsum m (fun b => nsum l (fun a => f a b)) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [nsum_cons, ih]
    rw [nsum_add]

theorem nsum_append (l m : List α) (f : α → Nat) :
    nsum (l ++ m) f = nsum l f + nsum m f := by
  simp [nsum, List.sum_append]

theorem nsum_filter (l : List α) (p : α → Bool) (f : α → Nat) :
    nsum (l.filter p) f = nsum l (fun a => if p a then f a else 0) := by
  induction l with
  | nil => rfl
  | cons a l ih => cases hp : p a <;> simp [List.filter_cons, hp, ih]

theorem nsum_partition (l : List α) (p : α → Bool) (f : α → Nat) :
    nsum (l.filter p) f + nsum (l.filter (fun x => !p x)) f = nsum l f := by
  rw [nsum_filter, nsum_filter, ← nsum_add]
  apply nsum_congr
  intro a _
  cases hp : p a <;> simp [hp]

theorem nsum_le_of_mem (l : List α) (f : α → Nat) {a : α} (ha : a ∈ l) :
    f a ≤ nsum l f := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    simp only [List.mem_cons] at ha
    simp only [nsum_cons]
    rcases ha with rfl | ha
    · omega
    · have h := ih ha; omega

theorem nsum_zero_iff (l : List α) (f : α → Nat) :
    nsum l f = 0 ↔ ∀ a ∈ l, f a = 0 := by
  constructor
  · intro h a ha
    have := nsum_le_of_mem l f ha
    omega
  · intro h
    have eq := nsum_congr l (g := fun _ => 0) h
    simpa using eq

theorem nsum_except {α : Type} [DecidableEq α] (l : List α) (nd : l.Nodup)
    {a : α} (ha : a ∈ l) (f : α → Nat) :
    nsum l (fun x => if a = x then 0 else f x) + f a = nsum l f := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    simp only [List.nodup_cons] at nd
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · simp only [nsum_cons, ite_true, Nat.zero_add]
      have eq := nsum_congr l (f := fun x => if a = x then 0 else f x)
        (g := f) (by
          intro x hx
          have hn : a ≠ x := by
            intro e
            exact nd.1 (e ▸ hx)
          simp [hn])
      rw [eq]; omega
    · have hn : a ≠ b := by intro e; subst b; exact nd.1 ha
      have he := ih nd.2 ha
      simp only [nsum_cons, ite_eq_right hn]
      omega

theorem nsum_sym_even (l : List α) (f : α → α → Nat)
    (hs : ∀ x y, f x y = f y x) (hz : ∀ x, f x x = 0) :
    ∃ k, nsum l (fun x => nsum l (f x)) = 2*k := by
  induction l with
  | nil => exact ⟨0, rfl⟩
  | cons a l ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨k+nsum l (f a), ?_⟩
    simp only [nsum_cons, hz, Nat.zero_add]
    rw [nsum_add, hk]
    rw [nsum_congr l (f := fun x => f x a) (g := f a) (fun x _ => hs x a)]
    omega

-- A finite Boolean spanning argument, not an assumed rank oracle.
def bxor (v w : β → Bool) : β → Bool := fun j => Bool.xor (v j) (w j)

def BSpan : List (β → Bool) → (β → Bool) → Prop
  | [], v => ∀ j, v j = false
  | g::gs, v => BSpan gs v ∨ BSpan gs (bxor v g)

theorem span_zero (gs : List (β → Bool)) : BSpan gs (fun _ => false) := by
  induction gs with
  | nil => simp [BSpan]
  | cons g gs ih => exact Or.inl ih

theorem span_xor (gs : List (β → Bool)) {v w : β → Bool}
    (hv : BSpan gs v) (hw : BSpan gs w) : BSpan gs (bxor v w) := by
  induction gs generalizing v w with
  | nil =>
    intro j
    simp [bxor, hv j, hw j]
  | cons g gs ih =>
    change BSpan gs v ∨ BSpan gs (bxor v g) at hv
    change BSpan gs w ∨ BSpan gs (bxor w g) at hw
    change BSpan gs (bxor v w) ∨ BSpan gs (bxor (bxor v w) g)
    rcases hv with hv | hv <;> rcases hw with hw | hw
    · exact Or.inl (ih hv hw)
    · apply Or.inr
      have eq : bxor (bxor v w) g = bxor v (bxor w g) := by
        funext j; simp only [bxor]; cases v j <;> cases w j <;> cases g j <;> rfl
      rw [eq]; exact ih hv hw
    · apply Or.inr
      have eq : bxor (bxor v w) g = bxor (bxor v g) w := by
        funext j; simp only [bxor]; cases v j <;> cases w j <;> cases g j <;> rfl
      rw [eq]; exact ih hv hw
    · apply Or.inl
      have eq : bxor v w = bxor (bxor v g) (bxor w g) := by
        funext j; simp only [bxor]; cases v j <;> cases w j <;> cases g j <;> rfl
      rw [eq]; exact ih hv hw

theorem span_cover (gs : List (β → Bool)) (l : List α) (row : α → β → Bool)
    (h : ∀ a ∈ l, BSpan gs (row a)) :
    ∃ chosen : List α, chosen.length ≤ gs.length ∧ chosen ⊆ l ∧
      ∀ a ∈ l, ∀ j, row a j = true → ∃ b ∈ chosen, row b j = true := by
  classical
  induction gs generalizing row with
  | nil =>
    refine ⟨[], by simp, by simp, ?_⟩
    intro a ha j hj
    have hfalse : row a j = false := h a ha j
    rw [hfalse] at hj
    contradiction
  | cons g gs ih =>
    by_cases small : ∀ a ∈ l, BSpan gs (row a)
    · obtain ⟨c,hc,sub,cover⟩ := ih row small
      exact ⟨c, by simp only [List.length_cons]; omega, sub, cover⟩
    · simp only [Classical.not_forall, not_imp] at small
      obtain ⟨p,hp,np⟩ := small
      have pivot : BSpan gs (bxor (row p) g) := (h p hp).resolve_left np
      let row' : α → β → Bool := fun a => if BSpan gs (row a) then row a else bxor (row a) (row p)
      have h' : ∀ a ∈ l, BSpan gs (row' a) := by
        intro a ha
        unfold row'
        split
        · assumption
        · rename_i hn
          have v := (h a ha).resolve_left hn
          have eq : bxor (row a) (row p) = bxor (bxor (row a) g) (bxor (row p) g) := by
            funext j; simp only [bxor]; cases row a j <;> cases row p j <;> cases g j <;> rfl
          rw [eq]
          exact span_xor gs v pivot
      obtain ⟨c,hc,sub,cover⟩ := ih row' h'
      refine ⟨p::c, by simp only [List.length_cons]; omega, ?_, ?_⟩
      · intro a ha
        simp only [List.mem_cons] at ha
        rcases ha with rfl | ha
        · exact hp
        · exact sub ha
      · intro a ha j hj
        cases hpi : row p j with
        | true => exact ⟨p, by simp, hpi⟩
        | false =>
          have he : ∀ b, row' b j = row b j := by
            intro b; unfold row'; split
            · rfl
            · simp [bxor, hpi]
          obtain ⟨b,hb,hbj⟩ := cover a ha j (by rw [he]; exact hj)
          exact ⟨b,by simp [hb],by rwa [he] at hbj⟩

-- If a square 0/1 matrix with diagonal 1 has all columns in a Boolean span
-- generated by k vectors and each column has at most q ones, then m <= k*q.
def bit (b : Bool) : Nat := if b then 1 else 0

theorem span_diagonal_bound (gs : List (α → Bool)) (l : List α) (row : α → α → Bool)
    (h : ∀ a ∈ l, BSpan gs (row a)) (diag : ∀ a ∈ l, row a a = true)
    (sparse : ∀ a ∈ l, nsum l (fun j => bit (row a j)) ≤ q) :
    l.length ≤ gs.length*q := by
  obtain ⟨c,hc,sub,cover⟩ := span_cover gs l row h
  have low : nsum l (fun _ => 1) ≤ nsum l (fun j => nsum c (fun a => bit (row a j))) := by
    apply nsum_mono
    intro j hj
    obtain ⟨a,ha,haw⟩ := cover j hj j (diag j hj)
    have he := nsum_le_of_mem c (fun a => bit (row a j)) ha
    simpa [bit,haw] using he
  rw [nsum_const, Nat.mul_one, nsum_swap] at low
  have up : nsum c (fun a => nsum l (fun j => bit (row a j))) ≤ c.length*q := by
    simpa using (nsum_mono c (g := fun _ => q) (fun a ha => sparse a (sub ha)))
  exact Nat.le_trans low (Nat.le_trans up (Nat.mul_le_mul_right q hc))


theorem nsum_filter_le (l : List α) (p : α → Bool) (f : α → Nat) :
    nsum (l.filter p) f ≤ nsum l f := by
  rw [nsum_filter]
  apply nsum_mono
  intro a _
  split <;> omega

theorem nsum_indicator [DecidableEq α] (l : List α) (nd : l.Nodup) {a : α} (ha : a ∈ l) :
    nsum l (fun x => if x = a then 1 else 0) = 1 := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    simp only [List.nodup_cons] at nd
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · have h : nsum l (fun x => if x = a then 1 else 0) = 0 := by
        apply (nsum_zero_iff _ _).mpr
        intro x hx
        have hn : x ≠ a := by intro e; subst x; exact nd.1 hx
        simp [hn]
      simp [h]
    · have hn : b ≠ a := by intro e; subst b; exact nd.1 ha
      simp [hn, ih nd.2 ha]

theorem span_modsum (l : List α) (f : α → β → Nat) (coef : α → Nat)
    (hf : ∀ a j, f a j ≤ 1) (hc : ∀ a, coef a ≤ 1) :
    BSpan (l.map (fun a j => decide (f a j = 1)))
      (fun j => decide (nsum l (fun a => f a j * coef a) % 2 = 1)) := by
  induction l with
  | nil => intro j; rfl
  | cons a l ih =>
    change BSpan (l.map (fun a j => decide (f a j = 1))) _ ∨
      BSpan (l.map (fun a j => decide (f a j = 1))) _
    have he : coef a = 0 ∨ coef a = 1 := by have := hc a; omega
    rcases he with he | he
    · apply Or.inl
      simpa only [nsum_cons, he, Nat.mul_zero, Nat.zero_add] using ih
    · apply Or.inr
      have eq : bxor (fun j => decide (nsum (a::l) (fun a => f a j * coef a) % 2 = 1))
          (fun j => decide (f a j = 1)) =
          (fun j => decide (nsum l (fun a => f a j * coef a) % 2 = 1)) := by
        funext j
        have hfa : f a j = 0 ∨ f a j = 1 := by have := hf a j; omega
        rcases hfa with hfa | hfa
        · simp [bxor, nsum_cons, he, hfa]
        · simp only [bxor, nsum_cons, he, hfa, Nat.mul_one, decide_true]
          by_cases h : nsum l (fun a => f a j * coef a) % 2 = 1
          · have h' : (1 + nsum l (fun a => f a j * coef a)) % 2 ≠ 1 := by omega
            simp [h,h']
          · have h' : (1 + nsum l (fun a => f a j * coef a)) % 2 = 1 := by omega
            simp [h,h']
      rw [eq]; exact ih

theorem span_even (l : List α) (f : α → β → Nat) (coef : α → Nat)
    (hf : ∀ a j, f a j ≤ 1) (hc : ∀ a, coef a ≤ 1) :
    BSpan ((fun _ : β => true) :: l.map (fun a j => decide (f a j = 1)))
      (fun j => decide (nsum l (fun a => f a j * coef a) % 2 = 0)) := by
  apply Or.inr
  have eq : bxor (fun j => decide (nsum l (fun a => f a j * coef a) % 2 = 0))
      (fun _ => true) = (fun j => decide (nsum l (fun a => f a j * coef a) % 2 = 1)) := by
    funext j
    by_cases h : nsum l (fun a => f a j * coef a) % 2 = 0
    · have h' : nsum l (fun a => f a j * coef a) % 2 ≠ 1 := by omega
      simp [bxor,h,h']
    · have h' : nsum l (fun a => f a j * coef a) % 2 = 1 := by omega
      simp [bxor,h,h']
  rw [eq]
  exact span_modsum l f coef hf hc

variable {V : Type} [DecidableEq V]
abbrev Matrix (V : Type) := V → V → Nat

def degree (l : List V) (B : Matrix V) (i : V) := nsum l (B i)
def entry (l : List V) (B C : Matrix V) (i j : V) := nsum l (fun w => B i w * C w j)
def target (i j : V) : Nat := if i = j then 0 else 1

theorem target_le (i j : V) : target i j ≤ 1 := by unfold target; split <;> omega

theorem entry_swap (l : List V) (B C : Matrix V)
    (hB : ∀ i j, B i j = B j i) (hC : ∀ i j, C i j = C j i) (i j : V) :
    entry l B C i j = entry l C B j i := by
  apply nsum_congr
  intro w _
  rw [hB i w, hC w j, Nat.mul_comm]

theorem weighted_row_sum (W L : List V) (B C : Matrix V) (i : V) (f : V → Nat) :
    nsum L (fun v => entry W B C i v * f v) =
    nsum W (fun w => B i w * nsum L (fun v => C w v * f v)) := by
  unfold entry
  have eq : nsum L (fun v => nsum W (fun w => B i w * C w v) * f v) =
      nsum L (fun v => nsum W (fun w => B i w * (C w v * f v))) := by
    apply nsum_congr
    intro v _
    rw [← nsum_mul_right]
    apply nsum_congr
    intro w _
    exact Nat.mul_assoc _ _ _
  rw [eq, nsum_swap]
  apply nsum_congr
  intro w _
  exact nsum_mul_left L (fun v => C w v * f v) (B i w)

theorem row_sum (W L : List V) (B C : Matrix V) (i : V) :
    nsum L (fun v => entry W B C i v) = nsum W (fun w => B i w * degree L C w) := by
  simpa only [Nat.mul_one, degree] using weighted_row_sum W L B C i (fun _ => 1)

theorem col_sum (W L : List V) (B C : Matrix V) (hB : ∀ i j, B i j = B j i) (j : V) :
    nsum L (fun i => entry W B C i j) = nsum W (fun w => degree L B w * C w j) := by
  unfold entry
  rw [nsum_swap]
  apply nsum_congr
  intro w _
  rw [nsum_mul_right]
  congr 1
  apply nsum_congr
  intro i _
  exact hB i w

theorem rectangle_sum (W L K : List V) (B C : Matrix V) (hB : ∀ i j, B i j = B j i) :
    nsum L (fun i => nsum K (fun j => entry W B C i j)) =
      nsum W (fun w => degree L B w * degree K C w) := by
  have eq : nsum L (fun i => nsum K (fun j => entry W B C i j)) =
      nsum L (fun i => nsum W (fun w => B i w * degree K C w)) := by
    apply nsum_congr
    intro i _
    exact row_sum W K B C i
  rw [eq, nsum_swap]
  apply nsum_congr
  intro w _
  rw [nsum_mul_right]
  congr 1
  apply nsum_congr
  intro i _
  exact hB i w

-- The matrix M has columns indexed by v and rows indexed by u.
def coreComplement (T : List V) (B C : Matrix V) (v u : V) : Bool :=
    decide (entry T B C u v % 2 = 0)

theorem coreComplement_span (T : List V) (B C : Matrix V)
    (hB : ∀ i j, B i j ≤ 1) (hC : ∀ i j, C i j ≤ 1) (v : V) :
    BSpan ((fun _ : V => true) :: T.map (fun a u => decide (B u a = 1)))
      (coreComplement T B C v) := by
  exact span_even T (fun a u => B u a) (fun a => C a v) (fun a u => hB u a) (fun a => hC a v)

theorem complement_entry (U T : List V) (B C : Matrix V) {u v : V}
    (h : entry U B C u v + entry T B C u v = target u v) :
    bit (coreComplement T B C v u) = (if u = v then 1 else 0) + entry U B C u v ∧
    bit (coreComplement T B C v u) + entry T B C u v = 1 := by
  by_cases eq : u = v
  · subst v
    simp only [target, ite_true] at h
    have ht : entry T B C u u = 0 := by omega
    have hu : entry U B C u u = 0 := by omega
    simp [bit,coreComplement,ht,hu]
  · simp [target,eq] at h
    have hc : entry T B C u v = 0 ∨ entry T B C u v = 1 := by omega
    rcases hc with hc|hc <;> simp [bit,coreComplement,eq,hc] <;> omega

theorem core_column_bound (U T : List V) (B C : Matrix V) (nd : U.Nodup)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (exactUU : ∀ u ∈ U, ∀ v ∈ U, entry U B C u v + entry T B C u v = target u v)
    (r : Nat) (bu : ∀ u ∈ U, degree U B u ≤ r) {v : V} (hv : v ∈ U) :
    nsum U (fun u => bit (coreComplement T B C v u)) ≤ 1 + r * degree U C v := by
  rw [nsum_congr U (f := fun u => bit (coreComplement T B C v u))
    (g := fun u => (if u = v then 1 else 0) + entry U B C u v)
    (fun u hu => (complement_entry U T B C (exactUU u hu v hv)).1)]
  rw [nsum_add, nsum_indicator U nd hv, col_sum U U B C symB v]
  apply Nat.add_le_add_left
  calc
    nsum U (fun w => degree U B w * C w v) ≤ nsum U (fun w => r * C v w) := by
      apply nsum_mono
      intro w hw
      rw [symC w v]
      exact Nat.mul_le_mul_right _ (bu w hw)
    _ = r * degree U C v := nsum_mul_left U (C v) r

theorem low_degree_bound (U T : List V) (B C : Matrix V) (nd : U.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (binC : ∀ i j, C i j ≤ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (exactUU : ∀ u ∈ U, ∀ v ∈ U, entry U B C u v + entry T B C u v = target u v)
    (r : Nat) (bu : ∀ u ∈ U, degree U B u ≤ r) (q : Nat) :
    (U.filter (fun v => decide (r * degree U C v ≤ q))).length ≤ (T.length+1)*(1+q) := by
  let W := U.filter (fun v => decide (r * degree U C v ≤ q))
  have sub : W ⊆ U := by intro a ha; exact (List.mem_filter.mp ha).1
  have h := span_diagonal_bound
    ((fun _ : V => true) :: T.map (fun a u => decide (B u a = 1))) W (coreComplement T B C)
    (fun v _ => coreComplement_span T B C binB binC v)
    (by
      intro v hv
      have h := exactUU v (sub hv) v (sub hv)
      have hz : entry T B C v v = 0 := by simp [target] at h; omega
      simp [coreComplement,hz])
    (q := 1+q)
    (by
      intro v hv
      have hl : r * degree U C v ≤ q := by simpa [W] using (List.mem_filter.mp hv).2
      exact Nat.le_trans (nsum_filter_le U _ _) (Nat.le_trans (core_column_bound U T B C nd symB symC exactUU r bu (sub hv)) (Nat.add_le_add_left hl 1)))
  simpa [W,Nat.add_comm] using h


theorem bulk_bound (U T : List V) (B C : Matrix V) (nd : U.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (binC : ∀ i j, C i j ≤ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (exactUU : ∀ u ∈ U, ∀ v ∈ U, entry U B C u v + entry T B C u v = target u v)
    (crossTU : ∀ a ∈ T, ∀ v ∈ U, entry U B C a v ≤ 1)
    (crossUT : ∀ u ∈ U, ∀ a ∈ T, entry U B C u a ≤ 1)
    (r s : Nat) (rpos : 0 < r) (tpos : 0 < T.length)
    (br : ∀ u ∈ U, degree U B u + degree T B u = r)
    (cs : ∀ u ∈ U, degree U C u ≤ s) :
    U.length ≤ 4*(T.length+1)*(1+4*T.length)+2*(1+r*s) := by
  let m := U.length
  let t := T.length
  let b := degree U B
  let c := degree U C
  let x := degree T B
  let M := coreComplement T B C
  let W := U.filter (fun v => decide (r * c v ≤ 4*t))
  let X := nsum U x
  have bu : ∀ u ∈ U, b u ≤ r := by intro u hu; have h := br u hu; exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_of_eq h)
  have xu : ∀ u ∈ U, x u ≤ r := by intro u hu; have h := br u hu; exact Nat.le_trans (Nat.le_add_left _ _) (Nat.le_of_eq h)
  have mp : m = 0 ∨ 0 < m := by omega
  rcases mp with mz | mp
  · change m ≤ _; omega
  have hW : W.length ≤ (t+1)*(1+4*t) := low_degree_bound U T B C nd binB binC symB symC exactUU r bu (4*t)
  have cross : nsum U (fun u => x u * c u) ≤ t*m := by
    rw [show (nsum U (fun u => x u * c u)) = nsum T (fun a => nsum U (fun v => entry U B C a v)) from (rectangle_sum U T U B C symB).symm]
    calc
      _ ≤ nsum T (fun _ => m) := by
        apply nsum_mono
        intro a ha
        simpa [m] using (nsum_mono U (g := fun _ => 1) (fun v hv => crossTU a ha v hv))
      _ = t*m := nsum_const T m
  have totalM : nsum U (fun u => nsum U (fun v => bit (M v u))) ≤ m*(1+r*s) := by
    rw [nsum_swap]
    calc
      _ ≤ nsum U (fun _ => 1+r*s) := by
        apply nsum_mono
        intro v hv
        exact Nat.le_trans (core_column_bound U T B C nd symB symC exactUU r bu hv)
          (Nat.add_le_add_left (Nat.mul_le_mul_left r (cs v hv)) 1)
      _ = m*(1+r*s) := nsum_const U _
  have weighted : ∀ a ∈ T, nsum U (fun v => C a v * b v) ≤ m := by
    intro a ha
    calc
      _ = nsum U (fun v => degree U B v * C v a) := by
        apply nsum_congr
        intro v _
        rw [symC a v, Nat.mul_comm]
      _ = nsum U (fun v => entry U B C v a) := (col_sum U U B C symB a).symm
      _ ≤ m := by simpa [m] using (nsum_mono U (g := fun _ => 1) (fun v hv => crossUT v hv a ha))
  have cover : ∀ u ∈ U, nsum U b ≤ r * nsum U (fun v => bit (M v u)) + m*x u := by
    intro u hu
    have eq : nsum U b = nsum U (fun v => bit (M v u) * b v) +
        nsum U (fun v => entry T B C u v * b v) := by
      rw [← nsum_add]
      apply nsum_congr
      intro v hv
      rw [← Nat.add_mul, (complement_entry U T B C (exactUU u hu v hv)).2, Nat.one_mul]
    rw [eq]
    apply Nat.add_le_add
    · rw [← nsum_mul_left]
      apply nsum_mono
      intro v hv
      rw [Nat.mul_comm r]
      exact Nat.mul_le_mul_left _ (bu v hv)
    · rw [weighted_row_sum, Nat.mul_comm m]
      change _ ≤ nsum T (B u) * m
      rw [← nsum_mul_right]
      apply nsum_mono
      intro a ha
      exact Nat.mul_le_mul_left _ (weighted a ha)
  have cover2 : m*nsum U b ≤ r*(m*(1+r*s)) + m*X := by
    have z := nsum_mono U (fun u hu => cover u hu)
    rw [nsum_const, nsum_add, nsum_mul_left, nsum_mul_left] at z
    exact Nat.le_trans z (Nat.add_le_add_right (Nat.mul_le_mul_left r totalM) _)
  have cover3 : nsum U b ≤ r*(1+r*s)+X := by
    apply Nat.le_of_mul_le_mul_left (c := m) _ mp
    calc
      _ ≤ r*(m*(1+r*s))+m*X := cover2
      _ = m*(r*(1+r*s))+m*X := by ac_rfl
      _ = m*(r*(1+r*s)+X) := (Nat.mul_add _ _ _).symm
  have bx : nsum U b + X = m*r := by
    rw [show X = nsum U x from rfl, ← nsum_add]
    exact (nsum_congr U (g := fun _ => r) br).trans (nsum_const U r)
  have cover4 : r*m ≤ 2*X+r*(1+r*s) := by
    rw [Nat.mul_comm r m]
    omega
  have threshold : 4*t*X ≤ 4*t*r*W.length + r*nsum U (fun u => x u*c u) := by
    rw [show X = nsum U x from rfl, ← nsum_mul_left]
    have he : 4*t*r*W.length = nsum U (fun u => if decide (r*c u ≤ 4*t) then 4*t*r else 0) := by
      have he := nsum_filter U (fun u => decide (r*c u ≤ 4*t)) (fun _ => 4*t*r)
      rw [nsum_const, Nat.mul_comm] at he
      exact he
    rw [he, ← nsum_mul_left, ← nsum_add]
    apply nsum_mono
    intro u hu
    by_cases h : r*c u ≤ 4*t
    · simp only [decide_true, ite_true, h]
      have h' := Nat.mul_le_mul_left (4*t) (xu u hu)
      omega
    · simp [h]
      calc
        _ ≤ (r*c u)*x u := Nat.mul_le_mul_right _ (by omega)
        _ = r*(x u*c u) := by rw [Nat.mul_assoc, Nat.mul_comm (c u)]
  have threshold2 : 4*t*X ≤ 4*t*r*W.length + r*(t*m) :=
    Nat.le_trans threshold (Nat.add_le_add_left (Nat.mul_le_mul_left r cross) _)
  have threshold3 : 4*X ≤ 4*r*W.length+r*m := by
    apply Nat.le_of_mul_le_mul_left (c := t) _ tpos
    calc
      t*(4*X) = 4*t*X := by rw [← Nat.mul_assoc, Nat.mul_comm t 4]
      _ ≤ 4*t*r*W.length + r*(t*m) := threshold2
      _ = t*(4*r*W.length+r*m) := by
        rw [Nat.mul_add]
        ac_rfl
  have bound : m ≤ 4*W.length+2*(1+r*s) := by
    apply Nat.le_of_mul_le_mul_left (c := r) _ rpos
    rw [Nat.mul_add]
    have he1 : r*(4*W.length) = 4*r*W.length := by ac_rfl
    have he2 : r*(2*(1+r*s)) = 2*(r*(1+r*s)) := by ac_rfl
    rw [he1,he2]
    omega
  calc
    U.length = m := rfl
    _ ≤ 4*W.length+2*(1+r*s) := bound
    _ ≤ 4*((t+1)*(1+4*t))+2*(1+r*s) := Nat.add_le_add_right (Nat.mul_le_mul_left 4 hW) _
    _ = _ := by rw [Nat.mul_assoc]


def RowClean (L : List V) (B C : Matrix V) (i : V) : Prop := ∀ j ∈ L, entry L B C i j = target i j
def ColClean (L : List V) (B C : Matrix V) (j : V) : Prop := ∀ i ∈ L, entry L B C i j = target i j

theorem target_sym (i j : V) : target i j = target j i := by
  by_cases h : i = j
  · subst j; rfl
  · simp [target,h,Ne.symm h]

theorem col_to_row (L : List V) (B C : Matrix V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) {j : V}
    (h : ColClean L B C j) : RowClean L C B j := by
  intro i hi
  rw [← entry_swap L B C symB symC i j, h i hi, target_sym]

theorem row_to_col (L : List V) (B C : Matrix V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) {i : V}
    (h : RowClean L B C i) : ColClean L C B i := by
  intro j hj
  rw [← entry_swap L B C symB symC i j, h j hj, target_sym]

theorem row_clean_times (L : List V) (B C : Matrix V) (nd : L.Nodup) {i : V}
    (hi : i ∈ L) (clean : RowClean L B C i) (f : V → Nat) :
    nsum L (fun x => entry L B C i x * f x) + f i = nsum L f := by
  rw [nsum_congr L (f := fun x => entry L B C i x * f x) (g := fun x => if i = x then 0 else f x)
    (by intro x hx; rw [clean x hx]; unfold target; split <;> simp)]
  exact nsum_except L nd hi f

theorem row_clean_regular (L : List V) (B C : Matrix V) (nd : L.Nodup)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) {i j : V}
    (hi : i ∈ L) (hj : j ∈ L) (ci : RowClean L B C i) (cj : RowClean L B C j) :
    degree L B i = degree L B j := by
  have p := row_clean_times L B C nd hi ci (B j)
  have q := row_clean_times L B C nd hj cj (B i)
  have eq : nsum L (fun x => entry L B C i x * B j x) = nsum L (fun x => entry L B C j x * B i x) := by
    rw [weighted_row_sum]
    apply nsum_congr
    intro w _
    have he : nsum L (fun x => C w x * B j x) = entry L B C j w := by
      apply nsum_congr
      intro x _
      rw [symC w x, Nat.mul_comm]
    rw [he, Nat.mul_comm]
  unfold degree
  rw [eq, symB j i] at p
  omega

theorem row_clean_even (L : List V) (B C : Matrix V) (nd : L.Nodup)
    (symC : ∀ i j, C i j = C j i) (loopB : ∀ i, B i i = 0) (loopC : ∀ i, C i i = 0)
    {i : V} (hi : i ∈ L) (ci : RowClean L B C i) : ∃ k, degree L B i = 2*k := by
  have p := row_clean_times L B C nd hi ci (B i)
  rw [loopB i, Nat.add_zero] at p
  have even := nsum_sym_even L (fun x y => B i x * (C x y * B i y))
    (by intro x y; rw [symC x y]; ac_rfl)
    (by intro x; simp [loopC x])
  obtain ⟨k,hk⟩ := even
  refine ⟨k,?_⟩
  change nsum L (B i) = 2*k
  rw [← p, weighted_row_sum]
  rw [← hk]
  apply nsum_congr
  intro x _
  exact (nsum_mul_left L (fun y => C x y * B i y) (B i x)).symm

theorem row_clean_sum (L : List V) (B C : Matrix V) (nd : L.Nodup)
    {i : V} (hi : i ∈ L) (ci : RowClean L B C i) :
    nsum L (fun j => entry L B C i j) + 1 = L.length := by
  simpa only [Nat.mul_one, nsum_const] using row_clean_times L B C nd hi ci (fun _ => 1)

theorem row_clean_positive (L : List V) (B C : Matrix V) (nd : L.Nodup) (n2 : 2 ≤ L.length)
    {i : V} (hi : i ∈ L) (ci : RowClean L B C i) : 0 < degree L B i := by
  have p := row_clean_sum L B C nd hi ci
  rw [row_sum] at p
  apply Nat.pos_of_ne_zero
  intro hz
  have h0 := (nsum_zero_iff L (B i)).mp hz
  have he : nsum L (fun w => B i w * degree L C w) = 0 := by
    apply (nsum_zero_iff _ _).mpr
    intro w hw
    simp [h0 w hw]
  omega

-- A clean row must meet the dirty-column core when n is not 1 mod 4.
theorem core_domination (L S : List V) (B C : Matrix V) (nd : L.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (nmod : L.length % 4 ≠ 1)
    (s : Nat) (seven : ∃ k, s=2*k) (cs : ∀ w ∈ L, w ∉ S → degree L C w = s)
    {i : V} (hi : i ∈ L) (ci : RowClean L B C i) (reven : ∃ k, degree L B i=2*k) :
    ∃ w ∈ S, B i w = 1 := by
  classical
  apply Classical.byContradiction
  intro hnone
  have hz : ∀ w ∈ S, B i w = 0 := by
    intro w hw
    have hb := binB i w
    have hn : B i w ≠ 1 := by intro e; exact hnone ⟨w,hw,e⟩
    omega
  have eq : nsum L (fun w => B i w * degree L C w) = degree L B i * s := by
    rw [show degree L B i = nsum L (B i) from rfl, ← nsum_mul_right]
    apply nsum_congr
    intro w hw
    by_cases hws : w ∈ S
    · simp [hz w hws]
    · rw [cs w hw hws]
  have p := row_clean_sum L B C nd hi ci
  rw [row_sum, eq] at p
  obtain ⟨r0,hr0⟩ := reven
  obtain ⟨s0,hs0⟩ := seven
  rw [hr0,hs0] at p
  have he : (2*r0)*(2*s0) = 4*(r0*s0) := by
    calc
      _ = (2*2)*(r0*s0) := by ac_rfl
      _ = _ := rfl
  rw [he] at p
  apply nmod
  omega

theorem nsum_mem_bound (L S : List V) (nd : L.Nodup) :
    nsum L (fun w => if w ∈ S then 1 else 0) ≤ S.length := by
  have h := nsum_filter L (fun w => decide (w ∈ S)) (fun _ => 1)
  simp only [nsum_const, Nat.mul_one, decide_eq_true_eq] at h
  rw [← h]
  apply List.Nodup.length_le_of_subset (List.Pairwise.filter _ nd)
  intro w hw
  exact of_decide_eq_true (List.mem_filter.mp hw).2

-- Count all B-neighbors of a clean row: a neighbor outside S contributes to
-- some column in R, whereas the neighbors inside S cost at most |S|.
theorem clean_degree_bound (L R S : List V) (B C : Matrix V) (nd : L.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (subR : R ⊆ L)
    (dom : ∀ w ∈ L, w ∉ S → ∃ j ∈ R, C w j = 1)
    {i : V} (ci : RowClean L B C i) : degree L B i ≤ R.length + S.length := by
  have h := nsum_mono L (f := B i)
    (g := fun w => B i w * degree R C w + (if w ∈ S then 1 else 0))
    (by
      intro w hw
      by_cases hws : w ∈ S
      · have hb := binB i w
        simp [hws]; omega
      · obtain ⟨j,hj,hij⟩ := dom w hw hws
        have hd : 1 ≤ degree R C w := by
          have he := nsum_le_of_mem R (C w) hj
          rw [hij] at he
          exact he
        simp [hws]
        simpa only [Nat.mul_one] using Nat.mul_le_mul_left (B i w) hd)
  rw [nsum_add, ← row_sum L R B C i] at h
  have hr : nsum R (fun j => entry L B C i j) ≤ R.length := by
    simpa only [nsum_const,Nat.mul_one] using nsum_mono R (g := fun _ => 1)
      (by intro j hj; rw [ci j (subR hj)]; exact target_le i j)
  exact Nat.le_trans h (Nat.add_le_add hr (nsum_mem_bound L S nd))


theorem bound_dirty_sets (L R S : List V) (B C : Matrix V) (nd : L.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (binC : ∀ i j, C i j ≤ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (loopB : ∀ i, B i i = 0) (loopC : ∀ i, C i i = 0)
    (n2 : 2 ≤ L.length) (nmod : L.length % 4 ≠ 1)
    (subR : R ⊆ L) (subS : S ⊆ L)
    (cleanR : ∀ i ∈ L, i ∉ R → RowClean L B C i)
    (cleanS : ∀ i ∈ L, i ∉ S → ColClean L B C i) :
    L.length ≤ 18*((R.length+S.length)*(R.length+S.length))+21*(R.length+S.length)+6 := by
  let p : V → Bool := fun u => decide (u ∈ R ∨ u ∈ S)
  let U := L.filter (fun u => !p u)
  let T := L.filter p
  let d := R.length+S.length
  have subU : U ⊆ L := by intro i hi; exact (List.mem_filter.mp hi).1
  have subT : T ⊆ L := by intro i hi; exact (List.mem_filter.mp hi).1
  have ndU : U.Nodup := List.Pairwise.filter _ nd
  have ndT : T.Nodup := List.Pairwise.filter _ nd
  have Uoutside : ∀ i ∈ U, i ∉ R ∧ i ∉ S := by
    intro i hi
    have hh := (List.mem_filter.mp hi).2
    simp [p] at hh
    exact hh
  have tbound : T.length ≤ d := by
    have sub : T ⊆ R++S := by
      intro i hi
      have hh := (List.mem_filter.mp hi).2
      exact List.mem_append.mpr (of_decide_eq_true hh)
    simpa [d] using ndT.length_le_of_subset sub
  have part : T.length+U.length=L.length := by
    have h := nsum_partition L p (fun _ => 1)
    simpa [T,U] using h
  have upper : L.length ≤ 4*(d+1)*(1+4*d)+2*(1+d*d)+d := by
    by_cases empty : U=[]
    · have h : L.length ≤ d := by simp [empty] at part; omega
      omega
    obtain ⟨u,hu⟩ := List.exists_mem_of_ne_nil U empty
    have uR := cleanR u (subU hu) (Uoutside u hu).1
    have uS := col_to_row L B C symB symC (cleanS u (subU hu) (Uoutside u hu).2)
    let r := degree L B u
    let s := degree L C u
    have rpos : 0 < r := row_clean_positive L B C nd n2 (subU hu) uR
    have reven : ∃ k, r=2*k := row_clean_even L B C nd symC loopB loopC (subU hu) uR
    have seven : ∃ k, s=2*k := row_clean_even L C B nd symB loopC loopB (subU hu) uS
    have regR : ∀ i ∈ L, i ∉ R → degree L B i = r := by
      intro i hi hn
      exact row_clean_regular L B C nd symB symC hi (subU hu) (cleanR i hi hn) uR
    have regS : ∀ i ∈ L, i ∉ S → degree L C i = s := by
      intro i hi hn
      exact row_clean_regular L C B nd symC symB hi (subU hu) (col_to_row L B C symB symC (cleanS i hi hn)) uS
    have domB : ∀ i ∈ L, i ∉ R → ∃ w ∈ S, B i w = 1 := by
      intro i hi hn
      exact core_domination L S B C nd binB nmod s seven regS hi (cleanR i hi hn)
        (row_clean_even L B C nd symC loopB loopC hi (cleanR i hi hn))
    have domC : ∀ i ∈ L, i ∉ S → ∃ w ∈ R, C i w = 1 := by
      intro i hi hn
      have ci := col_to_row L B C symB symC (cleanS i hi hn)
      exact core_domination L R C B nd binC nmod r reven regR hi ci
        (row_clean_even L C B nd symB loopC loopB hi ci)
    have tpos : 0<T.length := by
      obtain ⟨w,hw,_⟩ := domB u (subU hu) (Uoutside u hu).1
      have hmem : w∈T := List.mem_filter.mpr ⟨subS hw, by simp [p,hw]⟩
      apply List.length_pos_iff.mpr
      intro h; rw [h] at hmem; exact List.not_mem_nil hmem
    have rb : r ≤ d := clean_degree_bound L R S B C nd binB subR domC uR
    have sb : s ≤ d := by
      have h := clean_degree_bound L S R C B nd binC subS domB uS
      simpa [d,Nat.add_comm] using h
    have esplit : ∀ i j, entry U B C i j+entry T B C i j=entry L B C i j := by
      intro i j
      have h := nsum_partition L p (fun w => B i w*C w j)
      exact (Nat.add_comm _ _).trans h
    have dsplit : ∀ (D : Matrix V) i, degree U D i+degree T D i=degree L D i := by
      intro D i
      have h := nsum_partition L p (D i)
      exact (Nat.add_comm _ _).trans h
    have exactUU : ∀ i ∈ U, ∀ j ∈ U, entry U B C i j+entry T B C i j=target i j := by
      intro i hi j hj
      exact (esplit i j).trans (cleanR i (subU hi) (Uoutside i hi).1 j (subU hj))
    have crossTU : ∀ a ∈ T, ∀ v ∈ U, entry U B C a v ≤ 1 := by
      intro a ha v hv
      have h := (esplit a v).trans (cleanS v (subU hv) (Uoutside v hv).2 a (subT ha))
      have ht := target_le a v
      omega
    have crossUT : ∀ v ∈ U, ∀ a ∈ T, entry U B C v a ≤ 1 := by
      intro v hv a ha
      have h := (esplit v a).trans (cleanR v (subU hv) (Uoutside v hv).1 a (subT ha))
      have ht := target_le v a
      omega
    have br : ∀ i ∈ U, degree U B i+degree T B i=r := by
      intro i hi
      exact (dsplit B i).trans (regR i (subU hi) (Uoutside i hi).1)
    have cs : ∀ i ∈ U, degree U C i≤s := by
      intro i hi
      have h := (dsplit C i).trans (regS i (subU hi) (Uoutside i hi).2)
      omega
    have bulk := bulk_bound U T B C ndU binB binC symB symC exactUU crossTU crossUT r s rpos tpos br cs
    have b1 : 4*(T.length+1)*(1+4*T.length) ≤ 4*(d+1)*(1+4*d) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left 4 (Nat.add_le_add_right tbound 1)) (Nat.add_le_add_left (Nat.mul_le_mul_left 4 tbound) 1)
    have b2 : 2*(1+r*s) ≤ 2*(1+d*d) := Nat.mul_le_mul_left 2 (Nat.add_le_add_left (Nat.mul_le_mul rb sb) 1)
    omega
  have eq : 4*(d+1)*(1+4*d)+2*(1+d*d)+d = 18*(d*d)+21*d+6 := by grind
  rw [eq] at upper
  exact upper

-- Literal ordered matrix discrepancies (including diagonal entries).
def matrixErrors (L : List V) (B C : Matrix V) : List (V × V) :=
  (L.flatMap (fun i => L.map (fun j => (i,j)))).filter
    (fun p => decide (entry L B C p.1 p.2 ≠ target p.1 p.2))

def badRows (L : List V) (B C : Matrix V) : List V :=
  L.filter (fun i => L.any (fun j => decide (entry L B C i j ≠ target i j)))

def badCols (L : List V) (B C : Matrix V) : List V :=
  L.filter (fun j => L.any (fun i => decide (entry L B C i j ≠ target i j)))

theorem matrixErrors_nodup (L : List V) (B C : Matrix V) (nd : L.Nodup) :
    (matrixErrors L B C).Nodup := by
  unfold matrixErrors List.Nodup
  apply List.Pairwise.filter
  apply List.pairwise_flatMap.mpr
  constructor
  · intro a _
    apply List.Pairwise.map
    · intro v w (ne : v ≠ w) eq
      exact ne (congrArg Prod.snd eq)
    · exact nd
  · apply List.Pairwise.imp
    · intro a b (ne : a ≠ b) x hx y hy eq
      obtain ⟨v,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨w,_,rfl⟩ := List.mem_map.mp hy
      exact ne (congrArg Prod.fst eq)
    · exact nd

theorem error_mem (L : List V) (B C : Matrix V) {i j : V} (hi : i ∈ L) (hj : j ∈ L)
    (hne : entry L B C i j ≠ target i j) : (i,j) ∈ matrixErrors L B C := by
  apply List.mem_filter.mpr
  exact ⟨List.mem_flatMap.mpr ⟨i,hi,List.mem_map.mpr ⟨j,hj,rfl⟩⟩, decide_eq_true hne⟩

theorem badRows_bound (L : List V) (B C : Matrix V) (nd : L.Nodup) :
    (badRows L B C).length ≤ (matrixErrors L B C).length := by
  have sub : badRows L B C ⊆ (matrixErrors L B C).map Prod.fst := by
    intro i hi
    obtain ⟨hi,h⟩ := List.mem_filter.mp hi
    obtain ⟨j,hj,hne⟩ := List.any_eq_true.mp h
    exact List.mem_map.mpr ⟨(i,j),error_mem L B C hi hj (of_decide_eq_true hne),rfl⟩
  have hnd : (badRows L B C).Nodup := by unfold badRows; exact List.Pairwise.filter _ nd
  have h := hnd.length_le_of_subset sub
  rw [List.length_map] at h
  exact h

theorem badCols_bound (L : List V) (B C : Matrix V) (nd : L.Nodup) :
    (badCols L B C).length ≤ (matrixErrors L B C).length := by
  have sub : badCols L B C ⊆ (matrixErrors L B C).map Prod.snd := by
    intro j hj
    obtain ⟨hj,h⟩ := List.mem_filter.mp hj
    obtain ⟨i,hi,hne⟩ := List.any_eq_true.mp h
    exact List.mem_map.mpr ⟨(i,j),error_mem L B C hi hj (of_decide_eq_true hne),rfl⟩
  have hnd : (badCols L B C).Nodup := by unfold badCols; exact List.Pairwise.filter _ nd
  have h := hnd.length_le_of_subset sub
  rw [List.length_map] at h
  exact h

theorem outside_badRows (L : List V) (B C : Matrix V) {i : V} (hi : i ∈ L)
    (hn : i ∉ badRows L B C) : RowClean L B C i := by
  intro j hj
  apply Classical.byContradiction
  intro he
  exact hn (List.mem_filter.mpr ⟨hi,List.any_eq_true.mpr ⟨j,hj,decide_eq_true he⟩⟩)

theorem outside_badCols (L : List V) (B C : Matrix V) {j : V} (hj : j ∈ L)
    (hn : j ∉ badCols L B C) : ColClean L B C j := by
  intro i hi
  apply Classical.byContradiction
  intro he
  exact hn (List.mem_filter.mpr ⟨hj,List.any_eq_true.mpr ⟨i,hi,decide_eq_true he⟩⟩)

-- Fully quantified natural-entry matrix theorem. The vertex list is duplicate-free;
-- all adjacency entries are 0 or 1. No symmetry of their product is assumed.
theorem clique_error_bound (L : List V) (B C : Matrix V) (nd : L.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (binC : ∀ i j, C i j ≤ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (loopB : ∀ i, B i i = 0) (loopC : ∀ i, C i i = 0)
    (n2 : 2 ≤ L.length) (nmod : L.length % 4 ≠ 1) :
    let e := (matrixErrors L B C).length
    L.length ≤ 72*(e*e)+42*e+6 := by
  let R := badRows L B C
  let S := badCols L B C
  let e := (matrixErrors L B C).length
  let d := R.length+S.length
  have subR : R ⊆ L := by intro i hi; exact (List.mem_filter.mp hi).1
  have subS : S ⊆ L := by intro i hi; exact (List.mem_filter.mp hi).1
  have h := bound_dirty_sets L R S B C nd binB binC symB symC loopB loopC n2 nmod subR subS
    (fun i hi hn => outside_badRows L B C hi hn) (fun j hj hn => outside_badCols L B C hj hn)
  have rbound : R.length ≤ e := badRows_bound L B C nd
  have sbound : S.length ≤ e := badCols_bound L B C nd
  have dbound : d≤2*e := by unfold d; omega
  have h1 : 18*(d*d) ≤ 18*((2*e)*(2*e)) := Nat.mul_le_mul_left 18 (Nat.mul_le_mul dbound dbound)
  have h2 : 21*d ≤ 21*(2*e) := Nat.mul_le_mul_left 21 dbound
  have h3 : 18*((2*e)*(2*e))+21*(2*e)+6 = 72*(e*e)+42*e+6 := by grind
  change L.length ≤ 72*(e*e)+42*e+6
  change L.length ≤ 18*(d*d)+21*d+6 at h
  omega

-- A direct Boolean adjacency-matrix specialization on exactly n vertices.
def literalErrors {n : Nat} (B C : Fin n → Fin n → Bool) : List (Fin n × Fin n) :=
  matrixErrors (List.finRange n) (fun i j => bit (B i j)) (fun i j => bit (C i j))

theorem literal_clique_error_bound {n : Nat} (B C : Fin n → Fin n → Bool)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (loopB : ∀ i, B i i = false) (loopC : ∀ i, C i i = false)
    (n2 : 2 ≤ n) (nmod : n % 4 ≠ 1) :
    let e := (literalErrors B C).length
    n ≤ 72*(e*e)+42*e+6 := by
  have h := clique_error_bound (List.finRange n) (fun i j => bit (B i j)) (fun i j => bit (C i j))
    (List.nodup_finRange n)
    (by intro i j; unfold bit; split <;> omega)
    (by intro i j; unfold bit; split <;> omega)
    (fun i j => congrArg bit (symB i j)) (fun i j => congrArg bit (symC i j))
    (by intro i; simp [bit,loopB i]) (by intro i; simp [bit,loopC i])
    (by simpa using n2) (by simpa using nmod)
  simpa [literalErrors] using h

-- Explicit equivalence between the natural matrix product and witness counting.
theorem nsum_bits_countP (L : List V) (b c : V → Bool) :
    nsum L (fun w => bit (b w)*bit (c w)) = L.countP (fun w => b w && c w) := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    rw [nsum_cons, ih, List.countP_cons]
    cases hb : b a <;> cases hc : c a <;> simp [bit,hb,hc] <;> omega

theorem literal_error_iff {n : Nat} (B C : Fin n → Fin n → Bool) (i j : Fin n) :
    (i,j) ∈ literalErrors B C ↔
      (List.finRange n).countP (fun w => B i w && C w j) ≠ target i j := by
  have h : entry (List.finRange n) (fun u v => bit (B u v)) (fun u v => bit (C u v)) i j =
      (List.finRange n).countP (fun w => B i w && C w j) := nsum_bits_countP _ (B i) (fun w => C w j)
  constructor
  · intro hm
    have hb := (List.mem_filter.mp hm).2
    have hn := of_decide_eq_true hb
    rwa [h] at hn
  · intro hn
    apply error_mem _ _ _ (List.mem_finRange i) (List.mem_finRange j)
    rwa [h]

theorem literalErrors_nodup {n : Nat} (B C : Fin n → Fin n → Bool) :
    (literalErrors B C).Nodup := matrixErrors_nodup _ _ _ (List.nodup_finRange n)

theorem clique_error_positive (L : List V) (B C : Matrix V) (nd : L.Nodup)
    (binB : ∀ i j, B i j ≤ 1) (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (loopB : ∀ i, B i i = 0) (loopC : ∀ i, C i i = 0)
    (n2 : 2 ≤ L.length) (nmod : L.length % 4 ≠ 1) : 0 < (matrixErrors L B C).length := by
  apply Nat.pos_of_ne_zero
  intro hz
  have he := List.length_eq_zero_iff.mp hz
  have cleanR : ∀ i ∈ L, RowClean L B C i := by
    intro i hi j hj
    apply Classical.byContradiction
    intro hn
    have hm := error_mem L B C hi hj hn
    rw [he] at hm
    exact List.not_mem_nil hm
  have cleanS : ∀ j ∈ L, ColClean L B C j := by
    intro j hj i hi
    exact cleanR i hi j hj
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil L (by intro h; simp [h] at n2)
  have cs := col_to_row L B C symB symC (cleanS i hi)
  let s := degree L C i
  have reg : ∀ j ∈ L, j ∉ ([] : List V) → degree L C j = s := by
    intro j hj _
    exact row_clean_regular L C B nd symC symB hj hi (col_to_row L B C symB symC (cleanS j hj)) cs
  obtain ⟨w,hw,_⟩ := core_domination L [] B C nd binB nmod s
    (row_clean_even L C B nd symB loopC loopB hi cs) reg hi (cleanR i hi)
    (row_clean_even L B C nd symC loopB loopC hi (cleanR i hi))
  exact List.not_mem_nil hw

theorem literal_clique_lower_constant {n : Nat} (B C : Fin n → Fin n → Bool)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (loopB : ∀ i, B i i = false) (loopC : ∀ i, C i i = false)
    (n2 : 2 ≤ n) (nmod : n % 4 ≠ 1) :
    let e := (literalErrors B C).length
    n ≤ 120*(e*e) := by
  let e := (literalErrors B C).length
  have ep : 0<e := clique_error_positive (List.finRange n)
    (fun i j => bit (B i j)) (fun i j => bit (C i j)) (List.nodup_finRange n)
    (by intro i j; unfold bit; split <;> omega)
    (fun i j => congrArg bit (symB i j)) (fun i j => congrArg bit (symC i j))
    (by intro i; simp [bit,loopB i]) (by intro i; simp [bit,loopC i])
    (by simpa using n2) (by simpa using nmod)
  have h := literal_clique_error_bound B C symB symC loopB loopC n2 nmod
  change n ≤ 72*(e*e)+42*e+6 at h
  have h1 : e≤e*e := by simpa using Nat.mul_le_mul_right e (show 1≤e by omega)
  have h2 : 1≤e*e := by omega
  change n≤120*(e*e)
  omega

#print axioms MPFClique14.literal_error_iff
#print axioms MPFClique14.literalErrors_nodup
#print axioms MPFClique14.clique_error_positive
#print axioms MPFClique14.literal_clique_lower_constant
#print axioms MPFClique14.span_diagonal_bound
#print axioms MPFClique14.bulk_bound
#print axioms MPFClique14.bound_dirty_sets
#print axioms MPFClique14.matrixErrors_nodup
#print axioms MPFClique14.clique_error_bound
#print axioms MPFClique14.literal_clique_error_bound

end MPFClique14
set_option linter.unusedSimpArgs true
/- END MPFClique14.lean -/

/- BEGIN CliqueReciprocityDirector.lean; SHA256 64a0c9bef91e4873e9af3461ae1ddcb24b6d9b9113d108c7d9262d7881e46157 -/
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
namespace CliqueReciprocityDirector

variable {V : Type} [DecidableEq V]

def isum (xs : List V) (f : V → Int) : Int :=
  match xs with
  | [] => 0
  | x :: tail => f x + isum tail f

theorem isum_congr (xs : List V) (f g : V → Int)
    (h : ∀ x ∈ xs, f x = g x) : isum xs f = isum xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [isum]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem isum_add (xs : List V) (f g : V → Int) :
    isum xs (fun x => f x + g x) = isum xs f + isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih]; omega

theorem isum_sub (xs : List V) (f g : V → Int) :
    isum xs (fun x => f x - g x) = isum xs f - isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih]; omega

theorem isum_mul_left (xs : List V) (c : Int) (f : V → Int) :
    isum xs (fun x => c * f x) = c * isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih, Int.mul_add]

theorem isum_mul_right (xs : List V) (c : Int) (f : V → Int) :
    isum xs (fun x => f x * c) = isum xs f * c := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih, Int.add_mul]

theorem isum_swap (xs ys : List V) (f : V → V → Int) :
    isum xs (fun x => isum ys (fun y => f x y)) =
    isum ys (fun y => isum xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    have hz : isum ys (fun _ => 0) = 0 := by
      induction ys with
      | nil => rfl
      | cons a ys ih => simp only [isum, Int.zero_add, ih]
    simpa only [isum] using hz.symm
  | cons a xs ih =>
    simp only [isum]
    rw [isum_add, ih]

theorem isum_one (xs : List V) : isum xs (fun _ => 1) = (xs.length : Int) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [isum, ih, List.length_cons]; omega

theorem isum_zero (xs : List V) : isum xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [isum, ih]

theorem isum_delta (xs : List V) (a : V) (f : V → Int) (nd : xs.Nodup) :
    isum xs (fun x => if x = a then f x else 0) = if a ∈ xs then f a else 0 := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp nd
    simp only [isum, ih hnd.2]
    by_cases h : x = a
    · subst x
      simp [hnd.1]
    · have h' : a ≠ x := Ne.symm h
      by_cases ha : a ∈ xs <;> simp [h, h', ha]

def prod (xs : List V) (B C : V → V → Int) (u v : V) : Int :=
  isum xs (fun w => B u w * C w v)
def deg (xs : List V) (B : V → V → Int) (u : V) : Int :=
  isum xs (B u)
def target (u v : V) : Int := if u = v then 0 else 1

def err (xs : List V) (B C : V → V → Int) (u v : V) : Int :=
  prod xs B C u v - target u v

theorem target_eq (u v : V) : target u v = 1 - (if u = v then 1 else 0) := by
  by_cases h : u = v <;> simp [target, h]

theorem target_sym (u v : V) : target u v = target v u := by
  by_cases h : u = v
  · subst v; rfl
  · simp [target, h, Ne.symm h]

theorem target_left (xs : List V) (C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (symC : ∀ i j, C i j = C j i) :
    isum xs (fun w => target w u * C w v) = deg xs C v - C u v := by
  calc
    _ = isum xs (fun w => C w v - (if w = u then C w v else 0)) := by
      apply isum_congr; intro w hw; by_cases h : w = u <;> simp [target, h]
    _ = isum xs (fun w => C w v) - C u v := by
      rw [isum_sub, isum_delta xs u (fun w => C w v) nd]; simp [hu]
    _ = _ := by
      unfold deg
      congr 1
      apply isum_congr; intro w hw; exact symC w v

theorem target_right (xs : List V) (C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) :
    isum xs (fun w => C u w * target w v) = deg xs C u - C u v := by
  calc
    _ = isum xs (fun w => C u w - (if w = v then C u w else 0)) := by
      apply isum_congr; intro w hw; by_cases h : w = v <;> simp [target, h]
    _ = _ := by rw [isum_sub, isum_delta xs v (C u) nd]; simp [hv, deg]

theorem transpose_prod (xs : List V) (B C : V → V → Int) (u v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    prod xs B C u v = prod xs C B v u := by
  unfold prod
  apply isum_congr; intro w hw
  rw [symB u w, symC w v, Int.mul_comm]

theorem commutatorC (xs : List V) (B C : V → V → Int) (u v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    isum xs (fun w => prod xs B C w u * C w v) =
    isum xs (fun w => C u w * prod xs B C w v) := by
  calc
    _ = isum xs (fun w => isum xs (fun z => B w z * C z u * C w v)) := by
      apply isum_congr; intro w hw; exact (isum_mul_right xs (C w v) (fun z => B w z * C z u)).symm
    _ = isum xs (fun z => isum xs (fun w => B w z * C z u * C w v)) := isum_swap xs xs _
    _ = isum xs (fun z => C u z * prod xs B C z v) := by
      apply isum_congr; intro z hz
      rw [prod, ← isum_mul_left]
      apply isum_congr; intro w hw
      rw [symB w z, symC z u]
      rw [Int.mul_comm (B z w) (C u z), Int.mul_assoc]

/-- At every clean column u, the error column at v records exactly the degree defect. -/
theorem column_defect (xs : List V) (B C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hv : v ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (clean : ∀ w ∈ xs, prod xs B C w u = target w u) :
    isum xs (fun w => C u w * err xs B C w v) = deg xs C v - deg xs C u := by
  have h := commutatorC xs B C u v symB symC
  have hl : isum xs (fun w => prod xs B C w u * C w v) =
      isum xs (fun w => target w u * C w v) := by
    apply isum_congr; intro w hw; rw [clean w hw]
  rw [hl, target_left xs C u v nd hu symC] at h
  unfold err
  calc
    _ = isum xs (fun w => C u w * prod xs B C w v - C u w * target w v) := by
      apply isum_congr; intro w hw; rw [Int.mul_sub]
    _ = _ := by rw [isum_sub, ← h, target_right xs C u v nd hv]; omega

theorem row_sum (xs : List V) (B C : V → V → Int) (u : V) :
    isum xs (fun v => prod xs B C u v) = isum xs (fun w => B u w * deg xs C w) := by
  unfold prod deg
  rw [isum_swap]
  apply isum_congr; intro w hw
  exact isum_mul_left xs (B u w) (C w)

theorem sum_target (xs : List V) (u : V) (nd : xs.Nodup) (hu : u ∈ xs) :
    isum xs (target u) = (xs.length : Int) - 1 := by
  have h : isum xs (target u) = isum xs (fun v => 1 - (if v = u then 1 else 0)) := by
    apply isum_congr; intro v hv; rw [target_sym, target_eq]
  rw [h, isum_sub, isum_one, isum_delta xs u (fun _ => 1) nd]; simp [hu]

/-- Literal reverse-error identity for any symmetric integer matrices; no graph assumptions yet. -/
theorem reverse_error_identity (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanR : ∀ v ∈ xs, prod xs B C u v = target u v)
    (cleanC : ∀ v ∈ xs, prod xs B C v u = target v u) :
    (xs.length : Int) - 1 - deg xs B u * deg xs C u =
      isum xs (fun b => isum xs (fun a => B u b * C u a * err xs B C a b)) := by
  have hr : isum xs (fun v => prod xs B C u v) = isum xs (target u) :=
    isum_congr xs _ _ cleanR
  rw [row_sum, sum_target xs u nd hu] at hr
  calc
    _ = isum xs (fun b => B u b * (deg xs C b - deg xs C u)) := by
      rw [← hr]
      change _ - isum xs (B u) * deg xs C u = _
      rw [← isum_mul_right xs (deg xs C u) (B u), ← isum_sub]
      apply isum_congr; intro b hb; rw [Int.mul_sub]
    _ = _ := by
      apply isum_congr; intro b hb
      rw [← column_defect xs B C u b nd hu hb symB symC cleanC, ← isum_mul_left]
      apply isum_congr; intro a ha; rw [Int.mul_assoc]

theorem even_double_sum (xs : List V) (F : V → V → Int)
    (sym : ∀ a b, F a b = F b a) (diag : ∀ a, F a a = 0) :
    ∃ k : Int, isum xs (fun a => isum xs (F a)) = 2*k := by
  induction xs with
  | nil => exact ⟨0, by simp [isum]⟩
  | cons a xs ih =>
    obtain ⟨k, hk⟩ := ih
    have hs : isum xs (fun b => F b a) = isum xs (F a) := by
      apply isum_congr; intro b hb; exact sym b a
    refine ⟨isum xs (F a) + k, ?_⟩
    simp only [isum]
    rw [isum_add, hs, hk, diag]; omega

/-- Exact clique row forces even degree in its first symmetric loopless factor. -/
theorem clean_degree_even (xs : List V) (B C : V → V → Int) (u : V)
    (symC : ∀ i j, C i j = C j i) (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (clean : ∀ v ∈ xs, prod xs B C u v = target u v) :
    ∃ k : Int, deg xs B u = 2*k := by
  let F : V → V → Int := fun a b => B u a * B u b * C b a
  have hs : ∀ a b, F a b = F b a := by
    intro a b; unfold F; rw [symC b a, Int.mul_comm (B u a) (B u b)]
  have hd : ∀ a, F a a = 0 := by intro a; simp [F, diagC]
  obtain ⟨k, hk⟩ := even_double_sum xs F hs hd
  have h : isum xs (fun a => isum xs (F a)) = deg xs B u := by
    calc
      _ = isum xs (fun a => B u a * prod xs B C u a) := by
        apply isum_congr; intro a ha; rw [prod, ← isum_mul_left]
        apply isum_congr; intro b hb; simp only [F, Int.mul_assoc]
      _ = _ := by
        unfold deg
        apply isum_congr; intro a ha; rw [clean a ha]
        by_cases he : u = a
        · subst a; simp [target, diagB]
        · simp [target, he]
  exact ⟨k, h.symm.trans hk⟩

theorem parity_nonzero (n : Nat) (r s : Int) (hr : ∃ k, r=2*k) (hs : ∃ k, s=2*k)
    (hn : n % 4 ≠ 1) : (n : Int)-1-r*s ≠ 0 := by
  obtain ⟨a, rfl⟩ := hr; obtain ⟨b, rfl⟩ := hs
  have h : (2*a)*(2*b) = 4*(a*b) := by
    rw [Int.mul_assoc, ← Int.mul_assoc a 2 b, Int.mul_comm a 2, Int.mul_assoc, ← Int.mul_assoc 2 2 (a*b)]
    rfl
  rw [h]; omega

/-- Every doubly clean vertex meets a reversed, nonzero error through a two-step witness. -/
theorem reverse_error_witness (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (cleanR : ∀ v ∈ xs, prod xs B C u v = target u v)
    (cleanC : ∀ v ∈ xs, prod xs B C v u = target v u) :
    ∃ a ∈ xs, ∃ b ∈ xs, B u b * C u a * err xs B C a b ≠ 0 := by
  have hr := clean_degree_even xs B C u symC diagB diagC cleanR
  have hc : ∀ v ∈ xs, prod xs C B u v = target u v := by
    intro v hv; rw [transpose_prod xs C B u v symC symB, cleanC v hv, target_sym]
  have hs := clean_degree_even xs C B u symB diagC diagB hc
  have h := reverse_error_identity xs B C u nd hu symB symC cleanR cleanC
  have hne := parity_nonzero xs.length (deg xs B u) (deg xs C u) hr hs hn
  by_cases hex : ∃ a ∈ xs, ∃ b ∈ xs, B u b * C u a * err xs B C a b ≠ 0
  · exact hex
  exfalso
  have hnex : ∀ a ∈ xs, ∀ b ∈ xs, B u b * C u a * err xs B C a b = 0 := by
    intro a ha b hb
    by_cases hz : B u b * C u a * err xs B C a b = 0
    · exact hz
    · exact False.elim (hex ⟨a, ha, b, hb, hz⟩)
  have hz : isum xs (fun b => isum xs (fun a => B u b * C u a * err xs B C a b)) = 0 := by
    calc
      _ = isum xs (fun _ => 0) := by
        apply isum_congr; intro b hb
        calc
          _ = isum xs (fun _ => 0) := by apply isum_congr; intro a ha; exact hnex a ha b hb
          _ = 0 := isum_zero xs
      _ = 0 := isum_zero xs
  exact hne (h.trans hz)

/-- Bound obtained by grouping ordered errors into single, reciprocal and diagonal classes. -/
theorem pair_count_bound (n x y z q M : Nat)
    (h : n ≤ 3*x + 2*y + q + z) (hq : q ≤ 2*M*y) (_hm : 1 ≤ M) :
    n ≤ max 3 (M+1) * (x+2*y+z) := by
  have h1 : 3 ≤ max 3 (M+1) := Nat.le_max_left _ _
  have h2 : M+1 ≤ max 3 (M+1) := Nat.le_max_right _ _
  have hx := Nat.mul_le_mul_right x h1
  have hy := Nat.mul_le_mul_right (2*y) h2
  have hz := Nat.mul_le_mul_right z h1
  rw [Nat.mul_comm 2 M, Nat.mul_assoc] at hq
  simp only [Nat.mul_add, Nat.add_mul] at hx hy hz ⊢
  omega

/-- The same grouping yields the absolute-error lower bound. -/
theorem absolute_count_bound (n x y z q a b c : Nat)
    (h : n ≤ 3*x + 2*y + q + z)
    (ha : x ≤ a) (hb : 2*y ≤ b) (hc : z ≤ c) (hq : q ≤ 2*y + b) :
    n ≤ 3*(a+b+c) := by omega

/-- For missing-only off-diagonal discrepancies, each clean vertex needs k witnesses. -/
theorem missing_count_bound (n x y z m k : Nat)
    (h : n ≤ m + 2*x + 2*y + z) (hm : k*m ≤ x) :
    k*n ≤ (2*k+1)*(x+2*y+z) := by
  have hh := Nat.mul_le_mul_left k h
  simp only [Nat.mul_add, Nat.add_mul] at hh ⊢
  have hx : k * (2*x) = 2*(k*x) := by rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
  rw [hx] at hh
  simp only [Nat.mul_assoc] at *
  omega

/-- Negative degree defect has the residue-specific magnitude 1,3,2. -/
theorem missing_defect (n : Nat) (r s : Int) (hr : ∃ k, r=2*k) (hs : ∃ k, s=2*k)
    (hn : n % 4 ≠ 1) (h : (n : Int)-1-r*s ≤ 0) :
    (if n % 4 = 0 then 1 else if n % 4 = 2 then 3 else 2) ≤ r*s+1-(n : Int) := by
  obtain ⟨a, rfl⟩ := hr; obtain ⟨b, rfl⟩ := hs
  have hp : (2*a)*(2*b) = 4*(a*b) := by
    rw [Int.mul_assoc, ← Int.mul_assoc a 2 b, Int.mul_comm a 2, Int.mul_assoc, ← Int.mul_assoc 2 2 (a*b)]
    rfl
  rw [hp] at h ⊢
  by_cases h0 : n % 4 = 0
  · simp only [h0, ite_true]
    omega
  · by_cases h2 : n % 4 = 2
    · simp only [h2, ite_true]
      omega
    · simp only [h2, ite_false]
      omega

#print axioms reverse_error_identity
#print axioms clean_degree_even
#print axioms parity_nonzero
#print axioms reverse_error_witness
#print axioms pair_count_bound
#print axioms absolute_count_bound
#print axioms missing_count_bound
#print axioms missing_defect
end CliqueReciprocityDirector
/- END CliqueReciprocityDirector.lean -/

/- BEGIN CliqueCover128.lean; SHA256 c28037c505529ea85a7f5fbfcf264c6aec0b4322f44dad54490885bf767f879e -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueCover128
open CliqueReciprocityDirector
variable {V : Type} [DecidableEq V]

theorem isum_nonneg (xs : List V) (f : V → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [isum]
    omega

theorem isum_mono (xs : List V) (f g : V → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : isum xs f ≤ isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [isum]
    omega

theorem term_le_isum (xs : List V) (f : V → Int) (u : V)
    (hu : u ∈ xs) (h : ∀ x ∈ xs, 0 ≤ f x) : f u ≤ isum xs f := by
  induction xs with
  | nil => simp at hu
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ f x := fun x hx => h x (by simp [hx])
    simp only [List.mem_cons] at hu
    rcases hu with he | hu
    · subst u
      have hs := isum_nonneg xs f ht
      simp only [isum]
      omega
    · have hs := ih hu ht
      simp only [isum]
      omega

def dsum (xs : List V) (f : V → V → Int) : Int :=
  isum xs (fun a => isum xs (f a))

theorem dsum_add (xs : List V) (f g : V → V → Int) :
    dsum xs (fun a b => f a b + g a b) = dsum xs f + dsum xs g := by
  unfold dsum
  have h : (fun a => isum xs (fun b => f a b + g a b)) =
      (fun a => isum xs (f a) + isum xs (g a)) := by
    funext a
    exact isum_add xs (f a) (g a)
  rw [h, isum_add]

theorem dsum_mul_left (xs : List V) (c : Int) (f : V → V → Int) :
    dsum xs (fun a b => c * f a b) = c * dsum xs f := by
  unfold dsum
  have h : (fun a => isum xs (fun b => c * f a b)) =
      (fun a => c * isum xs (f a)) := by
    funext a
    exact isum_mul_left xs c (f a)
  rw [h, isum_mul_left]

theorem dsum_transpose (xs : List V) (f : V → V → Int) :
    dsum xs (fun a b => f b a) = dsum xs f := by
  exact isum_swap xs xs (fun a b => f b a)

theorem dsum_mono (xs : List V) (f g : V → V → Int)
    (h : ∀ a ∈ xs, ∀ b ∈ xs, f a b ≤ g a b) : dsum xs f ≤ dsum xs g := by
  apply isum_mono
  intro a ha
  exact isum_mono xs _ _ (h a ha)

theorem boolean_nonneg (B : V → V → Int) (hB : ∀ a b, B a b = 0 ∨ B a b = 1)
    (a b : V) : 0 ≤ B a b := by
  rcases hB a b with h | h <;> omega

theorem product_nonneg (xs : List V) (B C : V → V → Int)
    (hB : ∀ a b, B a b = 0 ∨ B a b = 1)
    (hC : ∀ a b, C a b = 0 ∨ C a b = 1) (a b : V) : 0 ≤ prod xs B C a b := by
  apply isum_nonneg
  intro w _
  exact Int.mul_nonneg (boolean_nonneg B hB a w) (boolean_nonneg C hC w b)

def incident (xs : List V) (B C : V → V → Int) (u v : V) : Int :=
  if err xs B C u v ≠ 0 ∨ err xs B C v u ≠ 0 then 1 else 0

def reverseTerm (xs : List V) (B C : V → V → Int) (u a b : V) : Int :=
  if a ≠ b ∧ err xs B C a b ≠ 0 then B u b * C u a else 0

def reverseCharge (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  if a ≠ b ∧ err xs B C a b ≠ 0 then prod xs B C b a else 0

def charge (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  incident xs B C a b + reverseCharge xs B C a b

theorem incident_nonneg (xs : List V) (B C : V → V → Int) (u v : V) :
    0 ≤ incident xs B C u v := by
  unfold incident
  split <;> omega

theorem reverseTerm_nonneg (xs : List V) (B C : V → V → Int)
    (hB : ∀ a b, B a b = 0 ∨ B a b = 1)
    (hC : ∀ a b, C a b = 0 ∨ C a b = 1) (u a b : V) :
    0 ≤ reverseTerm xs B C u a b := by
  unfold reverseTerm
  split
  · exact Int.mul_nonneg (boolean_nonneg B hB u b) (boolean_nonneg C hC u a)
  · omega

/-- A clean diagonal forbids a shared edge in the two simple factors. -/
theorem clean_diagonal_disjoint (xs : List V) (B C : V → V → Int) (u a : V)
    (ha : a ∈ xs) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : prod xs B C u u = 0) : B u a * C u a = 0 := by
  have hs : B u a * C a u ≤ prod xs B C u u :=
    term_le_isum xs (fun w => B u w * C w u) a ha
      (fun w _ => Int.mul_nonneg (boolean_nonneg B hB u w) (boolean_nonneg C hC w u))
  rw [symC a u, clean] at hs
  have hp := Int.mul_nonneg (boolean_nonneg B hB u a) (boolean_nonneg C hC u a)
  omega

/-- Every vertex is charged either to an incident error or to an off-diagonal
reversed two-step witness. The covering premise is derived, not assumed. -/
theorem vertex_cover (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    1 ≤ isum xs (incident xs B C u) + dsum xs (reverseTerm xs B C u) := by
  classical
  have hi0 := isum_nonneg xs (incident xs B C u)
    (fun v _ => incident_nonneg xs B C u v)
  have hw0 : 0 ≤ dsum xs (reverseTerm xs B C u) := by
    apply isum_nonneg
    intro a _
    exact isum_nonneg xs _ (fun b _ => reverseTerm_nonneg xs B C hB hC u a b)
  by_cases bad : ∃ v ∈ xs, err xs B C u v ≠ 0 ∨ err xs B C v u ≠ 0
  · obtain ⟨v, hv, he⟩ := bad
    have ht := term_le_isum xs (incident xs B C u) v hv
      (fun w _ => incident_nonneg xs B C u w)
    have hone : incident xs B C u v = 1 := by simp [incident, he]
    rw [hone] at ht
    omega
  · have cr : ∀ v ∈ xs, prod xs B C u v = target u v := by
      intro v hv
      have hz : err xs B C u v = 0 := by
        by_cases he : err xs B C u v = 0
        · exact he
        · exact False.elim (bad ⟨v, hv, Or.inl he⟩)
      unfold err at hz
      omega
    have cc : ∀ v ∈ xs, prod xs B C v u = target v u := by
      intro v hv
      have hz : err xs B C v u = 0 := by
        by_cases he : err xs B C v u = 0
        · exact he
        · exact False.elim (bad ⟨v, hv, Or.inr he⟩)
      unfold err at hz
      omega
    obtain ⟨a, ha, b, hb, hw⟩ :=
      reverse_error_witness xs B C u nd hu hn symB symC diagB diagC cr cc
    have he : err xs B C a b ≠ 0 := by
      intro hz
      simp [hz] at hw
    have hab : a ≠ b := by
      intro hab
      subst b
      have hd : prod xs B C u u = 0 := by simpa [target] using cr u hu
      have hz := clean_diagonal_disjoint xs B C u a ha symC hB hC hd
      simp [hz] at hw
    have hbu : B u b = 1 := by
      rcases hB u b with hz | ho
      · simp [hz] at hw
      · exact ho
    have hcu : C u a = 1 := by
      rcases hC u a with hz | ho
      · simp [hz] at hw
      · exact ho
    have hone : reverseTerm xs B C u a b = 1 := by
      simp [reverseTerm, hab, he, hbu, hcu]
    have ht := term_le_isum xs (reverseTerm xs B C u a) b hb
      (fun w _ => reverseTerm_nonneg xs B C hB hC u a w)
    rw [hone] at ht
    have hs := term_le_isum xs (fun a => isum xs (reverseTerm xs B C u a)) a ha
      (fun a _ => isum_nonneg xs _ (fun b _ => reverseTerm_nonneg xs B C hB hC u a b))
    change isum xs (reverseTerm xs B C u a) ≤ dsum xs (reverseTerm xs B C u) at hs
    omega

/-- The complete reverse-witness sum is exactly the reverse product charge. -/
theorem reverse_sum (xs : List V) (B C : V → V → Int)
    (symB : ∀ i j, B i j = B j i) :
    isum xs (fun u => dsum xs (reverseTerm xs B C u)) =
      dsum xs (reverseCharge xs B C) := by
  unfold dsum
  rw [isum_swap xs xs]
  apply isum_congr
  intro a _
  rw [isum_swap xs xs]
  apply isum_congr
  intro b _
  by_cases hab : a ≠ b ∧ err xs B C a b ≠ 0
  · simp only [reverseTerm, reverseCharge]
    rw [ite_eq_left hab]
    have hf : (fun x => if a ≠ b ∧ err xs B C a b ≠ 0 then B x b * C x a else 0) =
        (fun x => B x b * C x a) := by
      funext x
      exact ite_eq_left hab
    rw [hf]
    unfold prod
    apply isum_congr
    intro u _
    rw [symB u b]
  · simp only [reverseTerm, reverseCharge]
    rw [ite_eq_right hab]
    have hf : (fun x => if a ≠ b ∧ err xs B C a b ≠ 0 then B x b * C x a else 0) =
        (fun _ => 0) := by
      funext x
      exact ite_eq_right hab
    rw [hf, isum_zero]

/-- Literal global cover for arbitrary simple undirected factors against J-I. -/
theorem global_reverse_cover (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ dsum xs (charge xs B C) := by
  have h := isum_mono xs (fun _ => 1)
    (fun u => isum xs (incident xs B C u) + dsum xs (reverseTerm xs B C u))
    (fun u hu => vertex_cover xs B C u nd hu hn symB symC diagB diagC hB hC)
  rw [isum_one, isum_add, reverse_sum xs B C symB] at h
  change (xs.length : Int) ≤ dsum xs (fun a b => incident xs B C a b + reverseCharge xs B C a b)
  rw [dsum_add]
  exact h

#print axioms global_reverse_cover
#print axioms reverse_sum
#print axioms clean_diagonal_disjoint

def errorIndicator (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  if err xs B C a b ≠ 0 then 1 else 0

def errorMagnitude (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  ((err xs B C a b).natAbs : Int)

def hammingError (xs : List V) (B C : V → V → Int) : Int :=
  dsum xs (errorIndicator xs B C)

def absoluteError (xs : List V) (B C : V → V → Int) : Int :=
  dsum xs (errorMagnitude xs B C)

def pairValue (p q : Int) : Int :=
  (if p ≠ 1 ∨ q ≠ 1 then 2 else 0) +
  (if p ≠ 1 then q else 0) + (if q ≠ 1 then p else 0)

theorem pairValue_absolute (p q : Int) (hp0 : 0 ≤ p) (hq0 : 0 ≤ q) :
    pairValue p q ≤ 3 * (((p - 1).natAbs : Int) + ((q - 1).natAbs : Int)) := by
  by_cases hp : p = 1 <;> by_cases hq : q = 1 <;>
    simp [pairValue, hp, hq] <;> omega

theorem pairValue_bounded (p q M K : Int) (hK : 3 ≤ K) (hM : M + 1 ≤ K)
    (hrec : p ≠ 1 → q ≠ 1 → p ≤ M ∧ q ≤ M) :
    pairValue p q ≤ K * ((if p ≠ 1 then 1 else 0) + (if q ≠ 1 then 1 else 0)) := by
  by_cases hp : p = 1 <;> by_cases hq : q = 1
  · simp [pairValue, hp, hq]
  · simp [pairValue, hp, hq]
    omega
  · simp [pairValue, hp, hq]
    omega
  · have hb := hrec hp hq
    simp [pairValue, hp, hq]
    omega

/-- The two orientations of each off-diagonal error pair obey the exact
absolute-error budget; diagonal entries are handled in the same statement. -/
theorem pair_charge_absolute (xs : List V) (B C : V → V → Int) (a b : V)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    charge xs B C a b + charge xs B C b a ≤
      3 * (errorMagnitude xs B C a b + errorMagnitude xs B C b a) := by
  by_cases hab : a = b
  · subst b
    by_cases hz : prod xs B C a a = 0
    · simp [charge, incident, reverseCharge, errorMagnitude, err, target, hz]
    · simp [charge, incident, reverseCharge, errorMagnitude, err, target, hz]
      omega
  · have hba := Ne.symm hab
    have hp := product_nonneg xs B C hB hC a b
    have hq := product_nonneg xs B C hB hC b a
    have h := pairValue_absolute (prod xs B C a b) (prod xs B C b a) hp hq
    by_cases h1 : prod xs B C a b = 1 <;> by_cases h2 : prod xs B C b a = 1 <;>
      simp [charge, incident, reverseCharge, errorMagnitude, err, target, hab, hba,
        pairValue, Int.sub_eq_zero, h1, h2] at h ⊢ <;> omega

/-- Full literal matrix theorem: ordinary absolute discrepancy from J-I is
at least n/3 at every order not congruent to one modulo four. -/
theorem absolute_error_linear (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ 3 * absoluteError xs B C := by
  have hc := global_reverse_cover xs B C nd hn symB symC diagB diagC hB hC
  have h := dsum_mono xs
    (fun a b => charge xs B C a b + charge xs B C b a)
    (fun a b => 3 * (errorMagnitude xs B C a b + errorMagnitude xs B C b a))
    (fun a _ b _ => pair_charge_absolute xs B C a b hB hC)
  rw [dsum_add, dsum_transpose xs (charge xs B C), dsum_mul_left, dsum_add,
    dsum_transpose xs (errorMagnitude xs B C)] at h
  change dsum xs (charge xs B C) + dsum xs (charge xs B C) ≤
    3 * (absoluteError xs B C + absoluteError xs B C) at h
  omega

#print axioms absolute_error_linear

theorem pair_charge_bounded (xs : List V) (B C : V → V → Int) (a b : V)
    (M K : Int) (hK : 3 ≤ K) (hM : M + 1 ≤ K)
    (hrec : a ≠ b → err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M) :
    charge xs B C a b + charge xs B C b a ≤
      K * (errorIndicator xs B C a b + errorIndicator xs B C b a) := by
  by_cases hab : a = b
  · subst b
    by_cases hz : prod xs B C a a = 0
    · simp [charge, incident, reverseCharge, errorIndicator, err, target, hz]
    · simp [charge, incident, reverseCharge, errorIndicator, err, target, hz]
      omega
  · have hba := Ne.symm hab
    have hscalar : prod xs B C a b ≠ 1 → prod xs B C b a ≠ 1 →
        prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M := by
      intro hp hq
      apply hrec hab
      · simp only [err, target, hab, ite_false]
        omega
      · simp only [err, target, hba, ite_false]
        omega
    have h := pairValue_bounded (prod xs B C a b) (prod xs B C b a) M K hK hM hscalar
    by_cases h1 : prod xs B C a b = 1 <;> by_cases h2 : prod xs B C b a = 1 <;>
      simp [charge, incident, reverseCharge, errorIndicator, err, target, hab, hba,
        pairValue, Int.sub_eq_zero, h1, h2] at h ⊢ <;> omega

/-- Full literal Hamming bound. Only entries in reciprocal off-diagonal error
pairs need the multiplicity cap; single errors may have arbitrary size. -/
theorem bounded_multiplicity_hamming (xs : List V) (B C : V → V → Int) (M : Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hrec : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b →
      err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M) :
    (xs.length : Int) ≤ max 3 (M + 1) * hammingError xs B C := by
  let K : Int := max 3 (M + 1)
  have hK : 3 ≤ K := Int.le_max_left _ _
  have hM : M + 1 ≤ K := Int.le_max_right _ _
  have hc := global_reverse_cover xs B C nd hn symB symC diagB diagC hB hC
  have h := dsum_mono xs
    (fun a b => charge xs B C a b + charge xs B C b a)
    (fun a b => K * (errorIndicator xs B C a b + errorIndicator xs B C b a))
    (fun a ha b hb => pair_charge_bounded xs B C a b M K hK hM (hrec a ha b hb))
  rw [dsum_add, dsum_transpose xs (charge xs B C), dsum_mul_left, dsum_add,
    dsum_transpose xs (errorIndicator xs B C)] at h
  change dsum xs (charge xs B C) + dsum xs (charge xs B C) ≤
    K * (hammingError xs B C + hammingError xs B C) at h
  rw [Int.mul_add] at h
  change (xs.length : Int) ≤ K * hammingError xs B C
  omega

/-- No reciprocal error pair implies the linear Hamming bound without any
multiplicity hypothesis whatsoever. -/
theorem no_reciprocal_hamming (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hrec : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → err xs B C a b = 0 ∨ err xs B C b a = 0) :
    (xs.length : Int) ≤ 3 * hammingError xs B C := by
  have hcap : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b →
      err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ 1 ∧ prod xs B C b a ≤ 1 := by
    intro a ha b hb hab he hf
    rcases hrec a ha b hb hab with hz | hz
    · exact False.elim (he hz)
    · exact False.elim (hf hz)
  have h := bounded_multiplicity_hamming xs B C 1 nd hn symB symC diagB diagC hB hC hcap
  have hk : max (3 : Int) (1 + 1) = 3 := by decide
  rw [hk] at h
  exact h

#print axioms bounded_multiplicity_hamming
#print axioms no_reciprocal_hamming
end CliqueCover128
/- END CliqueCover128.lean -/

/- BEGIN CliqueCore128.lean; SHA256 1d7bede7e0f65a8dbc957422a45dbf80c384841b5f8118cd552c0a8b5e275617 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueCore128
open CliqueReciprocityDirector CliqueCover128
variable {V : Type} [DecidableEq V]

def mask (S : V → Bool) (u : V) : Int := if S u then 1 else 0
def size (xs : List V) (S : V → Bool) : Int := isum xs (mask S)
def cut (xs : List V) (B : V → V → Int) (U H : V → Bool) : Int :=
  dsum xs (fun u a => mask U u * mask H a * B u a)

theorem mask_union (S T : V → Bool) (u : V) :
    mask (fun v => S v || T v) u = mask S u + mask (fun v => T v && !S v) u := by
  cases hs : S u <;> cases ht : T u <;> simp [mask, hs, ht]

theorem cut_union (xs : List V) (B : V → V → Int) (U S T : V → Bool) :
    cut xs B U (fun v => S v || T v) =
      cut xs B U S + cut xs B U (fun v => T v && !S v) := by
  unfold cut
  rw [← dsum_add]
  apply isum_congr
  intro u _
  apply isum_congr
  intro a _
  change mask U u * mask (fun v => S v || T v) a * B u a =
    mask U u * mask S a * B u a + mask U u * mask (fun v => T v && !S v) a * B u a
  rw [mask_union, Int.mul_add, Int.add_mul]

theorem cut_symmetry (xs : List V) (B : V → V → Int) (U D : V → Bool)
    (symB : ∀ i j, B i j = B j i) : cut xs B U D = cut xs B D U := by
  unfold cut dsum
  rw [isum_swap]
  apply isum_congr
  intro a _
  apply isum_congr
  intro u _
  rw [symB u a, Int.mul_comm (mask U u) (mask D a)]

theorem cut_degree_bound (xs : List V) (B : V → V → Int) (U D : V → Bool)
    (r : Int) (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (cap : ∀ a ∈ xs, D a = true → deg xs B a ≤ r) :
    cut xs B U D ≤ r * size xs D := by
  rw [cut_symmetry xs B U D symB]
  unfold cut dsum size
  rw [← isum_mul_left]
  apply isum_mono
  intro a ha
  cases hd : D a with
  | false => simp [mask, hd, isum_zero]
  | true =>
    have hs : isum xs (fun u => mask U u * B a u) ≤ deg xs B a := by
      apply isum_mono
      intro u _
      cases hu : U u with
      | false => simpa [mask, hu] using nonnegB a u
      | true => simp [mask, hu]
    have hc := cap a ha hd
    have he : isum xs (fun u => mask D a * mask U u * B a u) =
        isum xs (fun u => mask U u * B a u) := by simp [mask, hd]
    rw [he]
    have hm : r * mask D a = r := by simp [mask, hd]
    rw [hm]
    omega

theorem difference_size_le (xs : List V) (S T : V → Bool) :
    size xs (fun v => T v && !S v) ≤ size xs T := by
  apply isum_mono
  intro a _
  cases hs : S a <;> cases ht : T a <;> simp [mask, hs, ht]

/-- Literal finite incidence identity behind X-X_B <= r |H_C \\ H_B|.
No clean-vertex or spectral assumptions are used in this combinatorial step. -/
theorem core_incidence_difference (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r : Int)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤
      r * size xs (fun v => HC v && !HB v) := by
  have cap : ∀ a ∈ xs, (HC a && !HB a) = true → deg xs B a ≤ r := by
    intro a ha hd
    cases hb : HB a with
    | false => exact lowB a ha hb
    | true => simp [hb] at hd
  have h := cut_degree_bound xs B U (fun v => HC v && !HB v) r symB nonnegB cap
  rw [cut_union]
  omega

/-- The asymmetric union-core budget with the full other-factor core size. -/
theorem core_incidence_bound (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤ r * size xs HC := by
  have h := core_incidence_difference xs B U HB HC r symB nonnegB lowB
  have hs := difference_size_le xs HB HC
  have hm := Int.mul_le_mul_of_nonneg_left hs hr
  omega

/-- If |H_C| <= e, the exact finite union-core loss is at most r e. -/
theorem core_incidence_error_budget (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r e : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r)
    (hsize : size xs HC ≤ e) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤ r * e := by
  have h := core_incidence_bound xs B U HB HC r hr symB nonnegB lowB
  have hm := Int.mul_le_mul_of_nonneg_left hsize hr
  omega

#print axioms core_incidence_difference
#print axioms core_incidence_bound
#print axioms core_incidence_error_budget

/-- Moving from the union core to H_B loses at most re; if m >= 12e,
the factor-two incidence loss is explicit. -/
theorem core_weight_transfer (r m e X XB : Int) (hr : 0 ≤ r)
    (hm : 12 * e ≤ m) (hX : r * m ≤ 6 * X) (hloss : X - XB ≤ r * e) :
    r * m ≤ 12 * XB := by
  have hscale := Int.mul_le_mul_of_nonneg_left hm hr
  grind

/-- Arithmetic boundary of the large structural branch. Here w is b^2,
but only w >= 1 is needed. The rank-derived scalar premise stays explicit. -/
theorem large_branch_square (e m p w : Int) (he : 1 ≤ e) (hp : 1 ≤ p) (hw : 1 ≤ w)
    (hm : m ≤ 6 * e * p)
    (htrace : m * m * p * w ≤ 1296 * e * e * m * w + 1728 * e * e * e * p) :
    m * m ≤ 9504 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have hp0 : 0 ≤ p := by omega
  have hw0 : 0 ≤ w := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hc : 0 ≤ 1296 * (e * e) * w :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) he2) hw0
  have hscale := Int.mul_le_mul_of_nonneg_right hm hc
  have hd : 0 ≤ 1728 * (e * e * e * p) :=
    Int.mul_nonneg (by decide) (Int.mul_nonneg he3 hp0)
  have hpad := Int.mul_le_mul_of_nonneg_left hw hd
  have hcombined : (m * m) * (p * w) ≤ (9504 * e * e * e) * (p * w) := by
    grind
  exact Int.le_of_mul_le_mul_right hcombined (Int.mul_pos (by omega) (by omega))

/-- Arithmetic boundary of the small structural branch, with the division
by p cleared exactly before applying the lemma. -/
theorem small_branch_square (e m p : Int) (he : 1 ≤ e) (hm0 : 0 ≤ m) (hp : 1 ≤ p)
    (hsmall : m * p ≤ 36 * e * e) (hm : m ≤ 6 * e * p) :
    m * m ≤ 216 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have hc : 0 ≤ 36 * e * e :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) he0) he0
  have h := Int.mul_le_mul hsmall hm hm0 hc
  have hcombined : (m * m) * p ≤ (216 * e * e * e) * p := by grind
  exact Int.le_of_mul_le_mul_right hcombined (by omega)

theorem short_branch_square (e m : Int) (he : 1 ≤ e) (hm0 : 0 ≤ m)
    (hm : m ≤ 12 * e) : m * m ≤ 9504 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hp := Int.mul_self_le_mul_self hm0 hm
  have hcube := Int.mul_le_mul_of_nonneg_left he he2
  grind

/-- Exact polynomial endpoint certificate, avoiding all square-root
rounding: m^2 <= 9504e^3 and t <= 2e imply (m+t)^2 <= 10000e^3. -/
theorem total_square_bound (e m t n : Int) (he : 1 ≤ e) (ht0 : 0 ≤ t)
    (ht : t ≤ 2 * e) (hn : n = m + t)
    (hm2 : m * m ≤ 9504 * e * e * e) : n * n ≤ 10000 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hcube := Int.mul_le_mul_of_nonneg_left he he2
  have ht2 := Int.mul_self_le_mul_self ht0 ht
  have hyoung := Int.sq_nonneg (m - 49 * t)
  have hyid : (m - 49 * t) ^ 2 = m * m - 98 * (m * t) + 2401 * (t * t) := by grind
  have hnid : n * n = m * m + 2 * (m * t) + t * t := by rw [hn]; grind
  have htid : 2 * e * (2 * e) = 4 * (e * e) := by grind
  have hc9504 : 9504 * e * e * e = 9504 * (e * e * e) := by grind
  have hc10000 : 10000 * e * e * e = 10000 * (e * e * e) := by grind
  rw [hyid] at hyoung
  rw [htid] at ht2
  rw [hc9504] at hm2
  simp only [Int.mul_one] at hcube
  rw [hnid, hc10000]
  omega

/-- Any of the three exact scalar branches yields the announced n^2 bound.
The structural/rank reduction supplying the branch is an explicit premise. -/
theorem structural_branch_certificate (e m t n p w : Int)
    (he : 1 ≤ e) (hm0 : 0 ≤ m) (ht0 : 0 ≤ t) (hp : 1 ≤ p) (hw : 1 ≤ w)
    (ht : t ≤ 2 * e) (hn : n = m + t) (hm : m ≤ 6 * e * p)
    (hbranch : m ≤ 12 * e ∨ m * p ≤ 36 * e * e ∨
      m * m * p * w ≤ 1296 * e * e * m * w + 1728 * e * e * e * p) :
    n * n ≤ 10000 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have he3 := Int.mul_nonneg (Int.mul_nonneg he0 he0) he0
  have hsquare : m * m ≤ 9504 * e * e * e := by
    rcases hbranch with hs | hs | hl
    · exact short_branch_square e m he hm0 hs
    · have hsmall := small_branch_square e m p he hm0 hp hs hm
      grind
    · exact large_branch_square e m p w he hp hw hm hl
  exact total_square_bound e m t n he ht0 ht hn hsquare

#print axioms core_weight_transfer
#print axioms large_branch_square
#print axioms small_branch_square
#print axioms short_branch_square
#print axioms total_square_bound
#print axioms structural_branch_certificate
end CliqueCore128
/- END CliqueCore128.lean -/

/- BEGIN CliqueSupport128.lean; SHA256 9dc96c5454fde6c3228ce3fac6166142f2769b0354808423f38ef5f08712f967 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 8000000

namespace CliqueSupport128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128
variable {V : Type} [DecidableEq V]

def CleanAt (xs : List V) (B C : V → V → Int) (u : V) : Prop :=
  (∀ j ∈ xs, prod xs B C u j = target u j) ∧
  (∀ j ∈ xs, prod xs B C j u = target j u)

def CleanOn (xs : List V) (B C : V → V → Int) (U : V → Bool) : Prop :=
  ∀ u ∈ xs, U u = true → CleanAt xs B C u

def innerDegree (xs : List V) (B : V → V → Int) (U : V → Bool) (v : V) : Int :=
  isum xs (fun u => mask U u * B v u)

def rowSupport (xs : List V) (B C : V → V → Int) (a : V) (j : V) : Bool :=
  decide (err xs B C a j ≠ 0)

def degreeDefectSet (xs : List V) (B : V → V → Int) (v a : V) : Bool :=
  decide (deg xs B a ≠ deg xs B v)

theorem mask_nonneg (S : V → Bool) (u : V) : 0 ≤ mask S u := by
  cases h : S u <;> simp [mask, h]

theorem innerDegree_nonneg (xs : List V) (B : V → V → Int) (U : V → Bool) (v : V)
    (nonnegB : ∀ i j, 0 ≤ B i j) : 0 ≤ innerDegree xs B U v := by
  apply isum_nonneg
  intro u _
  exact Int.mul_nonneg (mask_nonneg U u) (nonnegB v u)

theorem exists_term_ne (xs : List V) (f : V → Int) (h : isum xs f ≠ 0) :
    ∃ a ∈ xs, f a ≠ 0 := by
  induction xs with
  | nil => simp [isum] at h
  | cons a xs ih =>
    by_cases ha : f a = 0
    · have ht : isum xs f ≠ 0 := by simpa [isum, ha] using h
      obtain ⟨b, hb, hf⟩ := ih ht
      exact ⟨b, by simp [hb], hf⟩
    · exact ⟨a, by simp, ha⟩

theorem err_transpose (xs : List V) (B C : V → V → Int) (a b : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    err xs C B a b = err xs B C b a := by
  unfold err
  rw [transpose_prod xs C B a b symC symB, target_sym a b]

/-- A clean row gives the literal row-support degree-defect identity. -/
theorem row_degree_defect (xs : List V) (B C : V → V → Int) (u a : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (ha : a ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanR : ∀ j ∈ xs, prod xs B C u j = target u j) :
    isum xs (fun j => err xs B C a j * B u j) = deg xs B a - deg xs B u := by
  have cleanT : ∀ j ∈ xs, prod xs C B j u = target j u := by
    intro j hj
    rw [transpose_prod xs C B j u symC symB, cleanR j hj, target_sym]
  have h := column_defect xs C B u a nd hu ha symC symB cleanT
  calc
    _ = isum xs (fun j => B u j * err xs C B j a) := by
      apply isum_congr
      intro j _
      rw [err_transpose xs B C j a symB symC, Int.mul_comm]
    _ = _ := h

theorem clean_B_degrees_equal (xs : List V) (B C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hv : v ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanU : ∀ j ∈ xs, prod xs B C u j = target u j)
    (cleanV : ∀ j ∈ xs, prod xs B C v j = target v j) : deg xs B u = deg xs B v := by
  have h := row_degree_defect xs B C u v nd hu hv symB symC cleanU
  have hz : isum xs (fun j => err xs B C v j * B u j) = 0 := by
    calc
      _ = isum xs (fun _ => 0) := by
        apply isum_congr
        intro j hj
        simp [err, cleanV j hj]
      _ = 0 := isum_zero xs
  rw [hz] at h
  omega

/-- Every clean vertex meets the error row support of every nonzero
first-factor degree defect. -/
theorem row_support_dominates (xs : List V) (B C : V → V → Int) (u a : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (ha : a ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (cleanR : ∀ j ∈ xs, prod xs B C u j = target u j)
    (hdefect : deg xs B a ≠ deg xs B u) :
    ∃ j ∈ xs, rowSupport xs B C a j = true ∧ B u j = 1 := by
  have h := row_degree_defect xs B C u a nd hu ha symB symC cleanR
  have hne : isum xs (fun j => err xs B C a j * B u j) ≠ 0 := by rw [h]; omega
  obtain ⟨j, hj, hjne⟩ := exists_term_ne xs _ hne
  have he : err xs B C a j ≠ 0 := by
    intro hz
    simp [hz] at hjne
  have hb : B u j = 1 := by
    rcases hB u j with hz | ho
    · simp [hz] at hjne
    · exact ho
  exact ⟨j, hj, by simp [rowSupport, he], hb⟩

/-- A literal domination/product count: a B-dominating set disjoint from
the clean column v has size at least the C-degree of v inside U. -/
theorem domination_product_charge (xs : List V) (B C : V → V → Int)
    (U F : V → Bool) (v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j)
    (dominates : ∀ u ∈ xs, U u = true → ∃ j ∈ xs, F j = true ∧ B u j = 1)
    (cleanC : ∀ j ∈ xs, prod xs B C j v = target j v)
    (disjoint : ∀ j ∈ xs, F j = true → j ≠ v) :
    innerDegree xs C U v ≤ size xs F := by
  have hpoint : ∀ u ∈ xs, mask U u * C v u ≤
      isum xs (fun j => mask F j * B j u * C u v) := by
    intro u hu
    have nonneg : ∀ j ∈ xs, 0 ≤ mask F j * B j u * C u v := by
      intro j _
      exact Int.mul_nonneg (Int.mul_nonneg (mask_nonneg F j) (nonnegB j u)) (nonnegC u v)
    cases hU : U u with
    | false => simpa [mask, hU] using isum_nonneg xs _ nonneg
    | true =>
      obtain ⟨j, hj, hF, hB⟩ := dominates u hu hU
      have h := term_le_isum xs (fun j => mask F j * B j u * C u v) j hj nonneg
      have he : mask F j * B j u * C u v = C v u := by
        rw [symB j u, hB, symC u v]
        simp [mask, hF]
      rw [he] at h
      simpa [mask, hU] using h
  have lower := isum_mono xs (fun u => mask U u * C v u)
    (fun u => isum xs (fun j => mask F j * B j u * C u v)) hpoint
  have total : dsum xs (fun u j => mask F j * B j u * C u v) = size xs F := by
    unfold dsum
    rw [isum_swap]
    apply isum_congr
    intro j hj
    calc
      _ = mask F j * prod xs B C j v := by
        unfold prod
        rw [← isum_mul_left]
        apply isum_congr
        intro u _
        rw [Int.mul_assoc]
      _ = mask F j := by
        cases hF : F j with
        | false => simp [mask, hF]
        | true =>
          have hjv := disjoint j hj hF
          rw [cleanC j hj]
          simp [target, hjv]
  change innerDegree xs C U v ≤ dsum xs (fun u j => mask F j * B j u * C u v) at lower
  rw [total] at lower
  exact lower

theorem rowSupport_size (xs : List V) (B C : V → V → Int) (a : V) :
    size xs (rowSupport xs B C a) = isum xs (errorIndicator xs B C a) := by
  apply isum_congr
  intro j _
  by_cases h : err xs B C a j = 0 <;> simp [mask, rowSupport, errorIndicator, h]

/-- A nonzero B-degree defect forces at least c_v distinct errors in
that literal ordered row, for every clean vertex v. -/
theorem defect_row_support_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v a : V) (nd : xs.Nodup) (hv : v ∈ xs) (ha : a ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hdefect : deg xs B a ≠ deg xs B v) :
    innerDegree xs C U v ≤ isum xs (errorIndicator xs B C a) := by
  have cv := hclean v hv hUv
  have dom : ∀ u ∈ xs, U u = true →
      ∃ j ∈ xs, rowSupport xs B C a j = true ∧ B u j = 1 := by
    intro u hu hUu
    have cu := hclean u hu hUu
    have heq := clean_B_degrees_equal xs B C u v nd hu hv symB symC cu.1 cv.1
    have hd : deg xs B a ≠ deg xs B u := by omega
    exact row_support_dominates xs B C u a nd hu ha symB symC hB cu.1 hd
  have disjoint : ∀ j ∈ xs, rowSupport xs B C a j = true → j ≠ v := by
    intro j _ hF heq
    subst j
    have hz : err xs B C a v = 0 := by simp [err, cv.2 a ha]
    simp [rowSupport, hz] at hF
  have h := domination_product_charge xs B C U (rowSupport xs B C a) v symB symC
    (boolean_nonneg B hB) (boolean_nonneg C hC) dom cv.2 disjoint
  rw [rowSupport_size] at h
  exact h

#print axioms row_degree_defect
#print axioms clean_B_degrees_equal
#print axioms row_support_dominates
#print axioms domination_product_charge
#print axioms defect_row_support_bound

theorem errorIndicator_nonneg (xs : List V) (B C : V → V → Int) (a b : V) :
    0 ≤ errorIndicator xs B C a b := by
  unfold errorIndicator
  split <;> omega

/-- Every chosen B-degree-defect row contributes at least c_v errors;
the row supports are summed literally, so no disjointness premise is assumed. -/
theorem defect_support_charge (xs : List V) (B C : V → V → Int)
    (U D : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hD : ∀ a ∈ xs, D a = true → deg xs B a ≠ deg xs B v) :
    size xs D * innerDegree xs C U v ≤ hammingError xs B C := by
  have hp : ∀ a ∈ xs, mask D a * innerDegree xs C U v ≤
      isum xs (errorIndicator xs B C a) := by
    intro a ha
    cases hd : D a with
    | false =>
      have h := isum_nonneg xs (errorIndicator xs B C a)
        (fun j _ => errorIndicator_nonneg xs B C a j)
      simpa [mask, hd] using h
    | true =>
      have h := defect_row_support_bound xs B C U v a nd hv ha hUv hclean symB symC hB hC (hD a ha hd)
      simpa [mask, hd] using h
  have h := isum_mono xs (fun a => mask D a * innerDegree xs C U v)
    (fun a => isum xs (errorIndicator xs B C a)) hp
  rw [isum_mul_right] at h
  exact h

/-- The high-B-degree set is a special case of the full defect support charge. -/
theorem high_B_core_support_charge (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    size xs (fun a => decide (deg xs B v < deg xs B a)) * innerDegree xs C U v ≤
      hammingError xs B C := by
  apply defect_support_charge xs B C U _ v nd hv hUv hclean symB symC hB hC
  intro a _ hD
  have hlt : deg xs B v < deg xs B a := by simpa using hD
  omega

/-- Exact degree-defect sum from a clean product column. -/
theorem degree_defect_sum (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanC : ∀ j ∈ xs, prod xs B C j u = target j u) :
    isum xs (fun a => C u a * (deg xs B a - deg xs B u)) =
      (xs.length : Int) - 1 - deg xs B u * deg xs C u := by
  have cleanT : ∀ j ∈ xs, prod xs C B u j = target u j := by
    intro j hj
    rw [transpose_prod xs C B u j symC symB, cleanC j hj, target_sym]
  have hr : isum xs (fun j => prod xs C B u j) = (xs.length : Int) - 1 := by
    calc
      _ = isum xs (target u) := isum_congr xs _ _ cleanT
      _ = _ := sum_target xs u nd hu
  rw [row_sum] at hr
  calc
    _ = isum xs (fun a => C u a * deg xs B a) -
        isum xs (fun a => C u a * deg xs B u) := by
      rw [← isum_sub]
      apply isum_congr
      intro a _
      rw [Int.mul_sub]
    _ = (xs.length : Int) - 1 - deg xs C u * deg xs B u := by
      rw [hr, isum_mul_right]
      rfl
    _ = _ := by rw [Int.mul_comm (deg xs C u) (deg xs B u)]

/-- At nonfactorizable orders the full B-degree-defect set C-dominates
every clean vertex. This avoids any need to choose a sign subclass. -/
theorem defect_set_neighbor (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) (cleanU : CleanAt xs B C u) :
    ∃ a ∈ xs, C u a = 1 ∧ deg xs B a ≠ deg xs B u := by
  have cleanT : ∀ j ∈ xs, prod xs C B u j = target u j := by
    intro j hj
    rw [transpose_prod xs C B u j symC symB, cleanU.2 j hj, target_sym]
  have hr := clean_degree_even xs B C u symC diagB diagC cleanU.1
  have hs := clean_degree_even xs C B u symB diagC diagB cleanT
  have hne := parity_nonzero xs.length (deg xs B u) (deg xs C u) hr hs hn
  have hsum := degree_defect_sum xs B C u nd hu symB symC cleanU.2
  have hsumne : isum xs (fun a => C u a * (deg xs B a - deg xs B u)) ≠ 0 := by
    rw [hsum]
    exact hne
  obtain ⟨a, ha, hterm⟩ := exists_term_ne xs _ hsumne
  have hc : C u a = 1 := by
    rcases hC u a with hz | ho
    · simp [hz] at hterm
    · exact ho
  have hd : deg xs B a ≠ deg xs B u := by
    intro hz
    simp [hz] at hterm
  exact ⟨a, ha, hc, hd⟩

theorem defect_set_dominates (xs : List V) (B C : V → V → Int) (U : V → Bool) (v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true) (hn : xs.length % 4 ≠ 1)
    (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    ∀ u ∈ xs, U u = true → ∃ a ∈ xs, degreeDefectSet xs B v a = true ∧ C u a = 1 := by
  intro u hu hUu
  have cu := hclean u hu hUu
  have cv := hclean v hv hUv
  obtain ⟨a, ha, hc, hd⟩ := defect_set_neighbor xs B C u nd hu hn symB symC diagB diagC hC cu
  have heq := clean_B_degrees_equal xs B C u v nd hu hv symB symC cu.1 cv.1
  have hdv : deg xs B a ≠ deg xs B v := by omega
  exact ⟨a, ha, by simp [degreeDefectSet, hdv], hc⟩

/-- Full graph-to-support bridge: for any two clean vertices v,w,
their respective internal B- and C-degrees have product at most e.
Choosing vertices realizing the two maxima gives b*c <= e. -/
theorem clean_internal_degree_product_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v w : V) (nd : xs.Nodup) (hv : v ∈ xs) (hw : w ∈ xs)
    (hUv : U v = true) (hUw : U w = true) (hn : xs.length % 4 ≠ 1)
    (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    innerDegree xs B U v * innerDegree xs C U w ≤ hammingError xs B C := by
  let D : V → Bool := degreeDefectSet xs B w
  have cv := hclean v hv hUv
  have cw := hclean w hw hUw
  have dom : ∀ u ∈ xs, U u = true → ∃ a ∈ xs, D a = true ∧ C u a = 1 :=
    defect_set_dominates xs B C U w nd hw hUw hn hclean symB symC diagB diagC hC
  have cleanT : ∀ j ∈ xs, prod xs C B j v = target j v := by
    intro j hj
    rw [transpose_prod xs C B j v symC symB, cv.1 j hj, target_sym]
  have disjoint : ∀ j ∈ xs, D j = true → j ≠ v := by
    intro j _ hD hjv
    subst j
    have heq := clean_B_degrees_equal xs B C v w nd hv hw symB symC cv.1 cw.1
    simp [D, degreeDefectSet, heq] at hD
  have lower := domination_product_charge xs C B U D v symC symB
    (boolean_nonneg C hC) (boolean_nonneg B hB) dom cleanT disjoint
  have selected : ∀ a ∈ xs, D a = true → deg xs B a ≠ deg xs B w := by
    intro a _ hD
    simpa [D, degreeDefectSet] using hD
  have upper := defect_support_charge xs B C U D w nd hw hUw hclean symB symC hB hC selected
  have hc0 := innerDegree_nonneg xs C U w (boolean_nonneg C hC)
  have hmul := Int.mul_le_mul_of_nonneg_right lower hc0
  omega

#print axioms defect_support_charge
#print axioms high_B_core_support_charge
#print axioms degree_defect_sum
#print axioms defect_set_neighbor
#print axioms defect_set_dominates
#print axioms clean_internal_degree_product_bound
end CliqueSupport128
/- END CliqueSupport128.lean -/

/- BEGIN CliqueBlock128.lean; SHA256 563040106a805983da1f81d7ae9eada82c23806a35b6c3067a58ab7bad5b552e -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 10000000

namespace CliqueBlock128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
variable {V : Type} [DecidableEq V]

theorem isum_append (us ts : List V) (f : V → Int) :
    isum (us ++ ts) f = isum us f + isum ts f := by
  induction us with
  | nil => simp [isum]
  | cons u us ih => simp only [List.cons_append, isum, ih]; omega

theorem isum_eq_zero (xs : List V) (f : V → Int) (h : ∀ a ∈ xs, f a = 0) :
    isum xs f = 0 := by
  calc
    _ = isum xs (fun _ => 0) := isum_congr xs f _ h
    _ = 0 := isum_zero xs

theorem prod_append (us ts : List V) (A B : V → V → Int) (u v : V) :
    prod (us ++ ts) A B u v = prod us A B u v + prod ts A B u v :=
  isum_append us ts _

theorem deg_append (us ts : List V) (B : V → V → Int) (u : V) :
    deg (us ++ ts) B u = deg us B u + deg ts B u :=
  isum_append us ts _

theorem product_nonneg_general (xs : List V) (A B : V → V → Int)
    (hA : ∀ u v, 0 ≤ A u v) (hB : ∀ u v, 0 ≤ B u v) (u v : V) :
    0 ≤ prod xs A B u v :=
  isum_nonneg xs _ (fun a _ => Int.mul_nonneg (hA u a) (hB a v))

theorem prod_assoc_lists (xs ys : List V) (A B C : V → V → Int) :
    prod xs A (prod ys B C) = prod ys (prod xs A B) C := by
  funext u v
  unfold prod
  calc
    _ = isum xs (fun x => isum ys (fun y => A u x * (B x y * C y v))) := by
      apply isum_congr
      intro x _
      exact (isum_mul_left ys (A u x) (fun y => B x y * C y v)).symm
    _ = isum ys (fun y => isum xs (fun x => A u x * (B x y * C y v))) := isum_swap xs ys _
    _ = _ := by
      apply isum_congr
      intro y _
      rw [← isum_mul_right]
      apply isum_congr
      intro x _
      rw [Int.mul_assoc]

theorem prod_sub_right (xs : List V) (A B C : V → V → Int) :
    prod xs A (fun u v => B u v - C u v) =
      (fun u v => prod xs A B u v - prod xs A C u v) := by
  funext u v
  unfold prod
  rw [← isum_sub]
  apply isum_congr
  intro a _
  rw [Int.mul_sub]

theorem prod_sub_left (xs : List V) (A B C : V → V → Int) :
    prod xs (fun u v => A u v - B u v) C =
      (fun u v => prod xs A C u v - prod xs B C u v) := by
  funext u v
  unfold prod
  rw [← isum_sub]
  apply isum_congr
  intro a _
  rw [Int.sub_mul]

/-- Exact mixed-index sandwich reassociation; no matrix hypotheses. -/
theorem sandwich_reassociate (ts xs : List V) (B C : V → V → Int) :
    prod ts (prod ts C (prod xs B C)) B =
      prod xs (prod ts C B) (prod ts C B) := by
  rw [prod_assoc_lists ts xs C B C]
  exact (prod_assoc_lists xs ts (prod ts C B) C B).symm

/-- Weighted J-I identity on a duplicate-free list. -/
theorem weighted_target (xs : List V) (f g : V → Int) (nd : xs.Nodup) :
    dsum xs (fun a b => f a * target a b * g b) =
      isum xs f * isum xs g - isum xs (fun a => f a * g a) := by
  have inner : ∀ a ∈ xs, isum xs (fun b => f a * target a b * g b) =
      f a * isum xs g - f a * g a := by
    intro a ha
    calc
      _ = isum xs (fun b => f a * g b - (if b = a then f a * g b else 0)) := by
        apply isum_congr
        intro b _
        by_cases hab : a = b
        · subst b; simp [target]
        · simp [target, hab, Ne.symm hab]
      _ = _ := by
        rw [isum_sub, isum_mul_left, isum_delta xs a (fun b => f a * g b) nd]
        simp [ha]
  calc
    _ = isum xs (fun a => f a * isum xs g - f a * g a) := isum_congr xs _ _ inner
    _ = _ := by rw [isum_sub, isum_mul_right]

/-- A sandwich with J-I, written as literal ordinary matrix products. -/
theorem target_sandwich (ts : List V) (B C : V → V → Int) (u : V)
    (nd : ts.Nodup) (symB : ∀ a b, B a b = B b a) :
    prod ts (prod ts C target) B u u =
      deg ts C u * deg ts B u - prod ts C B u u := by
  have he : prod ts (prod ts C target) B u u =
      dsum ts (fun a b => C u a * target a b * B u b) := by
    unfold prod dsum
    rw [isum_swap]
    apply isum_congr
    intro b _
    rw [← isum_mul_right]
    apply isum_congr
    intro a _
    rw [symB b u]
  rw [he, weighted_target ts (C u) (B u) nd]
  congr 1
  apply isum_congr
  intro a _
  rw [symB u a]

#print axioms sandwich_reassociate
#print axioms target_sandwich

theorem sandwich_restrict (us ts : List V) (A E B : V → V → Int) (u v : V)
    (zeroR : ∀ a ∈ us, ∀ b ∈ us ++ ts, E a b = 0)
    (zeroC : ∀ b ∈ us, ∀ a ∈ us ++ ts, E a b = 0) :
    prod (us ++ ts) (prod (us ++ ts) A E) B u v =
      prod ts (prod ts A E) B u v := by
  have hcol : ∀ b ∈ us, prod (us ++ ts) A E u b = 0 := by
    intro b hb
    apply isum_eq_zero
    intro a ha
    rw [zeroC b hb a ha, Int.mul_zero]
  have hrow : ∀ b ∈ us ++ ts, prod us A E u b = 0 := by
    intro b hb
    apply isum_eq_zero
    intro a ha
    rw [zeroR a ha b hb, Int.mul_zero]
  have hu0 : prod us (prod (us ++ ts) A E) B u v = 0 := by
    apply isum_eq_zero
    intro b hb
    rw [hcol b hb, Int.zero_mul]
  rw [prod_append, hu0, Int.zero_add]
  apply isum_congr
  intro b hb
  have hbfull : b ∈ us ++ ts := List.mem_append_right us hb
  rw [prod_append, hrow b hbfull, Int.zero_add]

/-- Restriction of the exact reverse-error identity to the dirty block. -/
theorem clean_error_sandwich (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v) :
    ((us ++ ts).length : Int) - 1 - deg (us ++ ts) B u * deg (us ++ ts) C u =
      prod ts (prod ts C (err (us ++ ts) B C)) B u u := by
  have cu := clean u hu
  have h := reverse_error_identity (us ++ ts) B C u nd
    (List.mem_append_left ts hu) symB symC cu.1 cu.2
  have full : isum (us ++ ts) (fun b => isum (us ++ ts)
      (fun a => B u b * C u a * err (us ++ ts) B C a b)) =
      prod (us ++ ts) (prod (us ++ ts) C (err (us ++ ts) B C)) B u u := by
    unfold prod
    apply isum_congr
    intro b _
    rw [← isum_mul_right]
    apply isum_congr
    intro a _
    rw [symB b u]
    grind
  have zeroR : ∀ a ∈ us, ∀ b ∈ us ++ ts, err (us ++ ts) B C a b = 0 := by
    intro a ha b hb
    simp [err, (clean a ha).1 b hb]
  have zeroC : ∀ b ∈ us, ∀ a ∈ us ++ ts, err (us ++ ts) B C a b = 0 := by
    intro b hb a ha
    simp [err, (clean b hb).2 a ha]
  rw [full, sandwich_restrict us ts C (err (us ++ ts) B C) B u u zeroR zeroC] at h
  exact h

theorem clean_diagonal_parts (us ts : List V) (B C : V → V → Int) (u : V)
    (hu : u ∈ us ++ ts)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (cleanU : CleanAt (us ++ ts) B C u) :
    prod us C B u u = 0 ∧ prod ts C B u u = 0 := by
  have hz : prod (us ++ ts) C B u u = 0 := by
    rw [transpose_prod (us ++ ts) C B u u symC symB, cleanU.1 u hu]
    simp [target]
  rw [prod_append] at hz
  have hU := product_nonneg_general us C B nonnegC nonnegB u u
  have hT := product_nonneg_general ts C B nonnegC nonnegB u u
  omega

/-- Exact scalar block cancellation, before dropping any nonnegative terms.
D is the literal product C[*,T]B[T,*]. -/
theorem block_sandwich_identity (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v) :
    ((us ++ ts).length : Int) - 1 - deg (us ++ ts) B u * deg (us ++ ts) C u =
      prod us (prod ts C B) (prod ts C B) u u +
      prod ts (prod ts C B) (prod ts C B) u u - deg ts C u * deg ts B u := by
  have h := clean_error_sandwich us ts B C u nd hu symB symC clean
  have ndT : ts.Nodup := (List.nodup_append.mp nd).2.1
  have hz := (clean_diagonal_parts us ts B C u (List.mem_append_left ts hu)
    symB symC nonnegB nonnegC (clean u hu)).2
  change _ = prod ts (prod ts C (fun a b => prod (us ++ ts) B C a b - target a b)) B u u at h
  rw [prod_sub_right, prod_sub_left, sandwich_reassociate] at h
  change _ = prod (us ++ ts) (prod ts C B) (prod ts C B) u u -
    prod ts (prod ts C target) B u u at h
  rw [prod_append, target_sandwich ts B C u ndT symB, hz] at h
  simpa only [Int.sub_zero] using h

#print axioms clean_error_sandwich
#print axioms block_sandwich_identity

theorem border_entry (us ts : List V) (B C : V → V → Int) (u v : V)
    (hv : v ∈ us ++ ts)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (cleanU : CleanAt (us ++ ts) B C u) :
    prod ts C B u v = target u v - prod us C B u v := by
  have h : prod (us ++ ts) C B u v = target u v := by
    rw [transpose_prod (us ++ ts) C B u v symC symB, cleanU.2 v hv, target_sym]
  rw [prod_append] at h
  omega

/-- Exact expansion of the clean-block diagonal square D^2. -/
theorem border_square_expansion (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v) :
    prod us (prod ts C B) (prod ts C B) u u =
      (us.length : Int) - 1 - isum us (fun v => prod us C B u v) -
      isum us (fun v => prod us C B v u) + prod us (prod us C B) (prod us C B) u u := by
  have ndU : us.Nodup := (List.nodup_append.mp nd).1
  have huFull : u ∈ us ++ ts := List.mem_append_left ts hu
  have hdiag := (clean_diagonal_parts us ts B C u huFull
    symB symC nonnegB nonnegC (clean u hu)).1
  have he : prod us (prod ts C B) (prod ts C B) u u =
      isum us (fun v => target u v - prod us C B u v - prod us C B v u +
        prod us C B u v * prod us C B v u) := by
    apply isum_congr
    intro v hv
    have hvFull : v ∈ us ++ ts := List.mem_append_left ts hv
    rw [border_entry us ts B C u v hvFull symB symC (clean u hu),
      border_entry us ts B C v u huFull symB symC (clean v hv)]
    by_cases huv : u = v
    · subst v
      simp [target, hdiag]
    · simp [target, huv, Ne.symm huv]
      grind
  rw [he, isum_add, isum_sub, isum_sub, sum_target us u ndU hu]
  rfl

theorem internal_row_bound (us : List V) (A B : V → V → Int) (u : V) (b : Int)
    (nonnegA : ∀ i j, 0 ≤ A i j) (capB : ∀ v ∈ us, deg us B v ≤ b) :
    isum us (fun v => prod us A B u v) ≤ b * deg us A u := by
  rw [row_sum]
  have h := isum_mono us (fun w => A u w * deg us B w) (fun w => A u w * b)
    (fun w hw => Int.mul_le_mul_of_nonneg_left (capB w hw) (nonnegA u w))
  rw [isum_mul_right] at h
  rw [Int.mul_comm b (deg us A u)]
  exact h

theorem internal_column_bound (us : List V) (B C : V → V → Int) (u : V) (c : Int)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) (capC : ∀ v ∈ us, deg us C v ≤ c) :
    isum us (fun v => prod us C B v u) ≤ c * deg us B u := by
  have he : isum us (fun v => prod us C B v u) = isum us (fun v => prod us B C u v) := by
    apply isum_congr
    intro v _
    exact transpose_prod us C B v u symC symB
  rw [he]
  exact internal_row_bound us B C u c nonnegB capC

theorem block_scalar_cancel (m t r s bu cu x z b c R C H K : Int)
    (hr : r = bu + x) (hs : s = cu + z)
    (heq : m + t - 1 - r * s = m - 1 - R - C + H + K - z * x)
    (hH : 0 ≤ H) (hK : 0 ≤ K) (hR : R ≤ b * cu) (hC : C ≤ c * bu) :
    (r - b) * cu + (s - c) * bu - bu * cu ≤ t := by
  have hid : t - ((r - b) * cu + (s - c) * bu - bu * cu) =
      H + K + (b * cu - R) + (c * bu - C) := by grind
  omega

/-- Full literal block-diagonal cancellation bound. The clean and dirty
vertex lists form the entire vertex enumeration; no block identities or
walk-count inequalities are supplied as premises. -/
theorem block_degree_bound (us ts : List V) (B C : V → V → Int) (u : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegB : ∀ a d, 0 ≤ B a d) (nonnegC : ∀ a d, 0 ≤ C a d)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v)
    (capB : ∀ v ∈ us, deg us B v ≤ b) (capC : ∀ v ∈ us, deg us C v ≤ c) :
    (deg (us ++ ts) B u - b) * deg us C u +
      (deg (us ++ ts) C u - c) * deg us B u - deg us B u * deg us C u ≤ (ts.length : Int) := by
  let H : V → V → Int := prod us C B
  let D : V → V → Int := prod ts C B
  have h := block_sandwich_identity us ts B C u nd hu symB symC nonnegB nonnegC clean
  rw [border_square_expansion us ts B C u nd hu symB symC nonnegB nonnegC clean] at h
  have hlen : ((us ++ ts).length : Int) = (us.length : Int) + (ts.length : Int) := by simp
  rw [hlen] at h
  have hH : ∀ a d, 0 ≤ H a d := product_nonneg_general us C B nonnegC nonnegB
  have hD : ∀ a d, 0 ≤ D a d := product_nonneg_general ts C B nonnegC nonnegB
  have hHH := product_nonneg_general us H H hH hH u u
  have hDD := product_nonneg_general ts D D hD hD u u
  have hrow := internal_row_bound us C B u b nonnegC capB
  have hcol := internal_column_bound us B C u c symB symC nonnegB capC
  exact block_scalar_cancel (us.length : Int) (ts.length : Int)
    (deg (us ++ ts) B u) (deg (us ++ ts) C u) (deg us B u) (deg us C u)
    (deg ts B u) (deg ts C u) b c (isum us (H u)) (isum us (fun v => H v u))
    (prod us H H u u) (prod ts D D u u) (deg_append us ts B u) (deg_append us ts C u)
    h hHH hDD hrow hcol

#print axioms border_square_expansion
#print axioms block_degree_bound

theorem clean_transpose_block (us ts : List V) (B C : V → V → Int)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u) :
    ∀ u ∈ us, CleanAt (us ++ ts) C B u := by
  intro u hu
  constructor
  · intro j hj
    rw [transpose_prod (us ++ ts) C B u j symC symB, (clean u hu).2 j hj, target_sym]
  · intro j hj
    rw [transpose_prod (us ++ ts) C B j u symC symB, (clean u hu).1 j hj, target_sym]

/-- At an internal B-degree maximum, the full C-degree obeys the exact
cleared bound b*s <= 2*b*c+t. -/
theorem total_C_degree_bound (us ts : List V) (B C : V → V → Int) (u : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegB : ∀ a d, 0 ≤ B a d) (nonnegC : ∀ a d, 0 ≤ C a d)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v)
    (capB : ∀ v ∈ us, deg us B v ≤ b) (capC : ∀ v ∈ us, deg us C v ≤ c)
    (maximumB : deg us B u = b) :
    b * deg (us ++ ts) C u ≤ 2 * b * c + (ts.length : Int) := by
  have h := block_degree_bound us ts B C u b c nd hu symB symC nonnegB nonnegC clean capB capC
  rw [maximumB] at h
  have hcu0 : 0 ≤ deg us C u := isum_nonneg us (C u) (fun v _ => nonnegC u v)
  have hb0 : 0 ≤ b := by
    rw [← maximumB]
    exact isum_nonneg us (B u) (fun v _ => nonnegB u v)
  have hx0 : 0 ≤ deg ts B u := isum_nonneg ts (B u) (fun v _ => nonnegB u v)
  have hr := deg_append us ts B u
  rw [maximumB] at hr
  have hrb : 0 ≤ deg (us ++ ts) B u - b := by omega
  have hpositive := Int.mul_nonneg hrb hcu0
  have hcap := Int.mul_le_mul_of_nonneg_left (capC u hu) hb0
  grind

/-- Both total-degree bounds at one clean reference vertex, with actual
vertices attaining the two internal maxima. -/
theorem total_degree_bounds (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegB : ∀ a d, 0 ≤ B a d) (nonnegC : ∀ a d, 0 ≤ C a d)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c) :
    b * deg (us ++ ts) C v ≤ 2 * b * c + (ts.length : Int) ∧
    c * deg (us ++ ts) B v ≤ 2 * b * c + (ts.length : Int) := by
  constructor
  · exact total_C_degree_bound us ts B C v b c nd hv symB symC nonnegB nonnegC clean capB capC maximumB
  · have swapped := clean_transpose_block us ts B C symB symC clean
    have h := total_C_degree_bound us ts C B w c b nd hw symC symB nonnegC nonnegB swapped capC capB maximumC
    have heq := clean_B_degrees_equal (us ++ ts) B C v w nd
      (List.mem_append_left ts hv) (List.mem_append_left ts hw) symB symC (clean v hv).1 (clean w hw).1
    grind

#print axioms total_C_degree_bound
#print axioms total_degree_bounds

def cleanSelector (us : List V) (u : V) : Bool := decide (u ∈ us)

theorem selected_sum_partition (us ts : List V) (f : V → Int) (nd : (us ++ ts).Nodup) :
    isum (us ++ ts) (fun u => mask (cleanSelector us) u * f u) = isum us f := by
  have hdis := (List.nodup_append.mp nd).2.2
  have hU : isum us (fun u => mask (cleanSelector us) u * f u) = isum us f := by
    apply isum_congr
    intro u hu
    simp [mask, cleanSelector, hu]
  have hT : isum ts (fun u => mask (cleanSelector us) u * f u) = 0 := by
    apply isum_eq_zero
    intro u hu
    have hnot : u ∉ us := by
      intro hus
      exact hdis u hus u hu rfl
    simp [mask, cleanSelector, hnot]
  rw [isum_append, hU, hT, Int.add_zero]

theorem innerDegree_partition (us ts : List V) (B : V → V → Int) (v : V)
    (nd : (us ++ ts).Nodup) :
    innerDegree (us ++ ts) B (cleanSelector us) v = deg us B v :=
  selected_sum_partition us ts (B v) nd

/-- Full support charge in the clean/dirty block notation, with no
unproved correspondence between selected degrees and block degrees. -/
theorem partition_internal_product_bound (us ts : List V) (B C : V → V → Int) (v w : V)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u) :
    deg us B v * deg us C w ≤ hammingError (us ++ ts) B C := by
  have hclean : CleanOn (us ++ ts) B C (cleanSelector us) := by
    intro u _ hU
    have hu : u ∈ us := by simpa [cleanSelector] using hU
    exact clean u hu
  have hUv : cleanSelector us v = true := by simp [cleanSelector, hv]
  have hUw : cleanSelector us w = true := by simp [cleanSelector, hw]
  have h := clean_internal_degree_product_bound (us ++ ts) B C (cleanSelector us) v w nd
    (List.mem_append_left ts hv) (List.mem_append_left ts hw) hUv hUw hn hclean
    symB symC diagB diagC hB hC
  rw [innerDegree_partition us ts B v nd, innerDegree_partition us ts C w nd] at h
  exact h

/-- The exact endpoint count t <= 2e, derived from the literal dirty-vertex
definition rather than supplied as a scalar bound. -/
theorem dirty_vertex_bound (us ts : List V) (B C : V → V → Int)
    (dirty : ∀ u ∈ ts, ∃ v ∈ us ++ ts,
      err (us ++ ts) B C u v ≠ 0 ∨ err (us ++ ts) B C v u ≠ 0) :
    (ts.length : Int) ≤ 2 * hammingError (us ++ ts) B C := by
  have hlocal : ∀ u ∈ ts, 1 ≤ isum (us ++ ts) (incident (us ++ ts) B C u) := by
    intro u hu
    obtain ⟨v, hv, he⟩ := dirty u hu
    have h := term_le_isum (us ++ ts) (incident (us ++ ts) B C u) v hv
      (fun a _ => incident_nonneg (us ++ ts) B C u a)
    have hone : incident (us ++ ts) B C u v = 1 := by simp [incident, he]
    rw [hone] at h
    exact h
  have h1 := isum_mono ts (fun _ => 1)
    (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) hlocal
  rw [isum_one] at h1
  have hcleanNonneg : 0 ≤ isum us (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) :=
    isum_nonneg us _ (fun u _ => isum_nonneg (us ++ ts) _
      (fun a _ => incident_nonneg (us ++ ts) B C u a))
  have hsplit : dsum (us ++ ts) (incident (us ++ ts) B C) =
      isum us (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) +
      isum ts (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) :=
    isum_append us ts _
  have pairBound : ∀ u ∈ us ++ ts, ∀ v ∈ us ++ ts,
      incident (us ++ ts) B C u v ≤
      errorIndicator (us ++ ts) B C u v + errorIndicator (us ++ ts) B C v u := by
    intro u _ v _
    by_cases he : err (us ++ ts) B C u v = 0 <;>
      by_cases hf : err (us ++ ts) B C v u = 0 <;> simp [incident, errorIndicator, he, hf]
  have h2 := dsum_mono (us ++ ts) (incident (us ++ ts) B C)
    (fun u v => errorIndicator (us ++ ts) B C u v + errorIndicator (us ++ ts) B C v u) pairBound
  rw [dsum_add, dsum_transpose (us ++ ts) (errorIndicator (us ++ ts) B C)] at h2
  change dsum (us ++ ts) (incident (us ++ ts) B C) ≤
    hammingError (us ++ ts) B C + hammingError (us ++ ts) B C at h2
  omega

/-- All graph-to-scalar degree estimates used by the two-thirds argument:
b*c <= e, b*s <= 4e and c*r <= 4e. No support or block count is assumed. -/
theorem full_degree_error_bounds (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c) :
    b * c ≤ hammingError (us ++ ts) B C ∧
    b * deg (us ++ ts) C v ≤ 4 * hammingError (us ++ ts) B C ∧
    c * deg (us ++ ts) B v ≤ 4 * hammingError (us ++ ts) B C := by
  have hp := partition_internal_product_bound us ts B C v w nd hv hw hn
    symB symC diagB diagC hB hC clean
  rw [maximumB, maximumC] at hp
  have ht := dirty_vertex_bound us ts B C dirty
  have hd := total_degree_bounds us ts B C v w b c nd hv hw symB symC
    (boolean_nonneg B hB) (boolean_nonneg C hC) clean capB capC maximumB maximumC
  have hcoef : 2 * b * c = 2 * (b * c) := by grind
  rw [hcoef] at hd
  omega

#print axioms partition_internal_product_bound
#print axioms dirty_vertex_bound
#print axioms full_degree_error_bounds

/-- Full-graph cleared form of p*q <= 16e^2, where p=b*c and q=r*s. -/
theorem full_total_degree_product_bound (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c) :
    (b * c) * (deg (us ++ ts) B v * deg (us ++ ts) C v) ≤
      16 * hammingError (us ++ ts) B C * hammingError (us ++ ts) B C := by
  have hd := full_degree_error_bounds us ts B C v w b c nd hv hw hn symB symC
    diagB diagC hB hC clean dirty capB capC maximumB maximumC
  have hb0 : 0 ≤ b := by
    rw [← maximumB]
    exact isum_nonneg us (B v) (fun u _ => boolean_nonneg B hB v u)
  have hs0 : 0 ≤ deg (us ++ ts) C v :=
    isum_nonneg (us ++ ts) (C v) (fun u _ => boolean_nonneg C hC v u)
  have he0 : 0 ≤ hammingError (us ++ ts) B C :=
    isum_nonneg (us ++ ts) _ (fun a _ => isum_nonneg (us ++ ts) _
      (fun d _ => errorIndicator_nonneg (us ++ ts) B C a d))
  have h := Int.mul_le_mul hd.2.2 hd.2.1 (Int.mul_nonneg hb0 hs0)
    (Int.mul_nonneg (by decide) he0)
  grind

#print axioms full_total_degree_product_bound
end CliqueBlock128
/- END CliqueBlock128.lean -/

/- BEGIN CliqueHighCounts128.lean; SHA256 c53f1e771baf46a96462c74caca807bd8155e4827c889f5d20df69ba4b4e02cb -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 8000000

namespace CliqueHighCounts128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
variable {V : Type} [DecidableEq V]

def rectangle (xs : List V) (B C : V → V → Int) (H W : V → Bool) : Int :=
  dsum xs (fun a w => mask H a * mask W w * prod xs B C a w)

theorem product_le_column_degree (xs : List V) (B C : V → V → Int) (a w : V)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (nonnegC : ∀ i j, 0 ≤ C i j) (symC : ∀ i j, C i j = C j i) :
    prod xs B C a w ≤ deg xs C w := by
  apply isum_mono
  intro u _
  rcases hB a u with hz | ho
  · simpa [hz] using nonnegC w u
  · simp [ho, symC u w]

theorem product_error_budget (xs : List V) (B C : V → V → Int) (a w : V) (s : Int)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (nonnegC : ∀ i j, 0 ≤ C i j) (symC : ∀ i j, C i j = C j i)
    (cap : deg xs C w ≤ s) :
    prod xs B C a w ≤ 1 + s * errorIndicator xs B C a w := by
  by_cases he : err xs B C a w = 0
  · have hp : prod xs B C a w = target a w := by unfold err at he; omega
    rw [hp]
    simp only [errorIndicator, he, ne_eq, not_true_eq_false, ite_false, Int.mul_zero,
      Int.add_zero]
    unfold target
    split <;> omega
  · have hp := product_le_column_degree xs B C a w hB nonnegC symC
    simp only [errorIndicator, he, ne_eq, not_false_eq_true, ite_true, Int.mul_one]
    omega

theorem mask_product_sum (xs : List V) (H W : V → Bool) :
    dsum xs (fun a w => mask H a * mask W w) = size xs H * size xs W := by
  unfold dsum size
  simp only [isum_mul_left, isum_mul_right]

/-- Literal product count on a core/complement rectangle. Error multiplicities
are bounded only by the actual degree of the second endpoint. -/
theorem rectangle_error_bound (xs : List V) (B C : V → V → Int)
    (H W : V → Bool) (s : Int) (hs : 0 ≤ s)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (nonnegC : ∀ i j, 0 ≤ C i j) (symC : ∀ i j, C i j = C j i)
    (cap : ∀ w ∈ xs, W w = true → deg xs C w ≤ s) :
    rectangle xs B C H W ≤ size xs H * size xs W + s * hammingError xs B C := by
  have hp : rectangle xs B C H W ≤
      dsum xs (fun a w => mask H a * mask W w + s * errorIndicator xs B C a w) := by
    apply dsum_mono
    intro a _ w hw
    have he := Int.mul_nonneg hs (errorIndicator_nonneg xs B C a w)
    cases hH : H a with
    | false => simpa [mask, hH] using he
    | true =>
      cases hW : W w with
      | false => simpa [mask, hW] using he
      | true =>
        simpa [mask, hH, hW] using
          product_error_budget xs B C a w s hB nonnegC symC (cap w hw hW)
  rw [dsum_add, mask_product_sum, dsum_mul_left] at hp
  exact hp

theorem isum_mul_isum (xs : List V) (f g : V → Int) :
    isum xs f * isum xs g = isum xs (fun a => isum xs (fun w => f a * g w)) := by
  simp only [isum_mul_left, isum_mul_right]

theorem weighted_walk_identity (xs : List V) (B C : V → V → Int)
    (H W : V → Bool) (symB : ∀ i j, B i j = B j i) :
    isum xs (fun u => innerDegree xs B H u * innerDegree xs C W u) =
      rectangle xs B C H W := by
  have expand : ∀ u,
      innerDegree xs B H u * innerDegree xs C W u =
      isum xs (fun a => isum xs (fun w => mask H a * mask W w * (B a u * C u w))) := by
    intro u
    unfold innerDegree
    rw [isum_mul_isum]
    apply isum_congr
    intro a _
    apply isum_congr
    intro w _
    rw [symB u a]
    grind
  calc
    _ = isum xs (fun u => isum xs (fun a => isum xs
        (fun w => mask H a * mask W w * (B a u * C u w)))) := by
      apply isum_congr
      intro u _
      exact expand u
    _ = isum xs (fun a => isum xs (fun u => isum xs
        (fun w => mask H a * mask W w * (B a u * C u w)))) := isum_swap xs xs _
    _ = isum xs (fun a => isum xs (fun w => isum xs
        (fun u => mask H a * mask W w * (B a u * C u w)))) := by
      apply isum_congr
      intro a _
      exact isum_swap xs xs _
    _ = rectangle xs B C H W := by
      unfold rectangle dsum prod
      apply isum_congr
      intro a _
      apply isum_congr
      intro w _
      exact isum_mul_left xs (mask H a * mask W w) _

/-- The crucial one-sided high-core count, with both sides defined by the
literal factors and the exact ordered Hamming error. No walk bound is assumed. -/
theorem high_core_weighted_count (xs : List V) (B C : V → V → Int)
    (U HB W : V → Bool) (s : Int) (hs : 0 ≤ s)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (nonnegC : ∀ i j, 0 ≤ C i j)
    (cap : ∀ w ∈ xs, W w = true → deg xs C w ≤ s) :
    isum xs (fun u => mask U u * innerDegree xs B HB u * innerDegree xs C W u) ≤
      size xs HB * size xs W + s * hammingError xs B C := by
  have lower : isum xs (fun u => mask U u * innerDegree xs B HB u * innerDegree xs C W u) ≤
      isum xs (fun u => innerDegree xs B HB u * innerDegree xs C W u) := by
    apply isum_mono
    intro u _
    have hn := Int.mul_nonneg (innerDegree_nonneg xs B HB u (boolean_nonneg B hB))
      (innerDegree_nonneg xs C W u nonnegC)
    cases hU : U u with
    | false => simpa [mask, hU] using hn
    | true => simp [mask, hU]
  rw [weighted_walk_identity xs B C HB W symB] at lower
  exact Int.le_trans lower (rectangle_error_bound xs B C HB W s hs hB nonnegC symC cap)

#print axioms product_error_budget
#print axioms rectangle_error_bound
#print axioms weighted_walk_identity
#print axioms high_core_weighted_count

theorem innerDegree_le_size (xs : List V) (B : V → V → Int) (U : V → Bool) (a : V)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1) :
    innerDegree xs B U a ≤ size xs U := by
  apply isum_mono
  intro u _
  cases hU : U u with
  | false => simp [mask, hU]
  | true => rcases hB a u with h | h <;> simp [mask, hU, h]

theorem product_le_row_degree (xs : List V) (B C : V → V → Int) (w a : V)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (nonnegB : ∀ i j, 0 ≤ B i j) : prod xs B C w a ≤ deg xs B w := by
  apply isum_mono
  intro u _
  rcases hC u a with hz | ho
  · simpa [hz] using nonnegB w u
  · simp [ho]

theorem product_row_error_budget (xs : List V) (B C : V → V → Int) (w a : V) (r : Int)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (nonnegB : ∀ i j, 0 ≤ B i j) (cap : deg xs B w ≤ r) :
    prod xs B C w a ≤ 1 + r * errorIndicator xs B C w a := by
  by_cases he : err xs B C w a = 0
  · have hp : prod xs B C w a = target w a := by unfold err at he; omega
    rw [hp]
    simp only [errorIndicator, he, ne_eq, not_true_eq_false, ite_false, Int.mul_zero,
      Int.add_zero]
    unfold target
    split <;> omega
  · have hp := product_le_row_degree xs B C w a hC nonnegB
    simp only [errorIndicator, he, ne_eq, not_false_eq_true, ite_true, Int.mul_one]
    omega

theorem weighted_column_identity (xs : List V) (B C : V → V → Int)
    (W : V → Bool) (a : V) (symB : ∀ i j, B i j = B j i) :
    isum xs (fun v => innerDegree xs B W v * C v a) =
      isum xs (fun w => mask W w * prod xs B C w a) := by
  unfold innerDegree
  calc
    _ = isum xs (fun v => isum xs (fun w => mask W w * B w v * C v a)) := by
      apply isum_congr
      intro v _
      rw [← isum_mul_right]
      apply isum_congr
      intro w _
      rw [symB v w]
    _ = isum xs (fun w => isum xs (fun v => mask W w * B w v * C v a)) := isum_swap xs xs _
    _ = _ := by
      apply isum_congr
      intro w _
      unfold prod
      rw [← isum_mul_left]
      apply isum_congr
      intro v _
      grind

theorem weighted_column_error_bound (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (a : V) (r : Int)
    (symB : ∀ i j, B i j = B j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (cap : ∀ w ∈ xs, W w = true → deg xs B w ≤ r) :
    isum xs (fun v => mask U v * innerDegree xs B W v * C v a) ≤
      size xs W + r * isum xs (fun w => mask W w * errorIndicator xs B C w a) := by
  have hlo : isum xs (fun v => mask U v * innerDegree xs B W v * C v a) ≤
      isum xs (fun v => innerDegree xs B W v * C v a) := by
    apply isum_mono
    intro v _
    have hn := Int.mul_nonneg (innerDegree_nonneg xs B W v (boolean_nonneg B hB))
      (boolean_nonneg C hC v a)
    cases hU : U v with
    | false => simpa [mask, hU] using hn
    | true => simp [mask, hU]
  rw [weighted_column_identity xs B C W a symB] at hlo
  have hhi : isum xs (fun w => mask W w * prod xs B C w a) ≤
      isum xs (fun w => mask W w + r * (mask W w * errorIndicator xs B C w a)) := by
    apply isum_mono
    intro w hw
    cases hW : W w with
    | false => simp [mask, hW]
    | true =>
      simpa [mask, hW] using
        product_row_error_budget xs B C w a r hC (boolean_nonneg B hB) (cap w hw hW)
  rw [isum_add, isum_mul_left] at hhi
  exact Int.le_trans hlo hhi

theorem cut_inner_identity (xs : List V) (B : V → V → Int) (U H : V → Bool)
    (symB : ∀ i j, B i j = B j i) :
    cut xs B U H = isum xs (fun a => mask H a * innerDegree xs B U a) := by
  rw [cut_symmetry xs B U H symB]
  unfold cut dsum innerDegree
  apply isum_congr
  intro a _
  rw [← isum_mul_left]
  apply isum_congr
  intro u _
  grind

theorem selected_column_errors (xs : List V) (B C : V → V → Int)
    (H W : V → Bool) :
    isum xs (fun a => mask H a * isum xs
      (fun w => mask W w * errorIndicator xs B C w a)) ≤ hammingError xs B C := by
  have he : isum xs (fun a => mask H a * isum xs
      (fun w => mask W w * errorIndicator xs B C w a)) =
      dsum xs (fun a w => mask H a * mask W w * errorIndicator xs B C w a) := by
    unfold dsum
    apply isum_congr
    intro a _
    rw [← isum_mul_left]
    apply isum_congr
    intro w _
    grind
  rw [he]
  have hh : dsum xs (fun a w => mask H a * mask W w * errorIndicator xs B C w a) ≤
      dsum xs (fun a w => errorIndicator xs B C w a) := by
    apply dsum_mono
    intro a _ w _
    have hn := errorIndicator_nonneg xs B C w a
    cases hH : H a with
    | false => simpa [mask, hH] using hn
    | true =>
      cases hW : W w with
      | false => simpa [mask, hW] using hn
      | true => simp [mask, hH, hW]
  have hex : dsum xs (fun a w => errorIndicator xs B C w a) = hammingError xs B C :=
    dsum_transpose xs (errorIndicator xs B C)
  rw [hex] at hh
  exact hh

/-- Full union-core clean-to-complement walk upper bound used in (11).
It is a literal three-index count; only the complement B-degree cap is assumed. -/
theorem union_core_walk_bound (xs : List V) (B C : V → V → Int)
    (U H W : V → Bool) (r : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (cap : ∀ w ∈ xs, W w = true → deg xs B w ≤ r) :
    isum xs (fun a => mask H a * innerDegree xs B U a *
      isum xs (fun v => mask U v * innerDegree xs B W v * C v a)) ≤
      size xs W * cut xs B U H + r * size xs U * hammingError xs B C := by
  have hm : 0 ≤ size xs U := isum_nonneg xs _ (fun u _ => mask_nonneg U u)
  have hpoint : ∀ a ∈ xs,
      mask H a * innerDegree xs B U a *
        isum xs (fun v => mask U v * innerDegree xs B W v * C v a) ≤
      size xs W * (mask H a * innerDegree xs B U a) +
        (r * size xs U) * (mask H a * isum xs
          (fun w => mask W w * errorIndicator xs B C w a)) := by
    intro a _
    cases hH : H a with
    | false => simp [mask, hH]
    | true =>
      have hd := innerDegree_nonneg xs B U a (boolean_nonneg B hB)
      have hcap := innerDegree_le_size xs B U a hB
      have he := isum_nonneg xs (fun w => mask W w * errorIndicator xs B C w a)
        (fun w _ => Int.mul_nonneg (mask_nonneg W w) (errorIndicator_nonneg xs B C w a))
      have hcol := weighted_column_error_bound xs B C U W a r symB hB hC cap
      have hscale := Int.mul_le_mul_of_nonneg_left hcol hd
      have hcost := Int.mul_le_mul_of_nonneg_right hcap (Int.mul_nonneg hr he)
      have hmH : mask H a = 1 := by simp [mask, hH]
      simp only [hmH, Int.one_mul]
      grind only
  have ht := isum_mono xs _ _ hpoint
  rw [isum_add, isum_mul_left, isum_mul_left, ← cut_inner_identity xs B U H symB] at ht
  have herr := selected_column_errors xs B C H W
  have hscale := Int.mul_le_mul_of_nonneg_left herr (Int.mul_nonneg hr hm)
  omega

#print axioms weighted_column_error_bound
#print axioms union_core_walk_bound

def restrictedProduct (xs : List V) (B C : V → V → Int) (H : V → Bool)
    (u v : V) : Int := isum xs (fun a => mask H a * B u a * C a v)

def compressed (xs : List V) (B C : V → V → Int) (W : V → Bool)
    (u v : V) : Int := (if u = v then 1 else 0) + restrictedProduct xs B C W u v

theorem mask_complement (H : V → Bool) (a : V) : mask H a + mask (fun v => !H v) a = 1 := by
  cases hH : H a <;> simp [mask, hH]

theorem restricted_complement (xs : List V) (B C : V → V → Int) (H : V → Bool)
    (u v : V) :
    restrictedProduct xs B C H u v + restrictedProduct xs B C (fun a => !H a) u v =
      prod xs B C u v := by
  unfold restrictedProduct prod
  rw [← isum_add]
  apply isum_congr
  intro a _
  have hm := mask_complement H a
  grind only

theorem clean_compression_complement (xs : List V) (B C : V → V → Int)
    (H : V → Bool) (u v : V) (clean : prod xs B C u v = target u v) :
    restrictedProduct xs B C H u v + compressed xs B C (fun a => !H a) u v = 1 := by
  have h := restricted_complement xs B C H u v
  rw [clean, target_eq] at h
  unfold compressed
  omega

theorem inner_degree_complement (xs : List V) (B : V → V → Int) (H : V → Bool)
    (v : V) :
    innerDegree xs B H v + innerDegree xs B (fun a => !H a) v = deg xs B v := by
  unfold innerDegree deg
  rw [← isum_add]
  apply isum_congr
  intro a _
  have hm := mask_complement H a
  grind only

theorem clean_complement_degree_sum (xs : List V) (B : V → V → Int)
    (U H : V → Bool) (r : Int) (_symB : ∀ i j, B i j = B j i)
    (cleanDegree : ∀ u ∈ xs, U u = true → deg xs B u = r) :
    isum xs (fun u => mask U u * innerDegree xs B (fun a => !H a) u) =
      r * size xs U - cut xs B U H := by
  have he : isum xs (fun u => mask U u * innerDegree xs B (fun a => !H a) u) =
      isum xs (fun u => r * mask U u - mask U u * innerDegree xs B H u) := by
    apply isum_congr
    intro u hu
    cases hU : U u with
    | false => simp [mask, hU]
    | true =>
      have hd := inner_degree_complement xs B H u
      rw [cleanDegree u hu hU] at hd
      simp only [mask, hU, ite_true, Int.one_mul, Int.mul_one]
      omega
  rw [he, isum_sub, isum_mul_left]
  have hc : isum xs (fun u => mask U u * innerDegree xs B H u) = cut xs B U H := by
    unfold innerDegree cut dsum
    apply isum_congr
    intro u _
    rw [← isum_mul_left]
    apply isum_congr
    intro a _
    grind
  rw [hc]
  rfl

theorem union_walk_identity (xs : List V) (B C : V → V → Int) (U H W : V → Bool)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    isum xs (fun a => mask H a * innerDegree xs B U a *
      isum xs (fun v => mask U v * innerDegree xs B W v * C v a)) =
    dsum xs (fun u v => mask U u * mask U v *
      restrictedProduct xs B C H u v * innerDegree xs B W v) := by
  have ex : ∀ a,
      mask H a * innerDegree xs B U a *
        isum xs (fun v => mask U v * innerDegree xs B W v * C v a) =
      isum xs (fun u => isum xs (fun v =>
        mask U u * mask U v * (mask H a * B u a * C a v) * innerDegree xs B W v)) := by
    intro a
    change (mask H a * isum xs (fun u => mask U u * B a u)) *
      isum xs (fun v => mask U v * innerDegree xs B W v * C v a) = _
    rw [Int.mul_assoc, isum_mul_isum, ← isum_mul_left]
    apply isum_congr
    intro u _
    rw [← isum_mul_left]
    apply isum_congr
    intro v _
    rw [symB a u, symC v a]
    grind
  calc
    _ = isum xs (fun a => isum xs (fun u => isum xs (fun v =>
        mask U u * mask U v * (mask H a * B u a * C a v) * innerDegree xs B W v))) := by
      apply isum_congr
      intro a _
      exact ex a
    _ = isum xs (fun u => isum xs (fun a => isum xs (fun v =>
        mask U u * mask U v * (mask H a * B u a * C a v) * innerDegree xs B W v))) := isum_swap xs xs _
    _ = isum xs (fun u => isum xs (fun v => isum xs (fun a =>
        mask U u * mask U v * (mask H a * B u a * C a v) * innerDegree xs B W v))) := by
      apply isum_congr
      intro u _
      exact isum_swap xs xs _
    _ = _ := by
      unfold dsum restrictedProduct
      apply isum_congr
      intro u _
      apply isum_congr
      intro v _
      simp only [isum_mul_right, isum_mul_left]

theorem clean_weighted_compression_split (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (r : Int)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (clean : CleanOn xs B C U)
    (cleanDegree : ∀ u ∈ xs, U u = true → deg xs B u = r) :
    isum xs (fun a => mask H a * innerDegree xs B U a *
      isum xs (fun v => mask U v * innerDegree xs B (fun a => !H a) v * C v a)) +
    dsum xs (fun u v => mask U u * mask U v *
      compressed xs B C (fun a => !H a) u v * innerDegree xs B (fun a => !H a) v) =
    size xs U * (r * size xs U - cut xs B U H) := by
  rw [union_walk_identity xs B C U H (fun a => !H a) symB symC, ← dsum_add]
  have hh : dsum xs (fun u v =>
      mask U u * mask U v * restrictedProduct xs B C H u v * innerDegree xs B (fun a => !H a) v +
      mask U u * mask U v * compressed xs B C (fun a => !H a) u v * innerDegree xs B (fun a => !H a) v) =
    dsum xs (fun u v => mask U u * (mask U v * innerDegree xs B (fun a => !H a) v)) := by
    apply isum_congr
    intro u hu
    apply isum_congr
    intro v hv
    cases hU : U u with
    | false => simp [mask, hU]
    | true =>
      have hp := clean_compression_complement xs B C H u v ((clean u hu hU).1 v hv)
      grind only
  rw [hh]
  unfold dsum
  simp only [isum_mul_left, isum_mul_right]
  rw [clean_complement_degree_sum xs B U H r symB cleanDegree]
  rfl

theorem innerDegree_le_degree (xs : List V) (B : V → V → Int) (U : V → Bool) (a : V)
    (nonnegB : ∀ i j, 0 ≤ B i j) : innerDegree xs B U a ≤ deg xs B a := by
  apply isum_mono
  intro u _
  cases hU : U u with
  | false => simpa [mask, hU] using nonnegB a u
  | true => simp [mask, hU]

theorem compressed_nonneg (xs : List V) (B C : V → V → Int) (W : V → Bool)
    (u v : V) (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j) :
    0 ≤ compressed xs B C W u v := by
  have hp : 0 ≤ restrictedProduct xs B C W u v := by
    apply isum_nonneg
    intro a _
    exact Int.mul_nonneg (Int.mul_nonneg (mask_nonneg W a) (nonnegB u a)) (nonnegC a v)
  unfold compressed
  split <;> omega

/-- Cleared form of (11). The only remaining numerical input is the explicitly
displayed total of the actual compressed matrix, rather than a walk-count oracle. -/
theorem clean_union_incidence_lower (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (r s : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : CleanOn xs B C U)
    (cleanDegree : ∀ u ∈ xs, U u = true → deg xs B u = r)
    (cap : ∀ w ∈ xs, (!H w) = true → deg xs B w ≤ r)
    (total : dsum xs (fun u v => mask U u * mask U v *
        compressed xs B C (fun a => !H a) u v) ≤ size xs U * (1 + r * s)) :
    r * size xs U * size xs U ≤
      (size xs U + size xs (fun a => !H a)) * cut xs B U H +
      r * size xs U * (hammingError xs B C + 1 + r * s) := by
  have hu := union_core_walk_bound xs B C U H (fun a => !H a) r hr symB hB hC cap
  have hsplit := clean_weighted_compression_split xs B C U H r symB symC clean cleanDegree
  have hc : dsum xs (fun u v => mask U u * mask U v *
      compressed xs B C (fun a => !H a) u v * innerDegree xs B (fun a => !H a) v) ≤
    r * dsum xs (fun u v => mask U u * mask U v * compressed xs B C (fun a => !H a) u v) := by
    rw [← dsum_mul_left]
    apply dsum_mono
    intro u _ v hv
    cases hU : U v with
    | false => simp [mask, hU]
    | true =>
      have hp := compressed_nonneg xs B C (fun a => !H a) u v
        (boolean_nonneg B hB) (boolean_nonneg C hC)
      have hn := Int.mul_nonneg (Int.mul_nonneg (mask_nonneg U u) (mask_nonneg U v)) hp
      have hd := innerDegree_le_degree xs B (fun a => !H a) v (boolean_nonneg B hB)
      rw [cleanDegree v hv hU] at hd
      have hh := Int.mul_le_mul_of_nonneg_left hd hn
      grind only
  have ht := Int.mul_le_mul_of_nonneg_left total hr
  grind only

#print axioms clean_weighted_compression_split
#print axioms clean_union_incidence_lower

end CliqueHighCounts128
/- END CliqueHighCounts128.lean -/

/- BEGIN CliqueCompression128.lean; SHA256 bb7092d662b238d80a7dc2fd457ed9809e1f55990b4056f27235cb923a3fdd39 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 10000000

namespace CliqueCompression128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128 CliqueBlock128
variable {V : Type} [DecidableEq V]

def delta (u v : V) : Int := if u = v then 1 else 0

def restrictedProduct (xs : List V) (B C : V → V → Int) (W : V → Bool) (u v : V) : Int :=
  isum xs (fun w => mask W w * B u w * C w v)

def compressed (xs : List V) (B C : V → V → Int) (W : V → Bool) (u v : V) : Int :=
  delta u v + restrictedProduct xs B C W u v

/-- Column-first Boolean convention, matching the finite span theorem. -/
def compressionBool (xs : List V) (B C : V → V → Int) (W : V → Bool) (v u : V) : Bool :=
  decide (compressed xs B C W u v = 1)

def columnCount (xs : List V) (B C : V → V → Int) (U W : V → Bool) (v : V) : Int :=
  isum xs (fun u => mask U u * compressed xs B C W u v)

def totalCount (xs : List V) (B C : V → V → Int) (U W : V → Bool) : Int :=
  dsum xs (fun u v => mask U u * mask U v * compressed xs B C W u v)

theorem innerDegree_le_full (xs : List V) (B : V → V → Int) (U : V → Bool) (v : V)
    (nonnegB : ∀ a b, 0 ≤ B a b) : innerDegree xs B U v ≤ deg xs B v := by
  apply isum_mono
  intro u _
  cases hU : U u with
  | false => simpa [mask, hU] using nonnegB v u
  | true => simp [mask, hU]

theorem restrictedProduct_nonneg (xs : List V) (B C : V → V → Int) (W : V → Bool) (u v : V)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b) :
    0 ≤ restrictedProduct xs B C W u v :=
  isum_nonneg xs _ (fun w _ =>
    Int.mul_nonneg (Int.mul_nonneg (mask_nonneg W w) (nonnegB u w)) (nonnegC w v))

theorem restrictedProduct_le_full (xs : List V) (B C : V → V → Int) (W : V → Bool) (u v : V)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b) :
    restrictedProduct xs B C W u v ≤ prod xs B C u v := by
  apply isum_mono
  intro w _
  cases hW : W w with
  | false => simpa [mask, hW] using Int.mul_nonneg (nonnegB u w) (nonnegC w v)
  | true => simp [mask, hW]

theorem restrictedProduct_partition (xs : List V) (B C : V → V → Int) (H W : V → Bool)
    (partition : ∀ a ∈ xs, W a = !H a) (u v : V) :
    restrictedProduct xs B C W u v + restrictedProduct xs B C H u v = prod xs B C u v := by
  unfold restrictedProduct
  rw [← isum_add]
  apply isum_congr
  intro a ha
  have hp := partition a ha
  cases hH : H a <;> simp [mask, hp, hH]

/-- Exact J-minus-core factorization on every clean row. -/
theorem compressed_complement_identity (xs : List V) (B C : V → V → Int)
    (H W : V → Bool) (u v : V) (hv : v ∈ xs)
    (partition : ∀ a ∈ xs, W a = !H a)
    (cleanR : ∀ a ∈ xs, prod xs B C u a = target u a) :
    compressed xs B C W u v + restrictedProduct xs B C H u v = 1 := by
  have h := restrictedProduct_partition xs B C H W partition u v
  rw [cleanR v hv] at h
  unfold compressed delta
  by_cases huv : u = v
  · subst v
    simp [target] at h ⊢
    omega
  · simp [target, huv] at h ⊢
    omega

theorem compressed_diagonal (xs : List V) (B C : V → V → Int) (W : V → Bool) (u : V)
    (hu : u ∈ xs) (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (cleanR : ∀ a ∈ xs, prod xs B C u a = target u a) :
    compressed xs B C W u u = 1 := by
  have hlo := restrictedProduct_nonneg xs B C W u u nonnegB nonnegC
  have hhi := restrictedProduct_le_full xs B C W u u nonnegB nonnegC
  have hz : prod xs B C u u = 0 := by simpa [target] using cleanR u hu
  rw [hz] at hhi
  have hr : restrictedProduct xs B C W u u = 0 := by omega
  simp [compressed, delta, hr]

theorem compressed_zero_one (xs : List V) (B C : V → V → Int)
    (H W : V → Bool) (u v : V) (hv : v ∈ xs)
    (partition : ∀ a ∈ xs, W a = !H a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (cleanR : ∀ a ∈ xs, prod xs B C u a = target u a) :
    compressed xs B C W u v = 0 ∨ compressed xs B C W u v = 1 := by
  have he := compressed_complement_identity xs B C H W u v hv partition cleanR
  have hH := restrictedProduct_nonneg xs B C H u v nonnegB nonnegC
  have hW := restrictedProduct_nonneg xs B C W u v nonnegB nonnegC
  have hd : 0 ≤ delta u v := by unfold delta; split <;> omega
  have hc : 0 ≤ compressed xs B C W u v := by unfold compressed; omega
  omega

theorem compressionBool_value (xs : List V) (B C : V → V → Int) (W : V → Bool) (u v : V)
    (hbin : compressed xs B C W u v = 0 ∨ compressed xs B C W u v = 1) :
    (if compressionBool xs B C W v u then (1 : Int) else 0) = compressed xs B C W u v := by
  rcases hbin with h | h <;> simp [compressionBool, h]

theorem compressionBool_diagonal (xs : List V) (B C : V → V → Int) (W : V → Bool) (u : V)
    (hu : u ∈ xs) (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (cleanR : ∀ a ∈ xs, prod xs B C u a = target u a) :
    compressionBool xs B C W u u = true := by
  have h := compressed_diagonal xs B C W u hu nonnegB nonnegC cleanR
  simp [compressionBool, h]

theorem selected_delta (xs : List V) (U : V → Bool) (v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) :
    isum xs (fun u => mask U u * delta u v) = mask U v := by
  calc
    _ = isum xs (fun u => if u = v then mask U u else 0) := by
      apply isum_congr
      intro u _
      by_cases huv : u = v <;> simp [delta, huv]
    _ = _ := by rw [isum_delta xs v (mask U) nd]; simp [hv]

theorem column_decomposition (xs : List V) (B C : V → V → Int) (U W : V → Bool) (v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) :
    columnCount xs B C U W v = mask U v +
      isum xs (fun u => mask U u * restrictedProduct xs B C W u v) := by
  unfold columnCount compressed
  have h : isum xs (fun u => mask U u * (delta u v + restrictedProduct xs B C W u v)) =
      isum xs (fun u => mask U u * delta u v + mask U u * restrictedProduct xs B C W u v) := by
    apply isum_congr
    intro u _
    rw [Int.mul_add]
  rw [h, isum_add, selected_delta xs U v nd hv]

theorem restricted_column_identity (xs : List V) (B C : V → V → Int) (U W : V → Bool) (v : V)
    (symB : ∀ a b, B a b = B b a) :
    isum xs (fun u => mask U u * restrictedProduct xs B C W u v) =
      isum xs (fun w => mask W w * innerDegree xs B U w * C w v) := by
  calc
    _ = isum xs (fun u => isum xs (fun w => mask W w * (mask U u * B w u) * C w v)) := by
      apply isum_congr
      intro u _
      unfold restrictedProduct
      rw [← isum_mul_left]
      apply isum_congr
      intro w _
      rw [symB u w]
      grind
    _ = isum xs (fun w => isum xs (fun u => mask W w * (mask U u * B w u) * C w v)) :=
      isum_swap xs xs _
    _ = _ := by
      apply isum_congr
      intro w _
      rw [isum_mul_right, isum_mul_left]
      rfl

/-- Literal compressed column bound for arbitrary intermediate W. -/
theorem compressed_column_bound (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (v : V) (r : Int) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (capB : ∀ w ∈ xs, W w = true → deg xs B w ≤ r) :
    columnCount xs B C U W v ≤ 1 + r * innerDegree xs C W v := by
  have hp : isum xs (fun w => mask W w * innerDegree xs B U w * C w v) ≤
      isum xs (fun w => r * (mask W w * C v w)) := by
    apply isum_mono
    intro w hw
    cases hW : W w with
    | false => simp [mask, hW]
    | true =>
      have hinner := innerDegree_le_full xs B U w nonnegB
      have hcap := capB w hw hW
      have hdegree : innerDegree xs B U w ≤ r := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hdegree (nonnegC w v)
      simpa [mask, hW, symC w v] using hm
  rw [isum_mul_left] at hp
  rw [column_decomposition xs B C U W v nd hv, restricted_column_identity xs B C U W v symB]
  have hmask : mask U v = 1 := by simp [mask, hUv]
  rw [hmask]
  exact Int.add_le_add_left hp 1

theorem totalCount_columns (xs : List V) (B C : V → V → Int) (U W : V → Bool) :
    totalCount xs B C U W = isum xs (fun v => mask U v * columnCount xs B C U W v) := by
  unfold totalCount dsum
  rw [isum_swap]
  apply isum_congr
  intro v _
  unfold columnCount
  rw [← isum_mul_left]
  apply isum_congr
  intro u _
  grind

/-- The total compressed count bound m(1+rs), with no scalar walk-count premise. -/
theorem compressed_total_bound (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (r s : Int) (hr : 0 ≤ r) (nd : xs.Nodup)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (capB : ∀ w ∈ xs, W w = true → deg xs B w ≤ r)
    (cleanDegreeC : ∀ v ∈ xs, U v = true → deg xs C v = s) :
    totalCount xs B C U W ≤ size xs U * (1 + r * s) := by
  rw [totalCount_columns]
  have hp : ∀ v ∈ xs, mask U v * columnCount xs B C U W v ≤ mask U v * (1 + r * s) := by
    intro v hv
    cases hU : U v with
    | false => simp [mask, hU]
    | true =>
      have hcol := compressed_column_bound xs B C U W v r nd hv hU symB symC nonnegB nonnegC capB
      have hd := innerDegree_le_full xs C W v nonnegC
      rw [cleanDegreeC v hv hU] at hd
      have hm := Int.mul_le_mul_of_nonneg_left hd hr
      have hfinal : columnCount xs B C U W v ≤ 1 + r * s := by omega
      simpa [mask, hU] using hfinal
  have h := isum_mono xs _ _ hp
  rw [isum_mul_right] at h
  exact h

#print axioms compressed_complement_identity
#print axioms compressed_diagonal
#print axioms compressed_zero_one
#print axioms compressionBool_value
#print axioms compressionBool_diagonal
#print axioms compressed_column_bound
#print axioms compressed_total_bound

theorem restrictedProduct_highCounts (xs : List V) (B C : V → V → Int) (W : V → Bool) :
    restrictedProduct xs B C W = CliqueHighCounts128.restrictedProduct xs B C W := rfl

theorem compressed_highCounts (xs : List V) (B C : V → V → Int) (W : V → Bool) :
    compressed xs B C W = CliqueHighCounts128.compressed xs B C W := rfl

/-- Full union-core lower bound (11); the compressed total premise is now
derived from the actual matrices and degree caps. -/
theorem clean_union_incidence_lower_full (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (r s : Int) (hr : 0 ≤ r) (nd : xs.Nodup)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1) (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : CleanOn xs B C U)
    (cleanDegreeB : ∀ u ∈ xs, U u = true → deg xs B u = r)
    (cleanDegreeC : ∀ u ∈ xs, U u = true → deg xs C u = s)
    (capB : ∀ w ∈ xs, (!H w) = true → deg xs B w ≤ r) :
    r * size xs U * size xs U ≤
      (size xs U + size xs (fun a => !H a)) * cut xs B U H +
      r * size xs U * (hammingError xs B C + 1 + r * s) := by
  have ht := compressed_total_bound xs B C U (fun a => !H a) r s hr nd symB symC
    (boolean_nonneg B hB) (boolean_nonneg C hC) capB cleanDegreeC
  exact CliqueHighCounts128.clean_union_incidence_lower xs B C U H r s hr symB symC hB hC
    clean cleanDegreeB capB ht

/-- General inner-degree version of the column cap, needed for W=U. -/
theorem compressed_column_bound_inner (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (v : V) (b : Int) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegC : ∀ a d, 0 ≤ C a d)
    (capB : ∀ w ∈ xs, W w = true → innerDegree xs B U w ≤ b) :
    columnCount xs B C U W v ≤ 1 + b * innerDegree xs C W v := by
  have hp : isum xs (fun w => mask W w * innerDegree xs B U w * C w v) ≤
      isum xs (fun w => b * (mask W w * C v w)) := by
    apply isum_mono
    intro w hw
    cases hW : W w with
    | false => simp [mask, hW]
    | true =>
      have hm := Int.mul_le_mul_of_nonneg_right (capB w hw hW) (nonnegC w v)
      simpa [mask, hW, symC w v] using hm
  rw [isum_mul_left] at hp
  rw [column_decomposition xs B C U W v nd hv, restricted_column_identity xs B C U W v symB]
  have hmask : mask U v = 1 := by simp [mask, hUv]
  rw [hmask]
  exact Int.add_le_add_left hp 1

/-- Clean-block column count <=1+bc from actual internal degree caps. -/
theorem clean_block_column_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (b c : Int) (hb : 0 ≤ b)
    (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegC : ∀ a d, 0 ≤ C a d)
    (capB : ∀ w ∈ xs, U w = true → innerDegree xs B U w ≤ b)
    (capC : ∀ w ∈ xs, U w = true → innerDegree xs C U w ≤ c) :
    columnCount xs B C U U v ≤ 1 + b * c := by
  have hc := compressed_column_bound_inner xs B C U U v b nd hv hUv symB symC nonnegC capB
  have hm := Int.mul_le_mul_of_nonneg_left (capC v hv hUv) hb
  omega

theorem isum_filter (xs : List V) (U : V → Bool) (f : V → Int) :
    isum (xs.filter U) f = isum xs (fun u => mask U u * f u) := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    cases hU : U a <;> simp [hU, isum, mask, ih]

theorem filtered_length (xs : List V) (U : V → Bool) :
    ((xs.filter U).length : Int) = size xs U := by
  calc
    _ = isum (xs.filter U) (fun _ => 1) := (isum_one (xs.filter U)).symm
    _ = isum xs (fun u => mask U u * 1) := isum_filter xs U _
    _ = size xs U := by simp [size]

theorem prod_filter (xs : List V) (B C : V → V → Int) (H : V → Bool) (u v : V) :
    prod (xs.filter H) B C u v = restrictedProduct xs B C H u v := by
  unfold prod
  rw [isum_filter]
  apply isum_congr
  intro a _
  grind

theorem columnCount_filter (xs : List V) (B C : V → V → Int) (U W : V → Bool) (v : V) :
    isum (xs.filter U) (fun u => compressed xs B C W u v) = columnCount xs B C U W v :=
  isum_filter xs U _

/-- Exact decomposition interface for the column-first Boolean rank theorem,
on the actual filtered core and clean vertex lists. -/
theorem filtered_complement_bool (xs : List V) (B C : V → V → Int)
    (U H W : V → Bool) (u v : V) (hu : u ∈ xs.filter U) (hv : v ∈ xs.filter U)
    (partition : ∀ a ∈ xs, W a = !H a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (clean : CleanOn xs B C U) :
    (if compressionBool xs B C W v u then (1 : Int) else 0) +
      prod (xs.filter H) B C u v = 1 := by
  have hu' := List.mem_filter.mp hu
  have hv' := List.mem_filter.mp hv
  have cr := (clean u hu'.1 hu'.2).1
  have hb := compressed_zero_one xs B C H W u v hv'.1 partition nonnegB nonnegC cr
  rw [compressionBool_value xs B C W u v hb, prod_filter]
  exact compressed_complement_identity xs B C H W u v hv'.1 partition cr

#print axioms clean_union_incidence_lower_full
#print axioms compressed_column_bound_inner
#print axioms clean_block_column_bound
#print axioms filtered_length
#print axioms prod_filter
#print axioms filtered_complement_bool
end CliqueCompression128
/- END CliqueCompression128.lean -/

/- BEGIN CliqueWeighted128.lean; SHA256 7b969df581d115012b52794e80a85af56c1d211f7644ce496f1eca1db8eb4ad4 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueWeighted128
open MPFClique14
variable {α β γ : Type}

theorem span_map_linear (gs : List (β → Bool))
    (φ : (β → Bool) → (γ → Bool))
    (hz : φ (fun _ => false) = (fun _ => false))
    (hx : ∀ v w, φ (bxor v w) = bxor (φ v) (φ w))
    {v : β → Bool} (hv : BSpan gs v) :
    BSpan (gs.map φ) (φ v) := by
  induction gs generalizing v with
  | nil =>
    have ev : v = (fun _ => false) := by funext j; exact hv j
    rw [ev, hz]
    exact span_zero []
  | cons g gs ih =>
    change BSpan (gs.map φ) (φ v) ∨ BSpan (gs.map φ) (bxor (φ v) (φ g))
    rcases hv with hv | hv
    · exact Or.inl (ih hv)
    · exact Or.inr (by rw [← hx]; exact ih hv)

def eliminate (a : β) (g v : β → Bool) : β → Bool :=
  fun j => Bool.xor (v j) (Bool.and (v a) (g j))

theorem eliminate_zero (a : β) (g : β → Bool) :
    eliminate a g (fun _ => false) = (fun _ => false) := by
  funext j
  simp [eliminate]

theorem eliminate_xor (a : β) (g v w : β → Bool) :
    eliminate a g (bxor v w) = bxor (eliminate a g v) (eliminate a g w) := by
  funext j
  simp only [eliminate, bxor]
  cases v a <;> cases w a <;> cases v j <;> cases w j <;> cases g j <;> rfl

theorem eliminate_self (a : β) (g : β → Bool) (hg : g a = true) :
    eliminate a g g = (fun _ => false) := by
  funext j
  simp [eliminate, hg]

theorem eliminate_fixed (a : β) (g v : β → Bool) (hv : v a = false) :
    eliminate a g v = v := by
  funext j
  simp [eliminate, hv]

theorem span_drop_zero (gs : List (β → Bool)) {v : β → Bool}
    (hv : BSpan ((fun _ => false)::gs) v) : BSpan gs v := by
  rcases hv with hv | hv
  · exact hv
  · have eq : bxor v (fun _ => false) = v := by
      funext j
      simp [bxor]
    rw [eq] at hv
    exact hv

theorem span_true_witness (gs : List (β → Bool)) {v : β → Bool}
    (hv : BSpan gs v) (a : β) (ha : v a = true) :
    ∃ g ∈ gs, g a = true := by
  induction gs generalizing v with
  | nil =>
    have hf := hv a
    rw [ha] at hf
    contradiction
  | cons g gs ih =>
    cases hg : g a with
    | true => exact ⟨g, by simp, hg⟩
    | false =>
      rcases hv with hv | hv
      · obtain ⟨z,hz,hza⟩ := ih hv ha
        exact ⟨z,by simp [hz],hza⟩
      · have hb : bxor v g a = true := by simp [bxor, hg, ha]
        obtain ⟨z,hz,hza⟩ := ih hv hb
        exact ⟨z,by simp [hz],hza⟩

theorem span_zero_coordinate_reduce (gs : List (β → Bool)) (a : β)
    (hn : ∃ g ∈ gs, g a = true) :
    ∃ reduced : List (β → Bool), reduced.length+1=gs.length ∧
      ∀ v, BSpan gs v → v a = false → BSpan reduced v := by
  induction gs with
  | nil => simp at hn
  | cons g gs ih =>
    cases hg : g a with
    | true =>
      let reduced := gs.map (eliminate a g)
      refine ⟨reduced, by simp [reduced], ?_⟩
      intro v hv hfalse
      have hm := span_map_linear (g::gs) (eliminate a g)
        (eliminate_zero a g) (eliminate_xor a g) hv
      rw [eliminate_fixed a g v hfalse] at hm
      simp only [List.map_cons, eliminate_self a g hg] at hm
      exact span_drop_zero _ hm
    | false =>
      have tail : ∃ z ∈ gs, z a = true := by
        obtain ⟨z,hz,hza⟩ := hn
        simp only [List.mem_cons] at hz
        rcases hz with rfl | hz
        · rw [hg] at hza; contradiction
        · exact ⟨z,hz,hza⟩
      obtain ⟨reduced, hlen, reduce⟩ := ih tail
      refine ⟨g::reduced, by simp only [List.length_cons]; omega, ?_⟩
      intro v hv hfalse
      change BSpan reduced v ∨ BSpan reduced (bxor v g)
      rcases hv with hv | hv
      · exact Or.inl (reduce v hv hfalse)
      · exact Or.inr (reduce _ hv (by simp [bxor, hfalse, hg]))

theorem span_triangular_bound (gs : List (α → Bool)) (l : List α)
    (row : α → α → Bool)
    (hs : ∀ a ∈ l, BSpan gs (row a))
    (diag : ∀ a ∈ l, row a a = true)
    (tri : l.Pairwise (fun a b => row a b = false)) :
    l.length ≤ gs.length := by
  classical
  induction l generalizing gs row with
  | nil => simp
  | cons a l ih =>
    have ha := hs a (by simp)
    have da := diag a (by simp)
    have tw := List.pairwise_cons.mp tri
    obtain ⟨reduced, hlen, reduce⟩ :=
      span_zero_coordinate_reduce gs a (span_true_witness gs ha a da)
    let row' : α → α → Bool := fun i =>
      if row i a then bxor (row i) (row a) else row i
    have sp : ∀ i ∈ l, BSpan reduced (row' i) := by
      intro i hi
      apply reduce
      · unfold row'
        split
        · exact span_xor gs (hs i (by simp [hi])) ha
        · exact hs i (by simp [hi])
      · cases hia : row i a <;> simp [row', hia, bxor, da]
    have eq : ∀ i j, j ∈ l → row' i j = row i j := by
      intro i j hj
      cases hia : row i a <;> simp [row', hia, bxor, tw.1 j hj]
    have dg : ∀ i ∈ l, row' i i = true := by
      intro i hi
      rw [eq i i hi]
      exact diag i (by simp [hi])
    have tr : l.Pairwise (fun i j => row' i j = false) := by
      apply List.Pairwise.imp_of_mem _ tw.2
      intro i j _ hj hij
      rw [eq i j hj]
      exact hij
    have bound := ih reduced row' sp dg tr
    simp only [List.length_cons]
    omega

theorem exists_le_average (l : List α) (f : α → Nat) (D : Nat)
    (hne : l ≠ []) (hsum : nsum l f ≤ l.length*D) :
    ∃ a ∈ l, f a ≤ D := by
  classical
  apply Classical.byContradiction
  intro hn
  have hl : 0 < l.length := by
    cases l with
    | nil => contradiction
    | cons a l => simp
  have all : ∀ a ∈ l, D+1 ≤ f a := by
    intro a ha
    by_cases h : D+1 ≤ f a
    · exact h
    · have small : f a ≤ D := by omega
      exact False.elim (hn ⟨a,ha,small⟩)
  have low := nsum_mono l all
  rw [nsum_const, Nat.mul_add, Nat.mul_one] at low
  omega

/- Weighted harmonic bound in its denominator-cleared form. The vectors
   `row a` may be columns of the original matrix. The inequality for each
   individual vector is its literal support size times its integer weight.
   There is no assumed rank oracle or triangular-packing premise. -/
theorem span_weighted_bound (gs : List (α → Bool)) (l : List α)
    (row : α → α → Bool) (w : α → Nat) (D : Nat)
    (hs : ∀ a ∈ l, BSpan gs (row a))
    (diag : ∀ a ∈ l, row a a = true)
    (sparse : ∀ a ∈ l, nsum l (fun j => bit (row a j))*w a ≤ D) :
    nsum l w ≤ gs.length*D := by
  classical
  by_cases hnil : l=[]
  · simp [hnil]
  have total : nsum l (fun j => nsum l (fun a => if row a j then w a else 0))
      ≤ l.length*D := by
    rw [nsum_swap]
    calc
      nsum l (fun a => nsum l (fun j => if row a j then w a else 0))
          = nsum l (fun a => nsum l (fun j => bit (row a j))*w a) := by
        apply nsum_congr
        intro a _
        rw [← nsum_mul_right]
        apply nsum_congr
        intro j _
        cases row a j <;> simp [bit]
      _ ≤ nsum l (fun _ => D) := nsum_mono l sparse
      _ = l.length*D := nsum_const l D
  obtain ⟨pivot,hp,hstar⟩ := exists_le_average l
    (fun j => nsum l (fun a => if row a j then w a else 0)) D hnil total
  obtain ⟨reduced,hlen,reduce⟩ := span_zero_coordinate_reduce gs pivot
    (span_true_witness gs (hs pivot hp) pivot (diag pivot hp))
  let rest := l.filter (fun a => !(row a pivot))
  have sub : rest ⊆ l := by
    intro a ha
    exact (List.mem_filter.mp ha).1
  have falseAt : ∀ a ∈ rest, row a pivot = false := by
    intro a ha
    have h := (List.mem_filter.mp ha).2
    cases he : row a pivot with
    | false => rfl
    | true => simp [he] at h
  have sp : ∀ a ∈ rest, BSpan reduced (row a) := by
    intro a ha
    exact reduce _ (hs a (sub ha)) (falseAt a ha)
  have dg : ∀ a ∈ rest, row a a = true := fun a ha => diag a (sub ha)
  have sparse' : ∀ a ∈ rest, nsum rest (fun j => bit (row a j))*w a ≤ D := by
    intro a ha
    apply Nat.le_trans (Nat.mul_le_mul_right (w a) (nsum_filter_le l _ _))
    exact sparse a (sub ha)
  have inductiveBound := span_weighted_bound reduced rest row w D sp dg sparse'
  have partition := nsum_partition l (fun a => row a pivot) w
  rw [nsum_filter] at partition
  change nsum l (fun a => if row a pivot then w a else 0) + nsum rest w = nsum l w at partition
  have eq : gs.length*D = reduced.length*D+D := by
    rw [← hlen, Nat.add_mul, Nat.one_mul]
  rw [eq]
  omega
termination_by gs.length
decreasing_by omega

theorem literal_complement_weighted_bound [DecidableEq α]
    (core vertices : List α) (B C : Matrix α) (N : α → α → Bool)
    (w : α → Nat) (D : Nat)
    (binB : ∀ i j, B i j ≤ 1) (binC : ∀ i j, C i j ≤ 1)
    (decomp : ∀ u ∈ vertices, ∀ v ∈ vertices,
      bit (N v u) + entry core B C u v = 1)
    (diag : ∀ v ∈ vertices, N v v = true)
    (cap : ∀ v ∈ vertices, nsum vertices (fun u => bit (N v u))*w v ≤ D) :
    nsum vertices w ≤ (core.length+1)*D := by
  have eq : ∀ v ∈ vertices, ∀ u ∈ vertices,
      coreComplement core B C v u = N v u := by
    intro v hv u hu
    have hd := decomp u hu v hv
    cases hn : N v u with
    | false =>
      have he : entry core B C u v = 1 := by simp [bit,hn] at hd; exact hd
      simp [coreComplement,he]
    | true =>
      have he : entry core B C u v = 0 := by simp [bit,hn] at hd; exact hd
      simp [coreComplement,he]
  have bound := span_weighted_bound
    ((fun _ : α => true)::core.map (fun a u => decide (B u a=1)))
    vertices (coreComplement core B C) w D
    (fun v _ => coreComplement_span core B C binB binC v)
    (by intro v hv; rw [eq v hv v hv]; exact diag v hv)
    (by
      intro v hv
      have he := nsum_congr vertices (fun u hu => congrArg bit (eq v hv u hu))
      rw [he]
      exact cap v hv)
  simpa [List.length_cons, List.length_map, Nat.add_comm] using bound

theorem reciprocal_pair (d f x y D : Nat) (hD : 0 < D)
    (hx : x*d=D) (hy : y*f=D) : 2*D ≤ x*f+y*d := by
  have hx' : (x : Int)*(d : Int)=(D : Int) := by
    simpa only [Int.natCast_mul] using congrArg (fun a : Nat => (a : Int)) hx
  have hy' : (y : Int)*(f : Int)=(D : Int) := by
    simpa only [Int.natCast_mul] using congrArg (fun a : Nat => (a : Int)) hy
  have sq := Int.sq_nonneg ((d : Int)-(f : Int))
  have pos := Int.mul_nonneg
    (Int.mul_nonneg (Int.natCast_nonneg x) (Int.natCast_nonneg y)) sq
  have identity : (x : Int)*(y : Int)*((d : Int)-(f : Int))^2 =
      (D : Int)*((x : Int)*(f : Int)+(y : Int)*(d : Int)-2*(D : Int)) := by
    grind
  rw [identity] at pos
  have hD' : (0 : Int)<(D : Int) := by omega
  have good : (0 : Int) ≤ (x : Int)*(f : Int)+(y : Int)*(d : Int)-2*(D : Int) := by
    by_cases h : (0 : Int) ≤ (x : Int)*(f : Int)+(y : Int)*(d : Int)-2*(D : Int)
    · exact h
    · have negative := Int.mul_neg_of_pos_of_neg hD' (by omega :
          (x : Int)*(f : Int)+(y : Int)*(d : Int)-2*(D : Int)<0)
      omega
  have cast : (2*D : Nat) ≤ x*f+y*d := by omega
  exact cast

theorem nsum_product (l : List α) (f g : α → Nat) :
    nsum l (fun i => nsum l (fun j => f i*g j)) = nsum l f*nsum l g := by
  have eq := nsum_congr l (fun i _ => nsum_mul_left l g (f i))
  rw [eq, nsum_mul_right]

theorem common_denominator_cauchy (l : List α) (y d reciprocal : α → Nat)
    (D : Nat) (hD : 0 < D)
    (common : ∀ i ∈ l, reciprocal i*d i=D) :
    D*nsum l y*nsum l y ≤
      nsum l (fun i => y i*reciprocal i)*nsum l (fun i => y i*d i) := by
  have pair : ∀ i ∈ l, ∀ j ∈ l,
      2*D*(y i*y j) ≤ (y i*reciprocal i)*(y j*d j)+(y i*d i)*(y j*reciprocal j) := by
    intro i hi j hj
    have h := Nat.mul_le_mul_right (y i*y j)
      (reciprocal_pair (d i) (d j) (reciprocal i) (reciprocal j) D hD
        (common i hi) (common j hj))
    grind
  have h := nsum_mono l (fun i hi => nsum_mono l (fun j hj => pair i hi j hj))
  have left : nsum l (fun i => nsum l (fun j => 2*D*(y i*y j))) =
      2*D*(nsum l y*nsum l y) := by
    simp only [nsum_mul_left]
    rw [nsum_mul_right]
  have right : nsum l (fun i => nsum l (fun j =>
      (y i*reciprocal i)*(y j*d j)+(y i*d i)*(y j*reciprocal j))) =
      2*(nsum l (fun i => y i*reciprocal i)*nsum l (fun i => y i*d i)) := by
    simp only [nsum_add]
    rw [nsum_product, nsum_product]
    grind
  rw [left,right] at h
  have eq : 2*D*(nsum l y*nsum l y)=2*(D*nsum l y*nsum l y) := by grind
  rw [eq] at h
  omega

theorem positive_common_denominator (l : List α) (d : α → Nat)
    (positive : ∀ i ∈ l, 0 < d i) :
    ∃ D, 0 < D ∧ ∃ reciprocal : α → Nat,
      ∀ i ∈ l, reciprocal i*d i=D := by
  classical
  induction l with
  | nil => exact ⟨1,by omega,fun _ => 0,by simp⟩
  | cons a l ih =>
    obtain ⟨D,hD,reciprocal,common⟩ := ih (by
      intro i hi
      exact positive i (List.mem_cons_of_mem a hi))
    refine ⟨d a*D, Nat.mul_pos (positive a (by simp)) hD,
      (fun i => if i=a then D else d a*reciprocal i), ?_⟩
    intro i hi
    by_cases hia : i=a
    · subst i
      simp [Nat.mul_comm]
    · have hil : i ∈ l := by simpa [hia] using hi
      have he := common i hil
      simp only [ite_eq_right hia]
      grind

/- Cauchy and the weighted support bound combine without division, real
   numbers, eigenvalues, or an external rank premise. The common denominator
   is constructed from the finite list of positive support upper bounds. -/
theorem span_weighted_quadratic (gs : List (α → Bool)) (l : List α)
    (row : α → α → Bool) (y d : α → Nat) (r : Nat)
    (hs : ∀ a ∈ l, BSpan gs (row a))
    (diag : ∀ a ∈ l, row a a = true)
    (positive : ∀ a ∈ l, 0 < d a)
    (support : ∀ a ∈ l, nsum l (fun j => bit (row a j)) ≤ d a)
    (weight : ∀ a ∈ l, y a ≤ r) :
    (nsum l y)^2 ≤ r*gs.length*nsum l (fun a => y a*d a) := by
  obtain ⟨D,hD,reciprocal,common⟩ := positive_common_denominator l d positive
  have cap : ∀ a ∈ l,
      nsum l (fun j => bit (row a j))*(y a*reciprocal a) ≤ r*D := by
    intro a ha
    calc
      nsum l (fun j => bit (row a j))*(y a*reciprocal a)
          ≤ d a*(y a*reciprocal a) :=
        Nat.mul_le_mul_right (y a*reciprocal a) (support a ha)
      _ = y a*D := by have he := common a ha; grind
      _ ≤ r*D := Nat.mul_le_mul_right D (weight a ha)
  have hb := span_weighted_bound gs l row (fun a => y a*reciprocal a)
    (r*D) hs diag cap
  have hc := common_denominator_cauchy l y d reciprocal D hD common
  have hm := Nat.mul_le_mul_right (nsum l (fun a => y a*d a)) hb
  have total : D*(nsum l y)^2 ≤ D*(r*gs.length*nsum l (fun a => y a*d a)) := by
    grind
  exact Nat.le_of_mul_le_mul_left total hD

theorem literal_complement_weighted_quadratic [DecidableEq α]
    (core vertices : List α) (B C : Matrix α) (N : α → α → Bool)
    (y d : α → Nat) (r : Nat)
    (binB : ∀ i j, B i j ≤ 1) (binC : ∀ i j, C i j ≤ 1)
    (decomp : ∀ u ∈ vertices, ∀ v ∈ vertices,
      bit (N v u) + entry core B C u v = 1)
    (diag : ∀ v ∈ vertices, N v v = true)
    (positive : ∀ v ∈ vertices, 0 < d v)
    (support : ∀ v ∈ vertices, nsum vertices (fun u => bit (N v u)) ≤ d v)
    (weight : ∀ v ∈ vertices, y v ≤ r) :
    (nsum vertices y)^2 ≤ r*(core.length+1)*nsum vertices (fun v => y v*d v) := by
  obtain ⟨D,hD,reciprocal,common⟩ :=
    positive_common_denominator vertices d positive
  have cap : ∀ v ∈ vertices,
      nsum vertices (fun u => bit (N v u))*(y v*reciprocal v) ≤ r*D := by
    intro v hv
    calc
      nsum vertices (fun u => bit (N v u))*(y v*reciprocal v)
          ≤ d v*(y v*reciprocal v) :=
        Nat.mul_le_mul_right (y v*reciprocal v) (support v hv)
      _ = y v*D := by have he := common v hv; grind
      _ ≤ r*D := Nat.mul_le_mul_right D (weight v hv)
  have hb := literal_complement_weighted_bound core vertices B C N
    (fun v => y v*reciprocal v) (r*D) binB binC decomp diag cap
  have hc := common_denominator_cauchy vertices y d reciprocal D hD common
  have hm := Nat.mul_le_mul_right (nsum vertices (fun v => y v*d v)) hb
  have total : D*(nsum vertices y)^2 ≤
      D*(r*(core.length+1)*nsum vertices (fun v => y v*d v)) := by
    grind
  exact Nat.le_of_mul_le_mul_left total hD

end CliqueWeighted128

#print axioms CliqueWeighted128.span_triangular_bound
#print axioms CliqueWeighted128.span_weighted_bound
#print axioms CliqueWeighted128.literal_complement_weighted_bound
#print axioms CliqueWeighted128.reciprocal_pair
#print axioms CliqueWeighted128.common_denominator_cauchy
#print axioms CliqueWeighted128.positive_common_denominator
#print axioms CliqueWeighted128.span_weighted_quadratic
#print axioms CliqueWeighted128.literal_complement_weighted_quadratic
/- END CliqueWeighted128.lean -/

/- BEGIN CliqueWeightedInt128.lean; SHA256 ff5dea278e42e2b074c06912373e0fbebb1074b3cfde6ee710dbcb497377ec2d -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueWeightedInt128
open MPFClique14 CliqueWeighted128 CliqueReciprocityDirector
variable {V : Type} [DecidableEq V]

theorem nat_sum_cast (xs : List V) (f : V → Nat) :
    (nsum xs f : Int) = isum xs (fun v => (f v : Int)) := by
  induction xs with
  | nil => simp [nsum,isum]
  | cons a xs ih => simp only [nsum_cons,isum,Int.natCast_add,ih]

theorem to_nat_sum_cast (xs : List V) (f : V → Int)
    (nonneg : ∀ v ∈ xs, 0 ≤ f v) :
    (nsum xs (fun v => (f v).toNat) : Int) = isum xs f := by
  rw [nat_sum_cast]
  apply isum_congr
  intro v hv
  exact Int.toNat_of_nonneg (nonneg v hv)

theorem to_nat_entry_cast (xs : List V) (B C : V → V → Int) (u v : V)
    (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j) :
    (entry xs (fun i j => (B i j).toNat) (fun i j => (C i j).toNat) u v : Int) =
      prod xs B C u v := by
  unfold entry prod
  rw [nat_sum_cast]
  apply isum_congr
  intro a _
  rw [Int.natCast_mul,Int.toNat_of_nonneg (nonnegB u a),
    Int.toNat_of_nonneg (nonnegC a v)]

/- Integer version of the literal matrix theorem. The sum and product are
   exactly the common graph definitions used by the other Agent128 modules.
   N remains column first, N v u = N_(u,v). -/
theorem literal_int_complement_weighted_quadratic
    (core vertices : List V) (B C : V → V → Int) (N : V → V → Bool)
    (y d : V → Int) (r : Int)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (decomp : ∀ u ∈ vertices, ∀ v ∈ vertices,
      (bit (N v u) : Int) + prod core B C u v = 1)
    (diag : ∀ v ∈ vertices, N v v = true)
    (rnonneg : 0 ≤ r)
    (positive : ∀ v ∈ vertices, 0 < d v)
    (support : ∀ v ∈ vertices,
      isum vertices (fun u => (bit (N v u) : Int)) ≤ d v)
    (weightNonneg : ∀ v ∈ vertices, 0 ≤ y v)
    (weight : ∀ v ∈ vertices, y v ≤ r) :
    (isum vertices y)^2 ≤ r*((core.length : Int)+1)*
      isum vertices (fun v => y v*d v) := by
  have nonnegB : ∀ i j, 0 ≤ B i j := by
    intro i j
    rcases binB i j with h | h <;> omega
  have nonnegC : ∀ i j, 0 ≤ C i j := by
    intro i j
    rcases binC i j with h | h <;> omega
  have bnB : ∀ i j, (B i j).toNat ≤ 1 := by
    intro i j
    rcases binB i j with h | h <;> simp [h]
  have bnC : ∀ i j, (C i j).toNat ≤ 1 := by
    intro i j
    rcases binC i j with h | h <;> simp [h]
  have dn : ∀ u ∈ vertices, ∀ v ∈ vertices,
      bit (N v u) + entry core (fun i j => (B i j).toNat)
        (fun i j => (C i j).toNat) u v = 1 := by
    intro u hu v hv
    have he := to_nat_entry_cast core B C u v nonnegB nonnegC
    have hd := decomp u hu v hv
    omega
  have pn : ∀ v ∈ vertices, 0 < (d v).toNat := by
    intro v hv
    have h := positive v hv
    omega
  have sn : ∀ v ∈ vertices, nsum vertices (fun u => bit (N v u)) ≤ (d v).toNat := by
    intro v hv
    have he := nat_sum_cast vertices (fun u => bit (N v u))
    have hs := support v hv
    omega
  have wn : ∀ v ∈ vertices, (y v).toNat ≤ r.toNat := by
    intro v hv
    exact Int.toNat_le_toNat (weight v hv)
  have bound := literal_complement_weighted_quadratic core vertices
    (fun i j => (B i j).toNat) (fun i j => (C i j).toNat) N
    (fun v => (y v).toNat) (fun v => (d v).toNat) r.toNat
    bnB bnC dn diag pn sn wn
  have cast := Int.ofNat_le.mpr bound
  have sy := to_nat_sum_cast vertices y weightNonneg
  have sz : (nsum vertices (fun v => (y v).toNat*(d v).toNat) : Int) =
      isum vertices (fun v => y v*d v) := by
    rw [nat_sum_cast]
    apply isum_congr
    intro v hv
    rw [Int.natCast_mul, Int.toNat_of_nonneg (weightNonneg v hv),
      Int.toNat_of_nonneg (Int.le_of_lt (positive v hv))]
  simpa only [Int.natCast_pow,Int.natCast_mul,Int.natCast_add,
    Int.natCast_one,Int.toNat_of_nonneg rnonneg,sy,sz] using cast

theorem literal_int_complement_weighted_degree
    (core vertices : List V) (B C : V → V → Int) (N : V → V → Bool)
    (y c : V → Int) (r : Int)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (decomp : ∀ u ∈ vertices, ∀ v ∈ vertices,
      (bit (N v u) : Int) + prod core B C u v = 1)
    (diag : ∀ v ∈ vertices, N v v = true)
    (rnonneg : 0 ≤ r)
    (cnonneg : ∀ v ∈ vertices, 0 ≤ c v)
    (support : ∀ v ∈ vertices,
      isum vertices (fun u => (bit (N v u) : Int)) ≤ 1+r*c v)
    (weightNonneg : ∀ v ∈ vertices, 0 ≤ y v)
    (weight : ∀ v ∈ vertices, y v ≤ r) :
    (isum vertices y)^2 ≤ r*((core.length : Int)+1)*
      (isum vertices y+r*isum vertices (fun v => y v*c v)) := by
  have positive : ∀ v ∈ vertices, 0 < 1+r*c v := by
    intro v hv
    have h := Int.mul_nonneg rnonneg (cnonneg v hv)
    omega
  have bound := literal_int_complement_weighted_quadratic core vertices B C N y
    (fun v => 1+r*c v) r binB binC decomp diag rnonneg positive support weightNonneg weight
  have expand : isum vertices (fun v => y v*(1+r*c v)) =
      isum vertices y+r*isum vertices (fun v => y v*c v) := by
    calc
      _ = isum vertices (fun v => y v+r*(y v*c v)) := by
        apply isum_congr
        intro v _
        grind
      _ = _ := by rw [isum_add,isum_mul_left]
  rw [expand] at bound
  exact bound

theorem literal_int_complement_unweighted_bound
    (core vertices : List V) (B C : V → V → Int) (N : V → V → Bool) (D : Int)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (decomp : ∀ u ∈ vertices, ∀ v ∈ vertices,
      (bit (N v u) : Int) + prod core B C u v = 1)
    (diag : ∀ v ∈ vertices, N v v = true)
    (Dnonneg : 0 ≤ D)
    (support : ∀ v ∈ vertices,
      isum vertices (fun u => (bit (N v u) : Int)) ≤ D) :
    (vertices.length : Int) ≤ ((core.length : Int)+1)*D := by
  have nonnegB : ∀ i j, 0 ≤ B i j := by
    intro i j
    rcases binB i j with h | h <;> omega
  have nonnegC : ∀ i j, 0 ≤ C i j := by
    intro i j
    rcases binC i j with h | h <;> omega
  have bnB : ∀ i j, (B i j).toNat ≤ 1 := by
    intro i j
    rcases binB i j with h | h <;> simp [h]
  have bnC : ∀ i j, (C i j).toNat ≤ 1 := by
    intro i j
    rcases binC i j with h | h <;> simp [h]
  have dn : ∀ u ∈ vertices, ∀ v ∈ vertices,
      bit (N v u) + entry core (fun i j => (B i j).toNat)
        (fun i j => (C i j).toNat) u v = 1 := by
    intro u hu v hv
    have he := to_nat_entry_cast core B C u v nonnegB nonnegC
    have hd := decomp u hu v hv
    omega
  have cap : ∀ v ∈ vertices,
      nsum vertices (fun u => bit (N v u))*(1:Nat) ≤ D.toNat := by
    intro v hv
    have he := nat_sum_cast vertices (fun u => bit (N v u))
    have hs := support v hv
    omega
  have bound := literal_complement_weighted_bound core vertices
    (fun i j => (B i j).toNat) (fun i j => (C i j).toNat) N
    (fun _ => 1) D.toNat bnB bnC dn diag cap
  simp only [nsum_const,Nat.mul_one] at bound
  have cast := Int.ofNat_le.mpr bound
  simpa only [Int.natCast_mul,Int.natCast_add,Int.natCast_one,
    Int.toNat_of_nonneg Dnonneg] using cast

end CliqueWeightedInt128

#print axioms CliqueWeightedInt128.literal_int_complement_weighted_quadratic
#print axioms CliqueWeightedInt128.literal_int_complement_weighted_degree
#print axioms CliqueWeightedInt128.literal_int_complement_unweighted_bound
/- END CliqueWeightedInt128.lean -/

/- BEGIN CliqueWeightedCompression128.lean; SHA256 e42cee54abf42ca50a2167ba8eb4684ef7d3fe8dc8fd9973db455b9c21540e32 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueWeightedCompression128
open MPFClique14 CliqueWeightedInt128 CliqueReciprocityDirector CliqueCover128 CliqueCore128
open CliqueSupport128 CliqueCompression128
variable {V : Type} [DecidableEq V]

theorem compression_bit_value (xs : List V) (B C : V → V → Int) (W : V → Bool) (u v : V)
    (hbin : compressed xs B C W u v = 0 ∨ compressed xs B C W u v = 1) :
    (bit (compressionBool xs B C W v u) : Int) = compressed xs B C W u v := by
  have h := compressionBool_value xs B C W u v hbin
  cases he : compressionBool xs B C W v u <;> simpa [bit,he] using h

theorem filtered_column_bits (xs : List V) (B C : V → V → Int)
    (U H W : V → Bool) (v : V) (hv : v ∈ xs.filter U)
    (partition : ∀ a ∈ xs, W a = !H a)
    (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j)
    (clean : CleanOn xs B C U) :
    isum (xs.filter U) (fun u => (bit (compressionBool xs B C W v u) : Int)) =
      columnCount xs B C U W v := by
  calc
    _ = isum (xs.filter U) (fun u => compressed xs B C W u v) := by
      apply isum_congr
      intro u hu
      have hu' := List.mem_filter.mp hu
      have hv' := List.mem_filter.mp hv
      exact compression_bit_value xs B C W u v
        (compressed_zero_one xs B C H W u v hv'.1 partition nonnegB nonnegC
          (clean u hu'.1 hu'.2).1)
    _ = _ := columnCount_filter xs B C U W v

/- Full graph-to-weighted-quadratic bridge: all matrix entries, core factors,
   diagonal values, spans, finite Cauchy, and column counts are derived.
   The only weight hypotheses are their actual nonnegativity and cap by r. -/
theorem clean_compression_weighted_quadratic
    (xs : List V) (B C : V → V → Int) (U H W : V → Bool) (y : V → Int) (r : Int)
    (nd : xs.Nodup)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (partition : ∀ a ∈ xs, W a = !H a)
    (clean : CleanOn xs B C U) (rnonneg : 0 ≤ r)
    (capB : ∀ w ∈ xs, W w = true → deg xs B w ≤ r)
    (weightNonneg : ∀ v ∈ xs, U v = true → 0 ≤ y v)
    (weight : ∀ v ∈ xs, U v = true → y v ≤ r) :
    (isum xs (fun v => mask U v*y v))^2 ≤ r*(size xs H+1)*
      (isum xs (fun v => mask U v*y v) +
        r*isum xs (fun v => mask U v*y v*innerDegree xs C W v)) := by
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have decomp : ∀ u ∈ xs.filter U, ∀ v ∈ xs.filter U,
      (bit (compressionBool xs B C W v u) : Int)+prod (xs.filter H) B C u v=1 := by
    intro u hu v hv
    have h := filtered_complement_bool xs B C U H W u v hu hv partition nonnegB nonnegC clean
    cases he : compressionBool xs B C W v u <;> simpa [bit,he] using h
  have diag : ∀ v ∈ xs.filter U, compressionBool xs B C W v v = true := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact compressionBool_diagonal xs B C W v hv'.1 nonnegB nonnegC (clean v hv'.1 hv'.2).1
  have positive : ∀ v ∈ xs.filter U, 0 ≤ innerDegree xs C W v := by
    intro v _
    exact innerDegree_nonneg xs C W v nonnegC
  have support : ∀ v ∈ xs.filter U,
      isum (xs.filter U) (fun u => (bit (compressionBool xs B C W v u) : Int)) ≤
        1+r*innerDegree xs C W v := by
    intro v hv
    rw [filtered_column_bits xs B C U H W v hv partition nonnegB nonnegC clean]
    have hv' := List.mem_filter.mp hv
    exact compressed_column_bound xs B C U W v r nd hv'.1 hv'.2
      symB symC nonnegB nonnegC capB
  have wn : ∀ v ∈ xs.filter U, 0 ≤ y v := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact weightNonneg v hv'.1 hv'.2
  have wc : ∀ v ∈ xs.filter U, y v ≤ r := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact weight v hv'.1 hv'.2
  have h := literal_int_complement_weighted_degree (xs.filter H) (xs.filter U)
    B C (compressionBool xs B C W) y (innerDegree xs C W) r binB binC decomp diag
    rnonneg positive support wn wc
  simpa only [isum_filter,filtered_length,Int.mul_assoc] using h

theorem clean_core_incidence_weighted_quadratic
    (xs : List V) (B C : V → V → Int) (U H HB W : V → Bool) (r : Int)
    (nd : xs.Nodup)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (partition : ∀ a ∈ xs, W a = !H a)
    (clean : CleanOn xs B C U) (rnonneg : 0 ≤ r)
    (capB : ∀ w ∈ xs, W w = true → deg xs B w ≤ r)
    (cleanDegreeB : ∀ v ∈ xs, U v = true → deg xs B v = r) :
    (isum xs (fun v => mask U v*innerDegree xs B HB v))^2 ≤ r*(size xs H+1)*
      (isum xs (fun v => mask U v*innerDegree xs B HB v) +
        r*isum xs (fun v => mask U v*innerDegree xs B HB v*innerDegree xs C W v)) := by
  apply clean_compression_weighted_quadratic xs B C U H W (innerDegree xs B HB) r
    nd symB symC binB binC partition clean rnonneg capB
  · intro v _ _
    exact innerDegree_nonneg xs B HB v (boolean_nonneg B binB)
  · intro v hv hUv
    have h := innerDegree_le_full xs B HB v (boolean_nonneg B binB)
    rw [cleanDegreeB v hv hUv] at h
    exact h

end CliqueWeightedCompression128

#print axioms CliqueWeightedCompression128.clean_compression_weighted_quadratic
#print axioms CliqueWeightedCompression128.clean_core_incidence_weighted_quadratic
/- END CliqueWeightedCompression128.lean -/

/- BEGIN CliqueFirstRank128.lean; SHA256 5410cb4b7d27245e3d9b101a158129fc28ec84a192b320c47c6c5223b88873a6 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueFirstRank128
open MPFClique14 CliqueWeightedInt128 CliqueWeightedCompression128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128
variable {V : Type} [DecidableEq V]

/-- The first compression bound, derived from literal clean matrix entries,
    actual internal degree caps, and a finite Boolean-span argument. -/
theorem clean_first_rank_bound
    (xs : List V) (B C : V → V → Int) (U : V → Bool) (b c : Int)
    (nd : xs.Nodup) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : CleanOn xs B C U)
    (capB : ∀ u ∈ xs, U u = true → innerDegree xs B U u ≤ b)
    (capC : ∀ u ∈ xs, U u = true → innerDegree xs C U u ≤ c) :
    size xs U ≤ (size xs (fun u => !U u) + 1) * (1 + b*c) := by
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have partition : ∀ a ∈ xs, U a = !(fun u => !U u) a := by
    intro a _
    simp
  have decomp : ∀ u ∈ xs.filter U, ∀ v ∈ xs.filter U,
      (bit (compressionBool xs B C U v u) : Int) +
        prod (xs.filter (fun a => !U a)) B C u v = 1 := by
    intro u hu v hv
    have h := filtered_complement_bool xs B C U (fun a => !U a) U
      u v hu hv partition nonnegB nonnegC clean
    cases he : compressionBool xs B C U v u <;> simpa [bit, he] using h
  have diag : ∀ v ∈ xs.filter U, compressionBool xs B C U v v = true := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact compressionBool_diagonal xs B C U v hv'.1 nonnegB nonnegC
      (clean v hv'.1 hv'.2).1
  have support : ∀ v ∈ xs.filter U,
      isum (xs.filter U) (fun u => (bit (compressionBool xs B C U v u) : Int)) ≤ 1+b*c := by
    intro v hv
    rw [filtered_column_bits xs B C U (fun a => !U a) U v hv partition nonnegB nonnegC clean]
    have hv' := List.mem_filter.mp hv
    exact clean_block_column_bound xs B C U v b c hb nd hv'.1 hv'.2
      symB symC nonnegC capB capC
  have Dnonneg : 0 ≤ 1+b*c := by
    have hp := Int.mul_nonneg hb hc
    omega
  have h := literal_int_complement_unweighted_bound
    (xs.filter (fun a => !U a)) (xs.filter U) B C (compressionBool xs B C U)
    (1+b*c) binB binC decomp diag Dnonneg support
  simpa only [filtered_length] using h

theorem clean_selector_size (us ts : List V) (nd : (us ++ ts).Nodup) :
    size (us ++ ts) (cleanSelector us) = (us.length : Int) := by
  have h := selected_sum_partition us ts (fun _ => 1) nd
  simpa [size, isum_one] using h

theorem complement_selector_size (us ts : List V) (nd : (us ++ ts).Nodup) :
    size (us ++ ts) (fun u => !cleanSelector us u) = (ts.length : Int) := by
  have hdis := (List.nodup_append.mp nd).2.2
  have hU : isum us (mask (fun u => !cleanSelector us u)) = 0 := by
    apply isum_eq_zero
    intro u hu
    simp [mask, cleanSelector, hu]
  have hT : isum ts (mask (fun u => !cleanSelector us u)) = (ts.length : Int) := by
    calc
      _ = isum ts (fun _ => 1) := by
        apply isum_congr
        intro u hu
        have hnot : u ∉ us := by
          intro hus
          exact hdis u hus u hu rfl
        simp [mask, cleanSelector, hnot]
      _ = _ := isum_one ts
  unfold size
  rw [isum_append, hU, hT, Int.zero_add]

/-- Literal clean/dirty block version; no rank, span, cardinality, or
    compressed-column bound is an input. -/
theorem partition_first_rank_bound
    (us ts : List V) (B C : V → V → Int) (b c : Int)
    (nd : (us ++ ts).Nodup) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (capB : ∀ u ∈ us, deg us B u ≤ b)
    (capC : ∀ u ∈ us, deg us C u ≤ c) :
    (us.length : Int) ≤ ((ts.length : Int)+1)*(1+b*c) := by
  have cleanU : CleanOn (us ++ ts) B C (cleanSelector us) := by
    intro u _ hu
    have hus : u ∈ us := by simpa [cleanSelector] using hu
    exact clean u hus
  have capBU : ∀ u ∈ us ++ ts, cleanSelector us u = true →
      innerDegree (us ++ ts) B (cleanSelector us) u ≤ b := by
    intro u _ hu
    have hus : u ∈ us := by simpa [cleanSelector] using hu
    rw [innerDegree_partition us ts B u nd]
    exact capB u hus
  have capCU : ∀ u ∈ us ++ ts, cleanSelector us u = true →
      innerDegree (us ++ ts) C (cleanSelector us) u ≤ c := by
    intro u _ hu
    have hus : u ∈ us := by simpa [cleanSelector] using hu
    rw [innerDegree_partition us ts C u nd]
    exact capC u hus
  have h := clean_first_rank_bound (us ++ ts) B C (cleanSelector us) b c
    nd hb hc symB symC binB binC cleanU capBU capCU
  simpa only [clean_selector_size us ts nd, complement_selector_size us ts nd] using h

theorem first_rank_scalar (m t e p : Int) (he : 1 ≤ e) (hp : 1 ≤ p)
    (ht : t ≤ 2*e) (first : m ≤ (t+1)*(1+p)) : m ≤ 6*e*p := by
  have hp0 : 0 ≤ 1+p := by omega
  have ht1 : t+1 ≤ 3*e := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right ht1 hp0
  have h2 := Int.mul_le_mul_of_nonneg_left (show 1+p ≤ 2*p by omega)
    (show 0 ≤ 3*e by omega)
  grind

/-- The first error-sensitive rank estimate with dirty endpoint counting
    also derived from literal error entries. -/
theorem partition_first_error_bound
    (us ts : List V) (B C : V → V → Int) (b c : Int)
    (nd : (us ++ ts).Nodup) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (capB : ∀ u ∈ us, deg us B u ≤ b)
    (capC : ∀ u ∈ us, deg us C u ≤ c)
    (dirty : ∀ u ∈ ts, ∃ v ∈ us ++ ts,
      err (us ++ ts) B C u v ≠ 0 ∨ err (us ++ ts) B C v u ≠ 0)
    (he : 1 ≤ hammingError (us ++ ts) B C) (hp : 1 ≤ b*c) :
    (us.length : Int) ≤ 6*hammingError (us ++ ts) B C*(b*c) := by
  exact first_rank_scalar (us.length : Int) (ts.length : Int)
    (hammingError (us ++ ts) B C) (b*c) he hp
    (dirty_vertex_bound us ts B C dirty)
    (partition_first_rank_bound us ts B C b c nd hb hc symB symC binB binC clean capB capC)

end CliqueFirstRank128

#print axioms CliqueFirstRank128.clean_first_rank_bound
#print axioms CliqueFirstRank128.partition_first_rank_bound
#print axioms CliqueFirstRank128.partition_first_error_bound
/- END CliqueFirstRank128.lean -/

/- BEGIN CliqueFinal128.lean; SHA256 620e5abe881f2442f1752ecf7302a27ba6f639d2290f334ac57768c80920ca90 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueFinal128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueHighCounts128
variable {V : Type} [DecidableEq V]

theorem size_nonneg (xs : List V) (S : V → Bool) : 0 ≤ size xs S :=
  isum_nonneg xs _ (fun u _ => mask_nonneg S u)

theorem hamming_nonneg (xs : List V) (B C : V → V → Int) : 0 ≤ hammingError xs B C :=
  isum_nonneg xs _ (fun a _ => isum_nonneg xs _ (fun b _ => errorIndicator_nonneg xs B C a b))

theorem error_hamming_positive (xs : List V) (B C : V → V → Int) (a b : V)
    (ha : a ∈ xs) (hb : b ∈ xs) (he : err xs B C a b ≠ 0) :
    1 ≤ hammingError xs B C := by
  have hr := term_le_isum xs (errorIndicator xs B C a) b hb
    (fun v _ => errorIndicator_nonneg xs B C a v)
  have ht := term_le_isum xs (fun u => isum xs (errorIndicator xs B C u)) a ha
    (fun u _ => isum_nonneg xs _ (fun v _ => errorIndicator_nonneg xs B C u v))
  have hi : errorIndicator xs B C a b = 1 := by simp [errorIndicator, he]
  rw [hi] at hr
  exact Int.le_trans hr ht

theorem clean_positive_data (xs : List V) (B C : V → V → Int) (v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : CleanAt xs B C v) :
    1 ≤ hammingError xs B C ∧ 1 ≤ deg xs B v ∧ 1 ≤ deg xs C v := by
  obtain ⟨a, ha, b, hb, hw⟩ := reverse_error_witness xs B C v nd hv hn symB symC
    diagB diagC clean.1 clean.2
  have he : err xs B C a b ≠ 0 := by intro hz; simp [hz] at hw
  have hBv : B v b = 1 := by
    rcases hB v b with hz | ho
    · simp [hz] at hw
    · exact ho
  have hCv : C v a = 1 := by
    rcases hC v a with hz | ho
    · simp [hz] at hw
    · exact ho
  have hr := term_le_isum xs (B v) b hb (fun u _ => boolean_nonneg B hB v u)
  have hs := term_le_isum xs (C v) a ha (fun u _ => boolean_nonneg C hC v u)
  rw [hBv] at hr
  rw [hCv] at hs
  exact ⟨error_hamming_positive xs B C a b ha hb he, hr, hs⟩

theorem hamming_transpose (xs : List V) (B C : V → V → Int)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a) :
    hammingError xs C B = hammingError xs B C := by
  have he : hammingError xs C B = dsum xs (fun a b => errorIndicator xs B C b a) := by
    apply isum_congr
    intro a _
    apply isum_congr
    intro b _
    simp only [errorIndicator, err_transpose xs B C a b symB symC]
  rw [he, dsum_transpose]
  rfl

theorem size_complement (xs : List V) (H : V → Bool) :
    size xs H + size xs (fun a => !H a) = (xs.length : Int) := by
  unfold size
  rw [← isum_add]
  calc
    _ = isum xs (fun _ => 1) := isum_congr xs _ _ (fun a _ => mask_complement H a)
    _ = _ := isum_one xs

theorem size_union_le (xs : List V) (H K : V → Bool) :
    size xs (fun a => H a || K a) ≤ size xs H + size xs K := by
  unfold size
  rw [← isum_add]
  apply isum_mono
  intro a _
  cases hH : H a <;> cases hK : K a <;> simp [mask, hH, hK]

theorem size_clean_partition (us ts : List V) (nd : (us ++ ts).Nodup) :
    size (us ++ ts) (cleanSelector us) = (us.length : Int) := by
  have h := selected_sum_partition us ts (fun _ => 1) nd
  simpa only [size, Int.mul_one, isum_one] using h

theorem clean_partition_predicate (us ts : List V) (B C : V → V → Int)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u) :
    CleanOn (us ++ ts) B C (cleanSelector us) := by
  intro u _ hU
  have hu : u ∈ us := by simpa [cleanSelector] using hU
  exact clean u hu

theorem clean_degrees_at_reference (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (clean : CleanOn xs B C U) :
    (∀ u ∈ xs, U u = true → deg xs B u = deg xs B v) ∧
    (∀ u ∈ xs, U u = true → deg xs C u = deg xs C v) := by
  constructor
  · intro u hu hU
    exact clean_B_degrees_equal xs B C u v nd hu hv symB symC (clean u hu hU).1 (clean v hv hUv).1
  · intro u hu hU
    have cu : ∀ a ∈ xs, prod xs C B u a = target u a := by
      intro a ha
      rw [transpose_prod xs C B u a symC symB, (clean u hu hU).2 a ha, target_sym]
    have cv : ∀ a ∈ xs, prod xs C B v a = target v a := by
      intro a ha
      rw [transpose_prod xs C B v a symC symB, (clean v hv hUv).2 a ha, target_sym]
    exact clean_B_degrees_equal xs C B u v nd hu hv symC symB cu cv

end CliqueFinal128
/- END CliqueFinal128.lean -/

/- BEGIN CliqueHighCores128.lean; SHA256 ca8c448de517c8c26be4f9725823bd7cb1ef96f0b5d13e22998800640538ffd5 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 8000000

namespace CliqueHighCores128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueHighCounts128

variable {V : Type} [DecidableEq V]

def highSet (xs : List V) (B : V → V → Int) (v a : V) : Bool :=
  decide (deg xs B v < deg xs B a)

def highUnion (xs : List V) (B C : V → V → Int) (v a : V) : Bool :=
  highSet xs B v a || highSet xs C v a

theorem selected_size_nonneg (xs : List V) (H : V → Bool) : 0 ≤ size xs H :=
  isum_nonneg xs _ (fun a _ => mask_nonneg H a)

theorem selected_union_size_le (xs : List V) (H K : V → Bool) :
    size xs (fun a => H a || K a) ≤ size xs H + size xs K := by
  unfold size
  rw [← isum_add]
  apply isum_mono
  intro a _
  cases hH : H a <;> cases hK : K a <;> simp [mask, hH, hK]

theorem high_false_degree (xs : List V) (B : V → V → Int) (v a : V)
    (hh : highSet xs B v a = false) : deg xs B a ≤ deg xs B v := by
  have hn : ¬ deg xs B v < deg xs B a := by simpa [highSet] using hh
  omega

theorem high_complement_degree_caps (xs : List V) (B C : V → V → Int) (v a : V)
    (hw : (!highUnion xs B C v a) = true) :
    deg xs B a ≤ deg xs B v ∧ deg xs C a ≤ deg xs C v := by
  have hh : highSet xs B v a = false ∧ highSet xs C v a = false := by
    cases hb : highSet xs B v a <;> cases hc : highSet xs C v a <;>
      simp [highUnion, hb, hc] at hw ⊢
  exact ⟨high_false_degree xs B v a hh.1, high_false_degree xs C v a hh.2⟩

private theorem hamming_transpose_local (xs : List V) (B C : V → V → Int)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    hammingError xs C B = hammingError xs B C := by
  have hpoint : ∀ a b, errorIndicator xs C B a b = errorIndicator xs B C b a := by
    intro a b
    simp only [errorIndicator, err_transpose xs B C a b symB symC]
  have he : hammingError xs C B = dsum xs (fun a b => errorIndicator xs B C b a) := by
    apply isum_congr
    intro a _
    apply isum_congr
    intro b _
    exact hpoint a b
  rw [he, dsum_transpose]
  rfl

private theorem clean_transpose_local (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    CleanOn xs C B U := by
  intro u hu hU
  have hc := clean u hu hU
  constructor
  · intro j hj
    rw [transpose_prod xs C B u j symC symB, hc.2 j hj, target_sym j u]
  · intro j hj
    rw [transpose_prod xs C B j u symC symB, hc.1 j hj, target_sym u j]

/-- High B vertices are charged against the C-induced degree of any selected
clean witness w, while their threshold uses the reference clean vertex v. -/
theorem selected_high_B_charge (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v w : V) (nd : xs.Nodup)
    (hv : v ∈ xs) (hw : w ∈ xs) (hUv : U v = true) (hUw : U w = true)
    (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    size xs (highSet xs B v) * innerDegree xs C U w ≤ hammingError xs B C := by
  have heq := clean_B_degrees_equal xs B C w v nd hw hv symB symC
    (clean w hw hUw).1 (clean v hv hUv).1
  have h := high_B_core_support_charge xs B C U w nd hw hUw clean symB symC hB hC
  rw [heq] at h
  exact h

theorem selected_high_C_charge (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    size xs (highSet xs C v) * innerDegree xs B U v ≤ hammingError xs B C := by
  have ht := clean_transpose_local xs B C U clean symB symC
  have h := high_B_core_support_charge xs C B U v nd hv hUv ht symC symB hC hB
  rw [hamming_transpose_local xs B C symB symC] at h
  exact h

theorem clean_high_union_false (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v u : V) (nd : xs.Nodup) (hv : v ∈ xs) (hu : u ∈ xs)
    (hUv : U v = true) (hUu : U u = true) (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    highUnion xs B C v u = false := by
  have hb := clean_B_degrees_equal xs B C u v nd hu hv symB symC
    (clean u hu hUu).1 (clean v hv hUv).1
  have ht := clean_transpose_local xs B C U clean symB symC
  have hc := clean_B_degrees_equal xs C B u v nd hu hv symC symB
    (ht u hu hUu).1 (ht v hv hUv).1
  simp [highUnion, highSet, hb, hc]

theorem cut_sum_identity (xs : List V) (B : V → V → Int) (U H : V → Bool) :
    cut xs B U H = isum xs (fun u => mask U u * innerDegree xs B H u) := by
  unfold cut dsum innerDegree
  apply isum_congr
  intro u _
  rw [← isum_mul_left]
  apply isum_congr
  intro a _
  grind

theorem selected_cut_nonneg (xs : List V) (B : V → V → Int) (U H : V → Bool)
    (nonnegB : ∀ i j, 0 ≤ B i j) : 0 ≤ cut xs B U H := by
  rw [cut_sum_identity]
  apply isum_nonneg
  intro u _
  exact Int.mul_nonneg (mask_nonneg U u) (innerDegree_nonneg xs B H u nonnegB)

theorem selected_cut_clean_upper (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) :
    cut xs B U H ≤ deg xs B v * size xs U := by
  rw [cut_sum_identity]
  unfold size
  rw [← isum_mul_left]
  apply isum_mono
  intro u hu
  cases hU : U u with
  | false => simp [mask, hU]
  | true =>
    have heq := clean_B_degrees_equal xs B C u v nd hu hv symB symC
      (clean u hu hU).1 (clean v hv hUv).1
    have h := innerDegree_le_degree xs B H u nonnegB
    rw [heq] at h
    simpa [mask, hU] using h

theorem selected_high_C_size_le_error (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hb : 1 ≤ innerDegree xs B U v) :
    size xs (highSet xs C v) ≤ hammingError xs B C := by
  have hcap := selected_high_C_charge xs B C U v nd hv hUv clean symB symC hB hC
  have hsize := selected_size_nonneg xs (highSet xs C v)
  have hscale := Int.mul_le_mul_of_nonneg_left hb hsize
  grind

/-- Literal union-to-one-sided incidence loss with actual high sets and
the literal ordered Hamming error; neither a core-size oracle nor a loss
oracle is present in the theorem statement. -/
theorem selected_high_core_loss (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true)
    (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hb : 1 ≤ innerDegree xs B U v) :
    cut xs B U (highUnion xs B C v) - cut xs B U (highSet xs B v) ≤
      deg xs B v * hammingError xs B C := by
  have hn := boolean_nonneg B hB
  have hr : 0 ≤ deg xs B v := isum_nonneg xs _ (fun u _ => hn v u)
  have hsize := selected_high_C_size_le_error xs B C U v nd hv hUv clean symB symC hB hC hb
  exact core_incidence_error_budget xs B U (highSet xs B v) (highSet xs C v)
    (deg xs B v) (hammingError xs B C) hr symB hn
    (fun a _ ha => high_false_degree xs B v a ha) hsize

theorem high_core_scalar_caps (e b c hB hC h : Int)
    (hb : 1 ≤ b) (hbc : b ≤ c) (hp : b*c ≤ e)
    (hB0 : 0 ≤ hB) (_hC0 : 0 ≤ hC)
    (hunion : h ≤ hB+hC) (hBcap : hB*c ≤ e) (hCcap : hC*b ≤ e) :
    b*(h+1) ≤ 3*e ∧ c*(1+2*hB) ≤ 3*e := by
  have hb0 : 0 ≤ b := by omega
  have hc : 1 ≤ c := by omega
  have hc0 : 0 ≤ c := by omega
  have hbe := Int.mul_le_mul_of_nonneg_left hc hb0
  have hce := Int.mul_le_mul_of_nonneg_right hb hc0
  have hh := Int.mul_le_mul_of_nonneg_left hunion hb0
  have hBswap := Int.mul_le_mul_of_nonneg_right hbc hB0
  constructor <;> grind

/-- Both exact count caps needed by the cubic scalar closure, derived from
actual high-degree sets and the actual induced-degree witnesses. -/
theorem selected_high_core_caps (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v w : V) (nd : xs.Nodup)
    (hv : v ∈ xs) (hw : w ∈ xs) (hUv : U v = true) (hUw : U w = true)
    (clean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hb : 1 ≤ innerDegree xs B U v)
    (hbc : innerDegree xs B U v ≤ innerDegree xs C U w)
    (hp : innerDegree xs B U v * innerDegree xs C U w ≤ hammingError xs B C) :
    innerDegree xs B U v * (size xs (highUnion xs B C v)+1) ≤ 3*hammingError xs B C ∧
    innerDegree xs C U w * (1+2*size xs (highSet xs B v)) ≤ 3*hammingError xs B C := by
  have hBcap := selected_high_B_charge xs B C U v w nd hv hw hUv hUw clean symB symC hB hC
  have hCcap := selected_high_C_charge xs B C U v nd hv hUv clean symB symC hB hC
  exact high_core_scalar_caps (hammingError xs B C) (innerDegree xs B U v)
    (innerDegree xs C U w) (size xs (highSet xs B v)) (size xs (highSet xs C v))
    (size xs (highUnion xs B C v)) hb hbc hp
    (selected_size_nonneg xs _) (selected_size_nonneg xs _)
    (selected_union_size_le xs _ _) hBcap hCcap

theorem clean_selector_size (us ts : List V) (nd : (us++ts).Nodup) :
    size (us++ts) (cleanSelector us) = (us.length : Int) := by
  have h := selected_sum_partition us ts (fun _ => (1:Int)) nd
  simpa [size, isum_one] using h


private theorem partition_clean_selected (us ts : List V) (B C : V → V → Int)
    (clean : ∀ u ∈ us, CleanAt (us++ts) B C u) :
    CleanOn (us++ts) B C (cleanSelector us) := by
  intro u _ hU
  exact clean u (by simpa [cleanSelector] using hU)

/-- Actual high-set support charges for the literal clean/core partition. -/
theorem partition_high_support_charges (us ts : List V) (B C : V → V → Int)
    (v w : V) (nd : (us++ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (clean : ∀ u ∈ us, CleanAt (us++ts) B C u)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    size (us++ts) (highSet (us++ts) B v) * deg us C w ≤ hammingError (us++ts) B C ∧
    size (us++ts) (highSet (us++ts) C v) * deg us B v ≤ hammingError (us++ts) B C := by
  have hclean := partition_clean_selected us ts B C clean
  have hUv : cleanSelector us v = true := by simp [cleanSelector, hv]
  have hUw : cleanSelector us w = true := by simp [cleanSelector, hw]
  have h1 := selected_high_B_charge (us++ts) B C (cleanSelector us) v w nd
    (List.mem_append_left ts hv) (List.mem_append_left ts hw) hUv hUw hclean symB symC hB hC
  have h2 := selected_high_C_charge (us++ts) B C (cleanSelector us) v nd
    (List.mem_append_left ts hv) hUv hclean symB symC hB hC
  rw [innerDegree_partition us ts C w nd] at h1
  rw [innerDegree_partition us ts B v nd] at h2
  exact ⟨h1,h2⟩

/-- Both mass bounds and the exact one-sided incidence loss, with clean
cardinality expressed by `us.length`. -/
theorem partition_high_incidence_bounds (us ts : List V) (B C : V → V → Int)
    (v : V) (nd : (us++ts).Nodup) (hv : v ∈ us)
    (clean : ∀ u ∈ us, CleanAt (us++ts) B C u)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) (hb : 1 ≤ deg us B v) :
    0 ≤ cut (us++ts) B (cleanSelector us) (highSet (us++ts) B v) ∧
    cut (us++ts) B (cleanSelector us) (highSet (us++ts) B v) ≤
      deg (us++ts) B v * (us.length : Int) ∧
    cut (us++ts) B (cleanSelector us) (highUnion (us++ts) B C v) -
      cut (us++ts) B (cleanSelector us) (highSet (us++ts) B v) ≤
      deg (us++ts) B v * hammingError (us++ts) B C := by
  have hclean := partition_clean_selected us ts B C clean
  have hUv : cleanSelector us v = true := by simp [cleanSelector, hv]
  have hb' : 1 ≤ innerDegree (us++ts) B (cleanSelector us) v := by
    rw [innerDegree_partition us ts B v nd]
    exact hb
  have hup := selected_cut_clean_upper (us++ts) B C (cleanSelector us)
    (highSet (us++ts) B v) v nd (List.mem_append_left ts hv) hUv hclean symB symC
    (boolean_nonneg B hB)
  rw [clean_selector_size us ts nd] at hup
  exact ⟨selected_cut_nonneg (us++ts) B _ _ (boolean_nonneg B hB), hup,
    selected_high_core_loss (us++ts) B C (cleanSelector us) v nd
      (List.mem_append_left ts hv) hUv hclean symB symC hB hC hb'⟩

/-- Actual high-core count caps, with the induced product bound derived
from the matrix hypotheses and residue obstruction inside the theorem. -/
theorem partition_high_core_caps (us ts : List V) (B C : V → V → Int)
    (v w : V) (nd : (us++ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (hn : (us++ts).length % 4 ≠ 1)
    (clean : ∀ u ∈ us, CleanAt (us++ts) B C u)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hb : 1 ≤ deg us B v) (hbc : deg us B v ≤ deg us C w) :
    deg us B v * (size (us++ts) (highUnion (us++ts) B C v)+1) ≤
      3*hammingError (us++ts) B C ∧
    deg us C w * (1+2*size (us++ts) (highSet (us++ts) B v)) ≤
      3*hammingError (us++ts) B C := by
  have hcap := partition_high_support_charges us ts B C v w nd hv hw clean symB symC hB hC
  have hp := partition_internal_product_bound us ts B C v w nd hv hw hn
    symB symC diagB diagC hB hC clean
  exact high_core_scalar_caps (hammingError (us++ts) B C) (deg us B v)
    (deg us C w) (size (us++ts) (highSet (us++ts) B v))
    (size (us++ts) (highSet (us++ts) C v))
    (size (us++ts) (highUnion (us++ts) B C v)) hb hbc hp
    (selected_size_nonneg _ _) (selected_size_nonneg _ _)
    (selected_union_size_le _ _ _) hcap.1 hcap.2

end CliqueHighCores128

#print axioms CliqueHighCores128.selected_high_B_charge
#print axioms CliqueHighCores128.selected_high_C_charge
#print axioms CliqueHighCores128.clean_high_union_false
#print axioms CliqueHighCores128.selected_cut_clean_upper
#print axioms CliqueHighCores128.selected_high_core_loss
#print axioms CliqueHighCores128.selected_high_core_caps
#print axioms CliqueHighCores128.clean_selector_size

#print axioms CliqueHighCores128.partition_high_support_charges
#print axioms CliqueHighCores128.partition_high_incidence_bounds
#print axioms CliqueHighCores128.partition_high_core_caps
/- END CliqueHighCores128.lean -/

/- BEGIN CliqueLargeClosure128.lean; SHA256 6e766734bfc54fa2ca692e7417e89d982f362631f44d887a8bdf0a32403e0089 -/

set_option warningAsError true
set_option maxHeartbeats 6000000

namespace CliqueLargeClosure128

/-- Clear the positive clean-degree denominator in the actual one-sided
weighted inequality. No expanded trace bound is assumed. -/
theorem weighted_mass_to_compressed_bound
    (e m r s k h Y w : Int)
    (hm0 : 0 ≤ m) (hr : 1 ≤ r) (hk0 : 0 ≤ k) (hh0 : 0 ≤ h)
    (hmass : r*m ≤ 12*Y) (hY : Y ≤ r*m) (hw : w ≤ 2*m)
    (hweighted : Y*Y ≤ r*k*(Y+r*(h*w+e*s))) :
    m*m ≤ 144*k*((1+2*h)*m+e*s) := by
  have hr0 : 0 ≤ r := by omega
  have hrm0 := Int.mul_nonneg hr0 hm0
  have hsquare := Int.mul_self_le_mul_self hrm0 hmass
  have hweightedScale := Int.mul_le_mul_of_nonneg_left hweighted (show (0:Int) ≤ 144 by decide)
  have hhw := Int.mul_le_mul_of_nonneg_left hw hh0
  have hrhw := Int.mul_le_mul_of_nonneg_left hhw hr0
  have hinside : Y+r*(h*w+e*s) ≤ r*((1+2*h)*m+e*s) := by
    grind
  have hcoeff : 0 ≤ 144*r*k :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) hr0) hk0
  have hupper := Int.mul_le_mul_of_nonneg_left hinside hcoeff
  have hcombined : (m*m)*(r*r) ≤
      (144*k*((1+2*h)*m+e*s))*(r*r) := by
    grind
  exact Int.le_of_mul_le_mul_right hcombined (Int.mul_pos (by omega) (by omega))

/-- Substitute the exact high-core and clean-degree caps into the compressed
weighted bound and the independent clean-block rank estimate. -/
theorem compressed_bound_to_cubic
    (e m b c s k h : Int)
    (he : 1 ≤ e) (hm0 : 0 ≤ m) (hb : 1 ≤ b) (hc : 1 ≤ c)
    (hs0 : 0 ≤ s) (hh0 : 0 ≤ h)
    (hcompressed : m*m ≤ 144*k*((1+2*h)*m+e*s))
    (hk : b*k ≤ 3*e) (hh : c*(1+2*h) ≤ 3*e)
    (hs : b*s ≤ 4*e) (hrank : m ≤ 6*e*b*c) :
    m*m ≤ 9504*e*e*e := by
  have he0 : 0 ≤ e := by omega
  have hb0 : 0 ≤ b := by omega
  have hc0 : 0 ≤ c := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hb2 := Int.mul_nonneg hb0 hb0
  have hb2c := Int.mul_nonneg hb2 hc0
  have h3e0 : 0 ≤ 3*e := Int.mul_nonneg (by decide) he0
  have hch0 : 0 ≤ c*(1+2*h) := Int.mul_nonneg hc0 (by omega)
  have hbs0 : 0 ≤ b*s := Int.mul_nonneg hb0 hs0
  have hfirstProduct := Int.mul_le_mul hk hh hch0 h3e0
  have hsecondProduct := Int.mul_le_mul hk hs hbs0 h3e0
  have hfirstScale := Int.mul_le_mul_of_nonneg_right hfirstProduct
    (show 0 ≤ 144*b*m from Int.mul_nonneg (Int.mul_nonneg (by decide) hb0) hm0)
  have hsecondScale := Int.mul_le_mul_of_nonneg_right hsecondProduct
    (show 0 ≤ 144*e*c from Int.mul_nonneg (Int.mul_nonneg (by decide) he0) hc0)
  have hcompressedScale := Int.mul_le_mul_of_nonneg_right hcompressed hb2c
  have htrace : m*m*(b*b*c) ≤ 1296*e*e*b*m+1728*e*e*e*c := by
    grind
  have hrankScale := Int.mul_le_mul_of_nonneg_left hrank
    (show 0 ≤ 1296*e*e*b from
      Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) he0) he0) hb0)
  have hbSquare : 1 ≤ b*b := by
    have h := Int.mul_self_le_mul_self (show (0:Int) ≤ 1 by decide) hb
    simpa using h
  have hpad := Int.mul_le_mul_of_nonneg_left hbSquare
    (show 0 ≤ 1728*e*e*e*c from
      by simpa only [Int.mul_assoc] using
        Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 1728 by decide) he3) hc0)
  have hcombined : (m*m)*(b*b*c) ≤ (9504*e*e*e)*(b*b*c) := by
    grind
  exact Int.le_of_mul_le_mul_right hcombined
    (Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega))

/-- The large branch now closes directly from the actual quadratic incidence
bound, not from an unproved polynomial trace inequality. -/
theorem large_branch_from_weighted_bound
    (e m r s b c k h Y w : Int)
    (he : 1 ≤ e) (hm0 : 0 ≤ m) (hr : 1 ≤ r)
    (hb : 1 ≤ b) (hc : 1 ≤ c)
    (hs0 : 0 ≤ s) (hk0 : 0 ≤ k) (hh0 : 0 ≤ h)
    (hmass : r*m ≤ 12*Y) (hY : Y ≤ r*m) (hw : w ≤ 2*m)
    (hweighted : Y*Y ≤ r*k*(Y+r*(h*w+e*s)))
    (hk : b*k ≤ 3*e) (hh : c*(1+2*h) ≤ 3*e)
    (hs : b*s ≤ 4*e) (hrank : m ≤ 6*e*b*c) :
    m*m ≤ 9504*e*e*e := by
  have hcompressed := weighted_mass_to_compressed_bound e m r s k h Y w
    hm0 hr hk0 hh0 hmass hY hw hweighted
  exact compressed_bound_to_cubic e m b c s k h
    he hm0 hb hc hs0 hh0 hcompressed hk hh hs hrank

/-- Derive the union-core mass from its literal cover inequality in the
large structural branch. The apparent division by m is canceled positively. -/
theorem cover_mass_sixth (e m r s X w : Int)
    (hr : 1 ≤ r) (hm : 1 ≤ m) (hX0 : 0 ≤ X) (hw : w ≤ 2*m)
    (hlarge : 2*(e+1+r*s) < m)
    (hcover : r*m*m ≤ (m+w)*X+r*m*(e+1+r*s)) :
    r*m ≤ 6*X := by
  have hr0 : 0 ≤ r := by omega
  have hm0 : 0 ≤ m := by omega
  have hrm0 := Int.mul_nonneg hr0 hm0
  have hmargin := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hlarge) hrm0
  have hcoverScale := Int.mul_le_mul_of_nonneg_left hcover (show (0:Int) ≤ 2 by decide)
  have hwScale := Int.mul_le_mul_of_nonneg_right hw hX0
  have hcombined : (r*m)*m ≤ (6*X)*m := by
    grind
  exact Int.le_of_mul_le_mul_right hcombined (by omega)

/-- Loss from the union core to H_B is proved in CliqueCore128. Here that
loss and the cover estimate supply the one-sided incidence lower bound. -/
theorem cover_to_one_sided_mass (e m r s X Y w : Int)
    (hr : 1 ≤ r) (hm : 1 ≤ m) (hX0 : 0 ≤ X) (hw : w ≤ 2*m)
    (hlarge : 2*(e+1+r*s) < m) (hshort : 12*e ≤ m)
    (hcover : r*m*m ≤ (m+w)*X+r*m*(e+1+r*s))
    (hloss : X-Y ≤ r*e) :
    r*m ≤ 12*Y := by
  have hmass := cover_mass_sixth e m r s X w hr hm hX0 hw hlarge hcover
  exact CliqueCore128.core_weight_transfer r m e X Y (by omega) hshort hmass hloss

/-- Complete scalar interface for the large graph branch: only the literal
cover, incidence loss, weighted quadratic estimate, and degree/count bounds
remain as inputs. No endpoint or expanded trace conclusion is a premise. -/
theorem large_case_cubic_from_cover
    (e m r s b c k h X Y w : Int)
    (he : 1 ≤ e) (hm : 1 ≤ m) (hr : 1 ≤ r)
    (hb : 1 ≤ b) (hc : 1 ≤ c)
    (hs0 : 0 ≤ s) (hk0 : 0 ≤ k) (hh0 : 0 ≤ h) (hX0 : 0 ≤ X)
    (hY : Y ≤ r*m) (hw : w ≤ 2*m)
    (hlarge : 2*(e+1+r*s) < m) (hshort : 12*e ≤ m)
    (hcover : r*m*m ≤ (m+w)*X+r*m*(e+1+r*s))
    (hloss : X-Y ≤ r*e)
    (hweighted : Y*Y ≤ r*k*(Y+r*(h*w+e*s)))
    (hk : b*k ≤ 3*e) (hh : c*(1+2*h) ≤ 3*e)
    (hs : b*s ≤ 4*e) (hrank : m ≤ 6*e*b*c) :
    m*m ≤ 9504*e*e*e := by
  have hmass := cover_to_one_sided_mass e m r s X Y w
    hr hm hX0 hw hlarge hshort hcover hloss
  exact large_branch_from_weighted_bound e m r s b c k h Y w
    he (by omega) hr hb hc hs0 hk0 hh0 hmass hY hw hweighted hk hh hs hrank

end CliqueLargeClosure128

#print axioms CliqueLargeClosure128.weighted_mass_to_compressed_bound
#print axioms CliqueLargeClosure128.compressed_bound_to_cubic
#print axioms CliqueLargeClosure128.large_branch_from_weighted_bound
#print axioms CliqueLargeClosure128.cover_mass_sixth
#print axioms CliqueLargeClosure128.cover_to_one_sided_mass
#print axioms CliqueLargeClosure128.large_case_cubic_from_cover
/- END CliqueLargeClosure128.lean -/

/- BEGIN CliqueCubic128.lean; SHA256 a30f38995e5c44cd44c1f21a50b40bc8dbbfbf15224b017a59546c260daec347 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueCubic128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueHighCounts128 CliqueCompression128 CliqueWeightedCompression128
open CliqueFirstRank128 CliqueFinal128 CliqueHighCores128 CliqueLargeClosure128
variable {V : Type} [DecidableEq V]

/-- Full literal-matrix large branch. Every scalar bound used in the closure
is derived from the graph, its actual ordered error set, and attained internal
degree maxima. No rank, support-charge, cover, weighted, or cubic premise is
assumed. The two final inequalities only select the large numerical branch. -/
theorem partition_large_cubic_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (binB : ∀ a d, B a d = 0 ∨ B a d = 1)
    (binC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c)
    (hb : 1 ≤ b) (hbc : b ≤ c)
    (hlarge : 2*(hammingError (us ++ ts) B C+1+
      deg (us ++ ts) B v*deg (us ++ ts) C v) < (us.length : Int))
    (hshort : 12*hammingError (us ++ ts) B C < (us.length : Int)) :
    (us.length : Int)*(us.length : Int) ≤
      9504*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C*
        hammingError (us ++ ts) B C := by
  let xs := us ++ ts
  let U := cleanSelector us
  let r := deg xs B v
  let s := deg xs C v
  let e := hammingError xs B C
  let m := (us.length : Int)
  let H := highUnion xs B C v
  let HB := highSet xs B v
  let W := fun a => !H a
  let k := size xs H+1
  let h := size xs HB
  let wd := size xs W
  let X := cut xs B U H
  let Y := cut xs B U HB
  let Z := isum xs (fun a => mask U a*innerDegree xs B HB a*innerDegree xs C W a)
  have hvx : v ∈ xs := List.mem_append_left ts hv
  have hwx : w ∈ xs := List.mem_append_left ts hw
  have hUv : U v = true := by simp [U,cleanSelector,hv]
  have hUw : U w = true := by simp [U,cleanSelector,hw]
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have positive := clean_positive_data xs B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1 ≤ e := positive.1
  have hr : 1 ≤ r := positive.2.1
  have hs : 1 ≤ s := positive.2.2
  have hr0 : 0 ≤ r := by omega
  have hs0 : 0 ≤ s := by omega
  have hm : 1 ≤ m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hc : 1 ≤ c := by omega
  have hp1 : 1 ≤ b*c := by
    have hp := Int.mul_pos (show 0 < b by omega) (show 0 < c by omega)
    omega
  have sizeU : size xs U = m := CliqueFinal128.size_clean_partition us ts nd
  have innerB : innerDegree xs B U v = b := by
    change innerDegree (us ++ ts) B (cleanSelector us) v=b
    rw [innerDegree_partition us ts B v nd,maximumB]
  have innerC : innerDegree xs C U w = c := by
    change innerDegree (us ++ ts) C (cleanSelector us) w=c
    rw [innerDegree_partition us ts C w nd,maximumC]
  have degreeBounds := full_degree_error_bounds us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC maximumB maximumC
  have hp : b*c ≤ e := degreeBounds.1
  have hbs : b*s ≤ 4*e := degreeBounds.2.1
  have first := partition_first_error_bound us ts B C b c nd (by omega) (by omega)
    symB symC binB binC clean capB capC dirty he hp1
  have rank : m ≤ 6*e*b*c := by
    change m ≤ 6*e*(b*c) at first
    grind
  have highCaps := selected_high_core_caps xs B C U v w nd hvx hwx hUv hUw
    cleanU symB symC binB binC
    (by rw [innerB]; exact hb)
    (by rw [innerB,innerC]; exact hbc)
    (by rw [innerB,innerC]; exact hp)
  have hk : b*k ≤ 3*e := by
    simpa only [innerB] using highCaps.1
  have hh : c*(1+2*h) ≤ 3*e := by
    simpa only [innerC] using highCaps.2
  have hH0 : 0 ≤ size xs H := selected_size_nonneg xs H
  have hk0 : 0 ≤ k := by dsimp [k]; omega
  have hh0 : 0 ≤ h := selected_size_nonneg xs HB
  have hX0 : 0 ≤ X := selected_cut_nonneg xs B U H nonnegB
  have hY : Y ≤ r*m := by
    have hy := selected_cut_clean_upper xs B C U HB v nd hvx hUv cleanU symB symC nonnegB
    simpa only [sizeU] using hy
  have loss : X-Y ≤ r*e := selected_high_core_loss xs B C U v nd hvx hUv
    cleanU symB symC binB binC (by rw [innerB]; exact hb)
  have td := dirty_vertex_bound us ts B C dirty
  have lengthEq : (xs.length : Int)=m+(ts.length : Int) := by
    simp only [xs,List.length_append,Int.natCast_add]
    rfl
  have complementEq : size xs H+wd=(xs.length : Int) := size_complement xs H
  have wdBound : wd ≤ 2*m := by
    change (ts.length : Int) ≤ 2*e at td
    change 12*e < m at hshort
    omega
  have capBW : ∀ a ∈ xs, W a=true → deg xs B a≤r := by
    intro a _ ha
    exact (high_complement_degree_caps xs B C v a ha).1
  have capCW : ∀ a ∈ xs, W a=true → deg xs C a≤s := by
    intro a _ ha
    exact (high_complement_degree_caps xs B C v a ha).2
  have cleanDegrees := clean_degrees_at_reference xs B C U v nd hvx hUv symB symC cleanU
  have cover : r*m*m ≤ (m+wd)*X+r*m*(e+1+r*s) := by
    have cover0 := clean_union_incidence_lower_full xs B C U H r s hr0 nd
      symB symC binB binC cleanU cleanDegrees.1 cleanDegrees.2 capBW
    simpa only [sizeU] using cover0
  have weighted0 := clean_core_incidence_weighted_quadratic xs B C U H HB W r nd
    symB symC binB binC (by intro a _; rfl) cleanU hr0 capBW cleanDegrees.1
  have sumY : isum xs (fun a => mask U a*innerDegree xs B HB a)=Y :=
    (cut_sum_identity xs B U HB).symm
  rw [sumY] at weighted0
  have weighted1 : Y*Y ≤ r*k*(Y+r*Z) := by
    simpa only [Int.pow_succ,Int.pow_zero,Int.mul_one,Int.one_mul] using weighted0
  have count : Z ≤ h*wd+s*e := high_core_weighted_count xs B C U HB W s hs0
    symB symC binB nonnegC capCW
  have weighted : Y*Y ≤ r*k*(Y+r*(h*wd+e*s)) := by
    have hscale := Int.mul_le_mul_of_nonneg_left count hr0
    have hinner := Int.add_le_add_left hscale Y
    have houter := Int.mul_le_mul_of_nonneg_left hinner (Int.mul_nonneg hr0 hk0)
    grind
  exact large_case_cubic_from_cover e m r s b c k h X Y wd
    he hm hr hb hc hs0 hk0 hh0 hX0 hY wdBound hlarge (Int.le_of_lt hshort)
    cover loss weighted hk hh hbs rank

/-- All numerical branches for positive oriented internal maxima. The
announced full-vertex cubic error bound follows from the literal graph and
clean/dirty partition, without any structural scalar inequality as input. -/
theorem partition_oriented_cubic_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (binB : ∀ a d, B a d = 0 ∨ B a d = 1)
    (binC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c)
    (hb : 1 ≤ b) (hbc : b ≤ c) :
    ((us ++ ts).length : Int)*((us ++ ts).length : Int) ≤
      10000*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C*
        hammingError (us ++ ts) B C := by
  let e := hammingError (us ++ ts) B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let n := ((us ++ ts).length : Int)
  let r := deg (us ++ ts) B v
  let s := deg (us ++ ts) C v
  let p := b*c
  have hvx : v ∈ us ++ ts := List.mem_append_left ts hv
  have positive := clean_positive_data (us ++ ts) B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1 ≤ e := positive.1
  have he0 : 0 ≤ e := by omega
  have hm0 : 0 ≤ m := Int.natCast_nonneg us.length
  have ht0 : 0 ≤ t := Int.natCast_nonneg ts.length
  have hc : 1 ≤ c := by omega
  have hp1 : 1 ≤ p := by
    have hp := Int.mul_pos (show 0 < b by omega) (show 0 < c by omega)
    dsimp [p]
    omega
  have hp0 : 0 ≤ p := by omega
  have degreeBounds := full_degree_error_bounds us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC maximumB maximumC
  have hp : p ≤ e := degreeBounds.1
  have hpq : p*(r*s) ≤ 16*e*e := full_total_degree_product_bound us ts B C v w b c
    nd hv hw hn symB symC diagB diagC binB binC clean dirty capB capC maximumB maximumC
  have first : m ≤ 6*e*p := partition_first_error_bound us ts B C b c nd
    (by omega) (by omega) symB symC binB binC clean capB capC dirty he hp1
  have ht : t ≤ 2*e := dirty_vertex_bound us ts B C dirty
  have hnlen : n=m+t := by simp only [n,m,t,List.length_append,Int.natCast_add]
  have cleanSquare : m*m ≤ 9504*e*e*e := by
    by_cases hshort : m ≤ 12*e
    · exact short_branch_square e m he hm0 hshort
    · by_cases hsmall : m ≤ 2*(e+1+r*s)
      · have multiplied := Int.mul_le_mul_of_nonneg_right hsmall hp0
        have hpe := Int.mul_le_mul_of_nonneg_right hp (show 0 ≤ e+1 by omega)
        have hplus := Int.mul_le_mul_of_nonneg_left (show e+1 ≤ 2*e by omega) he0
        have cleared : m*p ≤ 36*e*e := by grind
        have square := small_branch_square e m p he hm0 hp1 cleared first
        have he3 := Int.mul_nonneg (Int.mul_nonneg he0 he0) he0
        grind
      · have large : 2*(e+1+r*s)<m := by omega
        have short : 12*e<m := by omega
        exact partition_large_cubic_bound us ts B C v w b c nd hv hw hn symB symC
          diagB diagC binB binC clean dirty capB capC maximumB maximumC hb hbc large short
  exact total_square_bound e m t n he ht0 ht hnlen cleanSquare

end CliqueCubic128

#print axioms CliqueCubic128.partition_large_cubic_bound
#print axioms CliqueCubic128.partition_oriented_cubic_bound
/- END CliqueCubic128.lean -/

/- BEGIN CliquePartition128.lean; SHA256 083c4fff557b2d8df0eaac29c456ae0a2c8819c8d98b01ed79d506572e86947f -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliquePartition128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128 CliqueFirstRank128
variable {V : Type} [DecidableEq V]

theorem isum_perm {xs ys : List V} (hp : xs.Perm ys) (f : V → Int) :
    isum xs f = isum ys f := by
  induction hp with
  | nil => rfl
  | cons a _ ih => simp only [isum, ih]
  | swap a b xs => simp only [isum]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem prod_perm {xs ys : List V} (hp : xs.Perm ys) (B C : V → V → Int) (u v : V) :
    prod xs B C u v = prod ys B C u v :=
  isum_perm hp (fun w => B u w*C w v)

theorem deg_perm {xs ys : List V} (hp : xs.Perm ys) (B : V → V → Int) (u : V) :
    deg xs B u = deg ys B u := isum_perm hp (B u)

theorem err_perm {xs ys : List V} (hp : xs.Perm ys) (B C : V → V → Int) (u v : V) :
    err xs B C u v = err ys B C u v := by
  unfold err
  rw [prod_perm hp B C u v]

theorem dsum_perm {xs ys : List V} (hp : xs.Perm ys) (f : V → V → Int) :
    dsum xs f = dsum ys f := by
  unfold dsum
  rw [isum_perm hp]
  apply isum_congr
  intro u _
  exact isum_perm hp (f u)

theorem hammingError_perm {xs ys : List V} (hp : xs.Perm ys) (B C : V → V → Int) :
    hammingError xs B C = hammingError ys B C := by
  have he : errorIndicator xs B C = errorIndicator ys B C := by
    funext a b
    unfold errorIndicator
    rw [err_perm hp B C a b]
  unfold hammingError
  rw [he]
  exact dsum_perm hp _

theorem cleanAt_perm {xs ys : List V} (hp : xs.Perm ys) (B C : V → V → Int) (u : V)
    (hc : CleanAt xs B C u) : CleanAt ys B C u := by
  constructor
  · intro v hv
    rw [← prod_perm hp B C u v]
    exact hc.1 v (hp.mem_iff.mpr hv)
  · intro v hv
    rw [← prod_perm hp B C v u]
    exact hc.2 v (hp.mem_iff.mpr hv)

/-- A vertex is dirty exactly when some actual row or column entry is wrong. -/
def dirtySelector (xs : List V) (B C : V → V → Int) (u : V) : Bool :=
  xs.any (fun v => decide (err xs B C u v ≠ 0 ∨ err xs B C v u ≠ 0))

def cleanVertices (xs : List V) (B C : V → V → Int) : List V :=
  xs.filter (fun u => !dirtySelector xs B C u)

def dirtyVertices (xs : List V) (B C : V → V → Int) : List V :=
  xs.filter (dirtySelector xs B C)

def canonicalReorder (xs : List V) (B C : V → V → Int) : List V :=
  cleanVertices xs B C ++ dirtyVertices xs B C

theorem dirtySelector_true (xs : List V) (B C : V → V → Int) (u : V) :
    dirtySelector xs B C u = true ↔
      ∃ v ∈ xs, err xs B C u v ≠ 0 ∨ err xs B C v u ≠ 0 := by
  simp [dirtySelector]

theorem dirtySelector_false_clean (xs : List V) (B C : V → V → Int) (u : V)
    (hu : dirtySelector xs B C u = false) : CleanAt xs B C u := by
  have hall : ∀ v ∈ xs, err xs B C u v = 0 ∧ err xs B C v u = 0 := by
    simpa [dirtySelector] using hu
  constructor
  · intro v hv
    have h := (hall v hv).1
    unfold err at h
    omega
  · intro v hv
    have h := (hall v hv).2
    unfold err at h
    omega

theorem canonical_perm (xs : List V) (B C : V → V → Int) :
    (canonicalReorder xs B C).Perm xs := by
  simpa [canonicalReorder, cleanVertices, dirtyVertices] using
    List.filter_append_perm (fun u => !dirtySelector xs B C u) xs

theorem canonical_nodup (xs : List V) (B C : V → V → Int) (nd : xs.Nodup) :
    (canonicalReorder xs B C).Nodup :=
  (canonical_perm xs B C).symm.nodup nd

theorem canonical_length (xs : List V) (B C : V → V → Int) :
    (canonicalReorder xs B C).length = xs.length :=
  (canonical_perm xs B C).length_eq

theorem canonical_hammingError (xs : List V) (B C : V → V → Int) :
    hammingError (canonicalReorder xs B C) B C = hammingError xs B C :=
  hammingError_perm (canonical_perm xs B C) B C

theorem canonical_clean (xs : List V) (B C : V → V → Int) :
    ∀ u ∈ cleanVertices xs B C, CleanAt (canonicalReorder xs B C) B C u := by
  intro u hu
  have hfilter := List.mem_filter.mp hu
  have hd : dirtySelector xs B C u = false := by simpa using hfilter.2
  exact cleanAt_perm (canonical_perm xs B C).symm B C u
    (dirtySelector_false_clean xs B C u hd)

theorem canonical_dirty (xs : List V) (B C : V → V → Int) :
    ∀ u ∈ dirtyVertices xs B C, ∃ v ∈ canonicalReorder xs B C,
      err (canonicalReorder xs B C) B C u v ≠ 0 ∨
      err (canonicalReorder xs B C) B C v u ≠ 0 := by
  intro u hu
  have hfilter := List.mem_filter.mp hu
  obtain ⟨v, hv, he⟩ := (dirtySelector_true xs B C u).mp hfilter.2
  refine ⟨v, (canonical_perm xs B C).mem_iff.mpr hv, ?_⟩
  simpa only [err_perm (canonical_perm xs B C) B C] using he

theorem canonical_dirty_size (xs : List V) (B C : V → V → Int) :
    ((dirtyVertices xs B C).length : Int) ≤ 2*hammingError xs B C := by
  have h := dirty_vertex_bound (cleanVertices xs B C) (dirtyVertices xs B C) B C
    (canonical_dirty xs B C)
  change ((dirtyVertices xs B C).length : Int) ≤
    2*hammingError (canonicalReorder xs B C) B C at h
  rw [canonical_hammingError] at h
  exact h

/-- An actual member attains the maximum of any integer quantity on a
    nonempty finite list. -/
theorem exists_attained_maximum (xs : List V) (f : V → Int) (hne : xs ≠ []) :
    ∃ v ∈ xs, ∀ u ∈ xs, f u ≤ f v := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    by_cases hempty : xs = []
    · subst xs
      exact ⟨a, by simp, by simp⟩
    · obtain ⟨v, hv, hmax⟩ := ih hempty
      by_cases hav : f a ≤ f v
      · refine ⟨v, by simp [hv], ?_⟩
        intro u hu
        rcases List.mem_cons.mp hu with h | h
        · subst u; exact hav
        · exact hmax u h
      · refine ⟨a, by simp, ?_⟩
        intro u hu
        rcases List.mem_cons.mp hu with h | h
        · subst u; omega
        · have hm := hmax u h
          omega

theorem exists_internal_maxima (us : List V) (B C : V → V → Int) (hne : us ≠ []) :
    ∃ v ∈ us, ∃ w ∈ us,
      (∀ u ∈ us, deg us B u ≤ deg us B v) ∧
      (∀ u ∈ us, deg us C u ≤ deg us C w) := by
  obtain ⟨v, hv, hB⟩ := exists_attained_maximum us (deg us B) hne
  obtain ⟨w, hw, hC⟩ := exists_attained_maximum us (deg us C) hne
  exact ⟨v, hv, w, hw, hB, hC⟩

end CliquePartition128

#print axioms CliquePartition128.hammingError_perm
#print axioms CliquePartition128.canonical_clean
#print axioms CliquePartition128.canonical_dirty
#print axioms CliquePartition128.canonical_dirty_size
#print axioms CliquePartition128.exists_internal_maxima
/- END CliquePartition128.lean -/

/- BEGIN CliqueBoundary128.lean; SHA256 21f51fd1dfd6fd58b915356325edb10a90930b3f69c1ebf576bde875137345ef -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueBoundary128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFirstRank128 CliquePartition128
variable {V : Type} [DecidableEq V]

theorem linear_size_cubic (n e : Int) (hn : 0 ≤ n) (he : 1 ≤ e)
    (bound : n ≤ 5*e) : n*n ≤ 10000*e*e*e := by
  have hsq := Int.mul_nonneg (show 0 ≤ 5*e-n by omega) (show 0 ≤ 5*e+n by omega)
  have he2 := Int.mul_nonneg (show 0 ≤ e by omega) (show 0 ≤ e by omega)
  have hc := Int.mul_nonneg he2 (show 0 ≤ 10000*e-25 by omega)
  grind

theorem empty_clean_scalar (t e : Int) (ht : 0 ≤ t) (he : 0 ≤ e)
    (bound : t ≤ 2*e) : t*t ≤ 10000*e*e*e := by
  by_cases hzero : e = 0
  · subst e
    have htzero : t = 0 := by omega
    simp [htzero]
  · exact linear_size_cubic t e ht (by omega) (by omega)

theorem zero_internal_product_scalar (m t e : Int) (hm : 0 ≤ m) (ht : 0 ≤ t)
    (he : 1 ≤ e) (dirty : t ≤ 2*e) (first : m ≤ t+1) :
    (m+t)*(m+t) ≤ 10000*e*e*e :=
  linear_size_cubic (m+t) e (by omega) he (by omega)

/-- If no clean vertex remains, actual error incidence alone proves the
    final cubic inequality, including the zero-error/empty-graph case. -/
theorem empty_clean_cubic (ts : List V) (B C : V → V → Int)
    (dirty : ∀ u ∈ ts, ∃ v ∈ ts, err ts B C u v ≠ 0 ∨ err ts B C v u ≠ 0) :
    (ts.length : Int)*(ts.length : Int) ≤
      10000*hammingError ts B C*hammingError ts B C*hammingError ts B C := by
  have he : 0 ≤ hammingError ts B C :=
    isum_nonneg ts _ (fun u _ => isum_nonneg ts _
      (fun v _ => errorIndicator_nonneg ts B C u v))
  have bound := dirty_vertex_bound [] ts B C (by simpa using dirty)
  simpa using empty_clean_scalar (ts.length : Int) (hammingError ts B C)
    (Int.natCast_nonneg ts.length) he (by simpa using bound)

/-- The zero internal-product branch. Every premise describes the actual
    factor matrices, clean/dirty partition, or supplied numerical caps. -/
theorem zero_internal_product_cubic
    (us ts : List V) (B C : V → V → Int) (b c : Int)
    (nd : (us ++ ts).Nodup) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (capB : ∀ u ∈ us, deg us B u ≤ b)
    (capC : ∀ u ∈ us, deg us C u ≤ c)
    (dirty : ∀ u ∈ ts, ∃ v ∈ us ++ ts,
      err (us ++ ts) B C u v ≠ 0 ∨ err (us ++ ts) B C v u ≠ 0)
    (he : 1 ≤ hammingError (us ++ ts) B C) (zero : b*c = 0) :
    ((us ++ ts).length : Int)*((us ++ ts).length : Int) ≤
      10000*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C := by
  have first := partition_first_rank_bound us ts B C b c nd hb hc symB symC binB binC clean capB capC
  rw [zero] at first
  have h := zero_internal_product_scalar (us.length : Int) (ts.length : Int)
    (hammingError (us ++ ts) B C) (Int.natCast_nonneg us.length) (Int.natCast_nonneg ts.length)
    he (dirty_vertex_bound us ts B C dirty) (by simpa using first)
  simpa using h

end CliqueBoundary128

#print axioms CliqueBoundary128.empty_clean_cubic
#print axioms CliqueBoundary128.zero_internal_product_cubic
/- END CliqueBoundary128.lean -/

/- BEGIN CliqueComplete128.lean; SHA256 5e5a091a3dc7a5c999d10924e4a52730288ddd0d7638e70d6702f6c1605e70b3 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueComplete128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFirstRank128 CliquePartition128 CliqueBoundary128 CliqueFinal128
variable {V : Type} [DecidableEq V]

/-- Interface for the positive, oriented branch. This is a proposition,
    not an axiom: the outer lemmas below are ordinary implications, and
    the final theorem supplies the proved branch theorem. -/
def OrientedPartitionCubic (us ts : List V) : Prop :=
  ∀ (B C : V → V → Int) (v w : V) (b c : Int),
    (us ++ ts).Nodup → (us ++ ts).length % 4 ≠ 1 →
    (∀ i j, B i j = B j i) → (∀ i j, C i j = C j i) →
    (∀ i, B i i = 0) → (∀ i, C i i = 0) →
    (∀ i j, B i j = 0 ∨ B i j = 1) →
    (∀ i j, C i j = 0 ∨ C i j = 1) →
    (∀ u ∈ us, CleanAt (us ++ ts) B C u) →
    (∀ u ∈ ts, ∃ z ∈ us ++ ts,
      err (us ++ ts) B C u z ≠ 0 ∨ err (us ++ ts) B C z u ≠ 0) →
    v ∈ us → w ∈ us →
    (∀ u ∈ us, deg us B u ≤ b) → (∀ u ∈ us, deg us C u ≤ c) →
    deg us B v = b → deg us C w = c →
    1 ≤ b → b ≤ c → 1 ≤ hammingError (us ++ ts) B C →
    ((us ++ ts).length : Int)*((us ++ ts).length : Int) ≤
      10000*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C

/-- All empty, zero-product, maximum-extraction, and factor-orientation
    cases are discharged here. The supplied branch is positive and oriented. -/
theorem partition_cubic_of_oriented
    (us ts : List V) (oriented : OrientedPartitionCubic us ts)
    (B C : V → V → Int)
    (nd : (us ++ ts).Nodup) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ z ∈ us ++ ts,
      err (us ++ ts) B C u z ≠ 0 ∨ err (us ++ ts) B C z u ≠ 0) :
    ((us ++ ts).length : Int)*((us ++ ts).length : Int) ≤
      10000*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C*hammingError (us ++ ts) B C := by
  by_cases hempty : us = []
  · subst us
    simpa using empty_clean_cubic ts B C (by simpa using dirty)
  · obtain ⟨v, hv, w, hw, capB, capC⟩ := exists_internal_maxima us B C hempty
    let b := deg us B v
    let c := deg us C w
    have hb0 : 0 ≤ b := isum_nonneg us (B v) (fun u _ => boolean_nonneg B binB v u)
    have hc0 : 0 ≤ c := isum_nonneg us (C w) (fun u _ => boolean_nonneg C binC w u)
    have he := (clean_positive_data (us ++ ts) B C v nd (List.mem_append_left ts hv)
      hn symB symC diagB diagC binB binC (clean v hv)).1
    by_cases hzero : b*c = 0
    · exact zero_internal_product_cubic us ts B C b c nd hb0 hc0 symB symC binB binC
        clean capB capC dirty he hzero
    · have hb : 1 ≤ b := by
        by_cases hz : b = 0
        · simp [hz] at hzero
        · omega
      have hc : 1 ≤ c := by
        by_cases hz : c = 0
        · simp [hz] at hzero
        · omega
      by_cases horder : b ≤ c
      · exact oriented B C v w b c nd hn symB symC diagB diagC binB binC
          clean dirty hv hw capB capC rfl rfl hb horder he
      · have cleanSwap := clean_transpose_block us ts B C symB symC clean
        have dirtySwap : ∀ u ∈ ts, ∃ z ∈ us ++ ts,
            err (us ++ ts) C B u z ≠ 0 ∨ err (us ++ ts) C B z u ≠ 0 := by
          intro u hu
          obtain ⟨z, hz, hez⟩ := dirty u hu
          refine ⟨z, hz, ?_⟩
          rw [err_transpose (us ++ ts) B C u z symB symC,
            err_transpose (us ++ ts) B C z u symB symC]
          exact hez.symm
        have heSwap : 1 ≤ hammingError (us ++ ts) C B := by
          rw [hamming_transpose (us ++ ts) B C symB symC]
          exact he
        have h := oriented C B w v c b nd hn symC symB diagC diagB binC binB
          cleanSwap dirtySwap hw hv capC capB rfl rfl hc (by omega) heSwap
        rw [hamming_transpose (us ++ ts) B C symB symC] at h
        exact h

/-- Canonical finite partition transport. The final specialization removes
    the oriented callback using its independently proved graph branch. -/
theorem arbitrary_cubic_of_oriented
    (xs : List V) (B C : V → V → Int)
    (oriented : OrientedPartitionCubic (cleanVertices xs B C) (dirtyVertices xs B C))
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int)*(xs.length : Int) ≤
      10000*hammingError xs B C*hammingError xs B C*hammingError xs B C := by
  have h := partition_cubic_of_oriented (cleanVertices xs B C) (dirtyVertices xs B C)
    oriented B C (canonical_nodup xs B C nd)
    (by change (canonicalReorder xs B C).length % 4 ≠ 1; rw [canonical_length]; exact hn)
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
  change ((canonicalReorder xs B C).length : Int)*((canonicalReorder xs B C).length : Int) ≤
    10000*hammingError (canonicalReorder xs B C) B C*
      hammingError (canonicalReorder xs B C) B C*hammingError (canonicalReorder xs B C) B C at h
  simpa only [canonical_length, canonical_hammingError] using h

/-- Full clique approximation theorem for arbitrary finite simple undirected
    factor matrices. No partition, degree, support, rank, or scalar bound is
    assumed. The error counts ordered matrix positions against J-I. -/
theorem clique_hamming_cubic
    (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int)*(xs.length : Int) ≤
      10000*hammingError xs B C*hammingError xs B C*hammingError xs B C := by
  apply arbitrary_cubic_of_oriented xs B C ?_ nd hn symB symC diagB diagC binB binC
  intro D E v w b c nd' hn' symD symE diagD diagE binD binE clean dirty
    hv hw capD capE maximumD maximumE hb hbc _he
  exact CliqueCubic128.partition_oriented_cubic_bound
    (cleanVertices xs B C) (dirtyVertices xs B C) D E v w b c
    nd' hv hw hn' symD symE diagD diagE binD binE clean dirty
    capD capE maximumD maximumE hb hbc

end CliqueComplete128

#print axioms CliqueComplete128.partition_cubic_of_oriented
#print axioms CliqueComplete128.arbitrary_cubic_of_oriented
#print axioms CliqueComplete128.clique_hamming_cubic
/- END CliqueComplete128.lean -/

/- BEGIN CliqueGraph128.lean; SHA256 ed5d9c7fbee447a03a6691dc05e7aa3bef9f3a562c9620220398c27f061197f4 -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueGraph128
open MPFClique14 CliqueWeightedInt128 CliqueReciprocityDirector CliqueCover128 CliqueComplete128

/-- A Boolean adjacency matrix on exactly n labelled vertices. -/
abbrev Adjacency (n : Nat) := Fin n → Fin n → Bool

/-- Ordinary integer adjacency entries, with true represented by one. -/
def intAdj {n : Nat} (B : Adjacency n) (i j : Fin n) : Int := (bit (B i j) : Int)

/-- Ordinary matrix multiplication: the number of ordered B-then-C
    two-edge walks from i to j. This is not Boolean multiplication. -/
def walkCount {n : Nat} (B C : Adjacency n) (i j : Fin n) : Nat :=
  nsum (List.finRange n) (fun k => bit (B i k)*bit (C k j))

/-- The complete simple graph matrix J-I, including its zero diagonal. -/
def cliqueEntry {n : Nat} (i j : Fin n) : Nat := if i=j then 0 else 1

/-- The literal number of wrong ordered matrix positions. Each wrong
    position counts once, regardless of the size or sign of its error. -/
def orderedErrorCount {n : Nat} (B C : Adjacency n) : Nat :=
  nsum (List.finRange n) (fun i => nsum (List.finRange n)
    (fun j => if walkCount B C i j = cliqueEntry i j then 0 else 1))

theorem walkCount_cast {n : Nat} (B C : Adjacency n) (i j : Fin n) :
    (walkCount B C i j : Int) =
      prod (List.finRange n) (intAdj B) (intAdj C) i j := by
  unfold walkCount prod
  rw [nat_sum_cast]
  apply isum_congr
  intro k _
  simp only [Int.natCast_mul, intAdj]

theorem cliqueEntry_cast {n : Nat} (i j : Fin n) :
    (cliqueEntry i j : Int) = CliqueReciprocityDirector.target i j := by
  by_cases h : i=j <;> simp [cliqueEntry, CliqueReciprocityDirector.target, h]

theorem errorIndicator_cast {n : Nat} (B C : Adjacency n) (i j : Fin n) :
    ((if walkCount B C i j = cliqueEntry i j then 0 else 1 : Nat) : Int) =
      errorIndicator (List.finRange n) (intAdj B) (intAdj C) i j := by
  have he : err (List.finRange n) (intAdj B) (intAdj C) i j = 0 ↔
      walkCount B C i j = cliqueEntry i j := by
    unfold err
    rw [← walkCount_cast, ← cliqueEntry_cast]
    omega
  by_cases h : walkCount B C i j = cliqueEntry i j <;> simp [errorIndicator, he, h]

theorem orderedErrorCount_cast {n : Nat} (B C : Adjacency n) :
    (orderedErrorCount B C : Int) =
      hammingError (List.finRange n) (intAdj B) (intAdj C) := by
  unfold orderedErrorCount hammingError dsum
  rw [nat_sum_cast]
  apply isum_congr
  intro i _
  rw [nat_sum_cast]
  apply isum_congr
  intro j _
  exact errorIndicator_cast B C i j

theorem intAdj_binary {n : Nat} (B : Adjacency n) (i j : Fin n) :
    intAdj B i j = 0 ∨ intAdj B i j = 1 := by
  cases h : B i j <;> simp [intAdj, bit, h]

/-- Fully verified lower-bound theorem in the original graph language.
    For any two simple undirected graphs on n vertices, if n is not 1
    modulo 4, their ordinary adjacency-matrix product has e wrong ordered
    positions against J-I only if n^2 <= 10000 e^3. -/
theorem simple_undirected_clique_error_cubic
    (n : Nat) (B C : Adjacency n) (hn : n % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = false) (diagC : ∀ i, C i i = false) :
    n*n ≤ 10000*orderedErrorCount B C*orderedErrorCount B C*orderedErrorCount B C := by
  have symBI : ∀ i j, intAdj B i j = intAdj B j i := by
    intro i j
    simp only [intAdj, symB i j]
  have symCI : ∀ i j, intAdj C i j = intAdj C j i := by
    intro i j
    simp only [intAdj, symC i j]
  have diagBI : ∀ i, intAdj B i i = 0 := by
    intro i
    simp [intAdj, bit, diagB i]
  have diagCI : ∀ i, intAdj C i i = 0 := by
    intro i
    simp [intAdj, bit, diagC i]
  have h := clique_hamming_cubic (List.finRange n) (intAdj B) (intAdj C)
    (List.nodup_finRange n) (by simpa using hn) symBI symCI diagBI diagCI
    (intAdj_binary B) (intAdj_binary C)
  rw [← orderedErrorCount_cast B C] at h
  have cast : ((n*n : Nat) : Int) ≤
      ((10000*orderedErrorCount B C*orderedErrorCount B C*orderedErrorCount B C : Nat) : Int) := by
    simpa using h
  exact Int.ofNat_le.mp cast

end CliqueGraph128

#print axioms CliqueGraph128.walkCount_cast
#print axioms CliqueGraph128.orderedErrorCount_cast
#print axioms CliqueGraph128.simple_undirected_clique_error_cubic
/- END CliqueGraph128.lean -/

/- Exact problem definitions and full endpoint signature. The signature
   check omits the proof display; kernel checking is unaffected. -/
#print CliqueGraph128.walkCount
#print CliqueGraph128.cliqueEntry
#print CliqueGraph128.orderedErrorCount
#check CliqueGraph128.simple_undirected_clique_error_cubic
#print axioms CliqueGraph128.simple_undirected_clique_error_cubic

/- Agent128 clean-degree companion: exact frozen cubic bundle above,
followed by the full finite trimmed-compression proof of n <= 5e min(r,s).
All source imports below are removed because their dependencies are above. -/

/- BEGIN CliqueTrimmed128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueTrimmed128
open MPFClique14 CliqueWeightedInt128 CliqueWeightedCompression128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128 CliqueFirstRank128 CliqueFinal128
variable {V : Type} [DecidableEq V]

def lowDirty (U H : V → Bool) (a : V) : Bool := !U a && !H a

/-- Clean vertices with no B-neighbor in the low-degree dirty set. -/
def trimmed (xs : List V) (B : V → V → Int) (U H : V → Bool) (u : V) : Bool :=
  U u && !(xs.any (fun a => lowDirty U H a && decide (B u a ≠ 0)))

theorem trimmed_subset (xs : List V) (B : V → V → Int) (U H : V → Bool) (u : V)
    (hu : trimmed xs B U H u = true) : U u = true := by
  have h : U u = true ∧ xs.any (fun a => lowDirty U H a && decide (B u a ≠ 0)) = false := by
    simpa [trimmed] using hu
  exact h.1

theorem trimmed_zero (xs : List V) (B : V → V → Int) (U H : V → Bool) (u a : V)
    (hu : trimmed xs B U H u = true) (ha : a ∈ xs) (hlow : lowDirty U H a = true) :
    B u a = 0 := by
  have hnot : xs.any (fun a => lowDirty U H a && decide (B u a ≠ 0)) = false := by
    have h : U u = true ∧ xs.any (fun a => lowDirty U H a && decide (B u a ≠ 0)) = false := by
      simpa [trimmed] using hu
    exact h.2
  have hall := List.any_eq_false.mp hnot
  have h := hall a ha
  simpa [hlow] using h

theorem trimmed_clean (xs : List V) (B C : V → V → Int) (U H : V → Bool)
    (clean : CleanOn xs B C U) : CleanOn xs B C (trimmed xs B U H) := by
  intro u hu htrim
  exact clean u hu (trimmed_subset xs B U H u htrim)

theorem selected_size_mono (xs : List V) (U W : V → Bool)
    (sub : ∀u∈xs, U u = true → W u = true) : size xs U ≤ size xs W := by
  apply isum_mono
  intro u hu
  cases hU : U u with
  | false => simpa [mask, hU] using mask_nonneg W u
  | true => simp [mask, hU, sub u hu hU]

theorem innerDegree_mono (xs : List V) (B : V → V → Int) (U W : V → Bool) (v : V)
    (nonnegB : ∀i j, 0 ≤ B i j)
    (sub : ∀u∈xs, U u = true → W u = true) :
    innerDegree xs B U v ≤ innerDegree xs B W v := by
  apply isum_mono
  intro u hu
  cases hU : U u with
  | false =>
    have h := Int.mul_nonneg (mask_nonneg W u) (nonnegB v u)
    simpa [mask, hU] using h
  | true => simp [mask, hU, sub u hu hU]

/-- Every discarded clean vertex has an actual incidence to a low dirty vertex. -/
theorem trimmed_removal_count (xs : List V) (B : V → V → Int) (U H : V → Bool)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1) :
    size xs U ≤ size xs (trimmed xs B U H) + cut xs B U (lowDirty U H) := by
  have nonnegB := boolean_nonneg B binB
  have localBound : ∀u∈xs, mask U u ≤ mask (trimmed xs B U H) u +
      isum xs (fun a => mask U u*mask (lowDirty U H) a*B u a) := by
    intro u _
    have nonneg : ∀a∈xs, 0 ≤ mask U u*mask (lowDirty U H) a*B u a := by
      intro a _
      exact Int.mul_nonneg (Int.mul_nonneg (mask_nonneg U u) (mask_nonneg (lowDirty U H) a))
        (nonnegB u a)
    have sumNonneg := isum_nonneg xs _ nonneg
    cases hU : U u with
    | false =>
      have htrim := mask_nonneg (trimmed xs B U H) u
      simp only [mask, hU, Bool.false_eq_true, ite_false] at *
      omega
    | true =>
      cases ht : trimmed xs B U H u with
      | true => simpa [mask, hU, ht] using Int.add_le_add_left sumNonneg 1
      | false =>
        have hany : xs.any (fun a => lowDirty U H a && decide (B u a ≠ 0)) = true := by
          simpa [trimmed, hU] using ht
        obtain ⟨a, ha, hed⟩ := List.any_eq_true.mp hany
        have hd : lowDirty U H a = true ∧ B u a ≠ 0 := by simpa using hed
        have hne : B u a ≠ 0 := hd.2
        have hone : B u a = 1 := (binB u a).resolve_left hne
        have hterm := term_le_isum xs (fun a => mask U u*mask (lowDirty U H) a*B u a)
          a ha nonneg
        simpa [mask, hU, ht, hd.1, hone] using hterm
  have h := isum_mono xs (mask U) (fun u => mask (trimmed xs B U H) u +
    isum xs (fun a => mask U u*mask (lowDirty U H) a*B u a)) localBound
  rw [isum_add] at h
  exact h

theorem trimmed_removal_degree (xs : List V) (B : V → V → Int) (U H : V → Bool) (r : Int)
    (rnonneg : 0 ≤ r) (symB : ∀i j, B i j = B j i)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1)
    (cap : ∀a∈xs, H a = false → deg xs B a ≤ r) :
    size xs U ≤ size xs (trimmed xs B U H) + r*size xs (fun u => !U u) := by
  have count := trimmed_removal_count xs B U H binB
  have capLow : ∀a∈xs, lowDirty U H a = true → deg xs B a ≤ r := by
    intro a ha hlow
    have hlow' : U a = false ∧ H a = false := by simpa [lowDirty] using hlow
    exact cap a ha hlow'.2
  have cutBound := cut_degree_bound xs B U (lowDirty U H) r symB (boolean_nonneg B binB) capLow
  have sizeBound : size xs (lowDirty U H) ≤ size xs (fun u => !U u) := by
    apply selected_size_mono
    intro u _ hu
    have hlow' : U u = false ∧ H u = false := by simpa [lowDirty] using hu
    simp [hlow'.1]
  have scaled := Int.mul_le_mul_of_nonneg_left sizeBound rnonneg
  omega

/-- The complete matrix product splits over the clean and high-degree
    intermediate vertices for each surviving row. -/
theorem trimmed_product_split (xs : List V) (B C : V → V → Int) (U H : V → Bool)
    (u v : V) (hu : trimmed xs B U H u = true)
    (disjoint : ∀a∈xs, U a = true → H a = false) :
    prod xs B C u v = restrictedProduct xs B C U u v + restrictedProduct xs B C H u v := by
  unfold prod restrictedProduct
  rw [← isum_add]
  apply isum_congr
  intro a ha
  cases hU : U a with
  | true => simp [mask, hU, disjoint a ha hU]
  | false =>
    cases hH : H a with
    | true => simp [mask, hU, hH]
    | false =>
      have hz := trimmed_zero xs B U H u a hu ha (by simp [lowDirty, hU, hH])
      simp [mask, hU, hH, hz]

theorem trimmed_complement_identity (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (u v : V) (hu : trimmed xs B U H u = true) (hv : v ∈ xs)
    (clean : CleanOn xs B C U)
    (disjoint : ∀a∈xs, U a = true → H a = false) (humem : u ∈ xs) :
    compressed xs B C U u v + restrictedProduct xs B C H u v = 1 := by
  have hc := (clean u humem (trimmed_subset xs B U H u hu)).1 v hv
  have split := trimmed_product_split xs B C U H u v hu disjoint
  unfold compressed delta
  rw [split] at hc
  by_cases huv : u=v <;> simp [CliqueReciprocityDirector.target, huv] at * <;> omega

/-- Literal trimmed compression, using only the actual high-degree core
    columns. The span and column-count arguments are fully derived. -/
theorem trimmed_rank_bound (xs : List V) (B C : V → V → Int) (U H : V → Bool) (b c : Int)
    (nd : xs.Nodup) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1) (binC : ∀i j, C i j = 0 ∨ C i j = 1)
    (clean : CleanOn xs B C U)
    (disjoint : ∀a∈xs, U a = true → H a = false)
    (capB : ∀u∈xs, U u = true → innerDegree xs B U u ≤ b)
    (capC : ∀u∈xs, U u = true → innerDegree xs C U u ≤ c) :
    size xs (trimmed xs B U H) ≤ (size xs H+1)*(1+b*c) := by
  let U0 := trimmed xs B U H
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have clean0 := trimmed_clean xs B C U H clean
  have partition : ∀a∈xs, U a = !(fun a => !U a) a := by intro a _; simp
  have decomp : ∀u∈xs.filter U0, ∀v∈xs.filter U0,
      (bit (compressionBool xs B C U v u) : Int)+prod (xs.filter H) B C u v=1 := by
    intro u hu v hv
    have hu' := List.mem_filter.mp hu
    have hv' := List.mem_filter.mp hv
    rw [compression_bit_value xs B C U u v
      (compressed_zero_one xs B C (fun a => !U a) U u v hv'.1 partition nonnegB nonnegC
        (clean0 u hu'.1 hu'.2).1), prod_filter]
    exact trimmed_complement_identity xs B C U H u v hu'.2 hv'.1 clean disjoint hu'.1
  have diag : ∀v∈xs.filter U0, compressionBool xs B C U v v = true := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact compressionBool_diagonal xs B C U v hv'.1 nonnegB nonnegC (clean0 v hv'.1 hv'.2).1
  have innerCap : ∀u∈xs, U u=true → innerDegree xs B U0 u ≤ b := by
    intro u hu hU
    exact Int.le_trans (innerDegree_mono xs B U0 U u nonnegB
      (fun a _ ha => trimmed_subset xs B U H a ha)) (capB u hu hU)
  have support : ∀v∈xs.filter U0,
      isum (xs.filter U0) (fun u => (bit (compressionBool xs B C U v u) : Int)) ≤ 1+b*c := by
    intro v hv
    rw [filtered_column_bits xs B C U0 (fun a => !U a) U v hv partition nonnegB nonnegC clean0]
    have hv' := List.mem_filter.mp hv
    have hcol := compressed_column_bound_inner xs B C U0 U v b nd hv'.1 hv'.2
      symB symC nonnegC innerCap
    have hcap := Int.mul_le_mul_of_nonneg_left
      (capC v hv'.1 (trimmed_subset xs B U H v hv'.2)) hb
    omega
  have Dnonneg : 0 ≤ 1+b*c := by
    have h := Int.mul_nonneg hb hc
    omega
  have bound := literal_int_complement_unweighted_bound (xs.filter H) (xs.filter U0)
    B C (compressionBool xs B C U) (1+b*c) binB binC decomp diag Dnonneg support
  simpa only [filtered_length] using bound

end CliqueTrimmed128

#print axioms CliqueTrimmed128.trimmed_removal_degree
#print axioms CliqueTrimmed128.trimmed_product_split
#print axioms CliqueTrimmed128.trimmed_rank_bound

/- END CliqueTrimmed128.lean -/

/- BEGIN CliqueCleanDegree128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueCleanDegree128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128 CliqueFirstRank128 CliqueFinal128
open CliqueHighCores128 CliquePartition128 CliqueBoundary128 CliqueTrimmed128
variable {V : Type} [DecidableEq V]

/-- Every clean vertex has an actual B-neighbor in the dirty part. -/
theorem clean_has_dirty_neighbor
    (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us++ts).Nodup) (hu : u ∈ us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1)
    (clean : ∀v∈us, CleanAt (us++ts) B C v) :
    ∃a∈ts, B u a = 1 := by
  obtain ⟨a, ha, b, hb, witness⟩ := reverse_error_witness (us++ts) B C u nd
    (List.mem_append_left ts hu) hn symB symC diagB diagC (clean u hu).1 (clean u hu).2
  have he : err (us++ts) B C a b ≠ 0 := by
    intro hz
    simp [hz] at witness
  have hbnot : b ∉ us := by
    intro hbU
    apply he
    unfold err
    rw [(clean b hbU).2 a ha]
    omega
  have hbT : b ∈ ts := (List.mem_append.mp hb).resolve_left hbnot
  have hBub : B u b = 1 := by
    rcases binB u b with hz | ho
    · simp [hz] at witness
    · exact ho
  exact ⟨b, hbT, hBub⟩

theorem internal_degree_gap
    (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us++ts).Nodup) (hu : u ∈ us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1)
    (clean : ∀v∈us, CleanAt (us++ts) B C v) :
    deg us B u+1 ≤ deg (us++ts) B u := by
  obtain ⟨a, ha, hone⟩ := clean_has_dirty_neighbor us ts B C u nd hu hn symB symC diagB diagC binB clean
  have h := term_le_isum ts (B u) a ha (fun v _ => boolean_nonneg B binB u v)
  rw [hone] at h
  rw [deg_append]
  exact Int.add_le_add_left h (deg us B u)

theorem trimmed_scalar_bound (e b c h r : Int)
    (hb : 1 ≤ b) (hc : 1 ≤ c) (hh : 0 ≤ h)
    (high : h*c ≤ e) (ce : c ≤ e) (gap : b+1 ≤ r) :
    (h+1)*(1+b*c) ≤ 2*e*r := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show 1+b*c ≤ (b+1)*c by grind)
    (show 0 ≤ h+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show (h+1)*c ≤ 2*e by grind)
    (show 0 ≤ b+1 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left gap (show 0 ≤ 2*e by omega)
  grind

/-- Positive internal-degree branch. Both discarded-vertex counting and
    the trimmed Boolean-span estimate are derived from actual matrices. -/
theorem partition_positive_degree_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1) (binC : ∀i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃a∈us++ts, err (us++ts) B C u a ≠ 0 ∨ err (us++ts) B C a u ≠ 0)
    (capB : ∀u∈us, deg us B u ≤ b) (capC : ∀u∈us, deg us C u ≤ c)
    (maxB : deg us B v = b) (maxC : deg us C w = c) (hb : 1 ≤ b) (hc : 1 ≤ c) :
    ((us++ts).length : Int) ≤ (4*deg (us++ts) B v+2)*hammingError (us++ts) B C := by
  let xs := us++ts
  let U := cleanSelector us
  let H := highSet xs B v
  let r := deg xs B v
  let e := hammingError xs B C
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have hvx : v ∈ xs := List.mem_append_left ts hv
  have hUv : U v = true := by simp [U, cleanSelector, hv]
  have rnonneg : 0 ≤ r := isum_nonneg xs (B v) (fun u _ => boolean_nonneg B binB v u)
  have disjoint : ∀a∈xs, U a = true → H a = false := by
    intro a ha hUa
    have heq := clean_B_degrees_equal xs B C a v nd ha hvx symB symC
      (cleanU a ha hUa).1 (cleanU v hvx hUv).1
    simp [H, highSet, heq]
  have capBU : ∀u∈xs, U u = true → innerDegree xs B U u ≤ b := by
    intro u _ hU
    have hu : u ∈ us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts B u nd]
    exact capB u hu
  have capCU : ∀u∈xs, U u = true → innerDegree xs C U u ≤ c := by
    intro u _ hU
    have hu : u ∈ us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts C u nd]
    exact capC u hu
  have rankBound := trimmed_rank_bound xs B C U H b c nd (by omega) (by omega)
    symB symC binB binC cleanU disjoint capBU capCU
  have removeBound := trimmed_removal_degree xs B U H r rnonneg symB binB
    (fun a _ hH => high_false_degree xs B v a hH)
  have usize : size xs U = (us.length : Int) := CliqueFirstRank128.clean_selector_size us ts nd
  have tsize : size xs (fun u => !U u) = (ts.length : Int) := complement_selector_size us ts nd
  rw [usize, tsize] at removeBound
  have support := (partition_high_support_charges us ts B C v w nd hv hw clean symB symC binB binC).1
  rw [maxC] at support
  have internal := partition_internal_product_bound us ts B C v w nd hv hw hn
    symB symC diagB diagC binB binC clean
  rw [maxB, maxC] at internal
  have ce : c ≤ e := by
    have scale := Int.mul_le_mul_of_nonneg_right hb (show 0 ≤ c by omega)
    change b*c ≤ e at internal
    omega
  have gap := internal_degree_gap us ts B C v nd hv hn symB symC diagB diagC binB clean
  rw [maxB] at gap
  have rankScalar := trimmed_scalar_bound e b c (size xs H) r hb hc (size_nonneg xs H)
    support ce gap
  have dirtyBound := dirty_vertex_bound us ts B C dirty
  have removeScalar := Int.mul_le_mul_of_nonneg_left dirtyBound rnonneg
  have lengthEq : ((us++ts).length : Int) = (us.length : Int)+(ts.length : Int) := by simp
  change (us.length : Int) ≤ size xs (trimmed xs B U H)+r*(ts.length : Int) at removeBound
  change (ts.length : Int) ≤ 2*e at dirtyBound
  change r*(ts.length : Int) ≤ r*(2*e) at removeScalar
  change ((us++ts).length : Int) ≤ (4*r+2)*e
  grind

/-- Full one-sided clean-degree estimate; maxima and the zero internal
    product branch are handled internally. -/
theorem partition_clean_degree_bound
    (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us++ts).Nodup) (hu : u ∈ us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1) (binC : ∀i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀v∈us, CleanAt (us++ts) B C v)
    (dirty : ∀v∈ts, ∃a∈us++ts, err (us++ts) B C v a ≠ 0 ∨ err (us++ts) B C a v ≠ 0) :
    ((us++ts).length : Int) ≤ 5*hammingError (us++ts) B C*deg (us++ts) B u := by
  have hnonempty : us ≠ [] := by intro hz; simp [hz] at hu
  obtain ⟨v, hv, w, hw, capB, capC⟩ := exists_internal_maxima us B C hnonempty
  let b := deg us B v
  let c := deg us C w
  let r := deg (us++ts) B u
  let e := hammingError (us++ts) B C
  have positive := clean_positive_data (us++ts) B C u nd (List.mem_append_left ts hu)
    hn symB symC diagB diagC binB binC (clean u hu)
  have he : 1 ≤ e := positive.1
  have hr1 : 1 ≤ r := positive.2.1
  have hre := clean_degree_even (us++ts) B C u symC diagB diagC (clean u hu).1
  obtain ⟨k, hk⟩ := hre
  have hr : 2 ≤ r := by change r=2*k at hk; omega
  have hb0 : 0 ≤ b := isum_nonneg us (B v) (fun a _ => boolean_nonneg B binB v a)
  have hc0 : 0 ≤ c := isum_nonneg us (C w) (fun a _ => boolean_nonneg C binC w a)
  have degreeEq := clean_B_degrees_equal (us++ts) B C v u nd
    (List.mem_append_left ts hv) (List.mem_append_left ts hu) symB symC (clean v hv).1 (clean u hu).1
  by_cases hz : b*c=0
  · have first := partition_first_rank_bound us ts B C b c nd hb0 hc0 symB symC binB binC clean capB capC
    rw [hz] at first
    have dirtyBound := dirty_vertex_bound us ts B C dirty
    have lengthEq : ((us++ts).length : Int) = (us.length : Int)+(ts.length : Int) := by simp
    have hlinear : ((us++ts).length : Int) ≤ 5*e := by
      change (ts.length : Int) ≤ 2*e at dirtyBound
      simp only [Int.add_zero, Int.mul_one] at first
      omega
    have hscale := Int.mul_le_mul_of_nonneg_left hr1 (show 0 ≤ 5*e by omega)
    change ((us++ts).length : Int) ≤ 5*e*r
    grind
  · have hb : 1 ≤ b := by
      by_cases hbz : b=0
      · simp [hbz] at hz
      · omega
    have hc : 1 ≤ c := by
      by_cases hcz : c=0
      · simp [hcz] at hz
      · omega
    have h := partition_positive_degree_bound us ts B C v w b c nd hv hw hn
      symB symC diagB diagC binB binC clean dirty capB capC rfl rfl hb hc
    rw [degreeEq] at h
    change ((us++ts).length : Int) ≤ (4*r+2)*e at h
    have hscale := Int.mul_le_mul_of_nonneg_right (show 4*r+2 ≤ 5*r by omega) (show 0 ≤ e by omega)
    change ((us++ts).length : Int) ≤ 5*e*r
    grind

theorem clean_dirtySelector_false (xs : List V) (B C : V → V → Int) (u : V)
    (clean : CleanAt xs B C u) : dirtySelector xs B C u = false := by
  unfold dirtySelector
  apply List.any_eq_false.mpr
  intro v hv
  simp [err, clean.1 v hv, clean.2 v hv]

/-- End-to-end matrix theorem at any actual doubly clean vertex. All
    partitions, high cores, trimmed sets, degree maxima, and rank estimates
    are internal. No bound on degrees at dirty vertices is assumed. -/
theorem clique_clean_degree_bound
    (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1) (binC : ∀i j, C i j = 0 ∨ C i j = 1)
    (clean : CleanAt xs B C u) :
    (xs.length : Int) ≤ 5*hammingError xs B C*deg xs B u := by
  have hU : u ∈ cleanVertices xs B C := by
    apply List.mem_filter.mpr
    exact ⟨hu, by simp [clean_dirtySelector_false xs B C u clean]⟩
  have h := partition_clean_degree_bound (cleanVertices xs B C) (dirtyVertices xs B C) B C u
    (canonical_nodup xs B C nd) hU
    (by change (canonicalReorder xs B C).length % 4 ≠ 1; rw [canonical_length]; exact hn)
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
  change ((canonicalReorder xs B C).length : Int) ≤
    5*hammingError (canonicalReorder xs B C) B C*deg (canonicalReorder xs B C) B u at h
  rw [canonical_length, canonical_hammingError, deg_perm (canonical_perm xs B C) B u] at h
  exact h

theorem clique_clean_degree_bounds
    (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (binB : ∀i j, B i j = 0 ∨ B i j = 1) (binC : ∀i j, C i j = 0 ∨ C i j = 1)
    (clean : CleanAt xs B C u) :
    (xs.length : Int) ≤ 5*hammingError xs B C*deg xs B u ∧
    (xs.length : Int) ≤ 5*hammingError xs B C*deg xs C u := by
  constructor
  · exact clique_clean_degree_bound xs B C u nd hu hn symB symC diagB diagC binB binC clean
  · have cleanSwap : CleanAt xs C B u := by
      constructor
      · intro v hv
        rw [transpose_prod xs C B u v symC symB, clean.2 v hv, target_sym]
      · intro v hv
        rw [transpose_prod xs C B v u symC symB, clean.1 v hv, target_sym]
    have h := clique_clean_degree_bound xs C B u nd hu hn symC symB diagC diagB binC binB cleanSwap
    rw [hamming_transpose xs B C symB symC] at h
    exact h

theorem clique_no_clean_bound (xs : List V) (B C : V → V → Int)
    (noClean : ∀u∈xs, ¬CleanAt xs B C u) :
    (xs.length : Int) ≤ 2*hammingError xs B C := by
  have empty : cleanVertices xs B C = [] := by
    cases he : cleanVertices xs B C with
    | nil => rfl
    | cons u us =>
      have hu : u ∈ cleanVertices xs B C := by simp [he]
      have hf := List.mem_filter.mp hu
      have hfalse : dirtySelector xs B C u = false := by simpa using hf.2
      exact False.elim (noClean u hf.1 (dirtySelector_false_clean xs B C u hfalse))
  have h := canonical_dirty_size xs B C
  have hlen := canonical_length xs B C
  simp only [canonicalReorder, empty, List.nil_append] at hlen
  rw [hlen] at h
  exact h

end CliqueCleanDegree128

#print axioms CliqueCleanDegree128.clean_has_dirty_neighbor
#print axioms CliqueCleanDegree128.internal_degree_gap
#print axioms CliqueCleanDegree128.partition_positive_degree_bound
#print axioms CliqueCleanDegree128.partition_clean_degree_bound
#print axioms CliqueCleanDegree128.clique_clean_degree_bound
#print axioms CliqueCleanDegree128.clique_clean_degree_bounds
#print axioms CliqueCleanDegree128.clique_no_clean_bound

/- END CliqueCleanDegree128.lean -/

/- BEGIN CliqueCleanDegreeGraph128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueCleanDegreeGraph128
open MPFClique14 CliqueWeightedInt128 CliqueReciprocityDirector CliqueCover128 CliqueSupport128
open CliqueGraph128 CliqueCleanDegree128

def degree {n : Nat} (B : Adjacency n) (u : Fin n) : Nat :=
  nsum (List.finRange n) (fun v => bit (B u v))

/-- Both the actual row and actual column of the ordinary product agree
    with the complete graph matrix at the reference vertex. -/
def CleanProduct {n : Nat} (B C : Adjacency n) (u : Fin n) : Prop :=
  ∀v, walkCount B C u v = cliqueEntry u v ∧ walkCount B C v u = cliqueEntry v u

theorem degree_cast {n : Nat} (B : Adjacency n) (u : Fin n) :
    (degree B u : Int) = deg (List.finRange n) (intAdj B) u :=
  nat_sum_cast (List.finRange n) (fun v => bit (B u v))

theorem cleanProduct_iff {n : Nat} (B C : Adjacency n) (u : Fin n) :
    CleanProduct B C u ↔ CleanAt (List.finRange n) (intAdj B) (intAdj C) u := by
  constructor
  · intro clean
    constructor
    · intro v _
      rw [← walkCount_cast, ← cliqueEntry_cast]
      exact congrArg Int.ofNat (clean v).1
    · intro v _
      rw [← walkCount_cast, ← cliqueEntry_cast]
      exact congrArg Int.ofNat (clean v).2
  · intro clean v
    have hrow := clean.1 v (List.mem_finRange v)
    have hcol := clean.2 v (List.mem_finRange v)
    rw [← walkCount_cast, ← cliqueEntry_cast] at hrow hcol
    exact ⟨Int.ofNat_inj.mp hrow, Int.ofNat_inj.mp hcol⟩

/-- Literal graph endpoint of the degree-sensitive theorem. The degree
    bound concerns a clean vertex only; dirty vertices may have any degree. -/
theorem simple_undirected_clean_degree_linear
    (n : Nat) (B C : Adjacency n) (u : Fin n) (hn : n % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = false) (diagC : ∀i, C i i = false)
    (clean : CleanProduct B C u) :
    n ≤ 5*orderedErrorCount B C*min (degree B u) (degree C u) := by
  have symBI : ∀i j, intAdj B i j = intAdj B j i := by
    intro i j
    simp only [intAdj, symB i j]
  have symCI : ∀i j, intAdj C i j = intAdj C j i := by
    intro i j
    simp only [intAdj, symC i j]
  have diagBI : ∀i, intAdj B i i = 0 := by intro i; simp [intAdj, bit, diagB i]
  have diagCI : ∀i, intAdj C i i = 0 := by intro i; simp [intAdj, bit, diagC i]
  have h := clique_clean_degree_bounds (List.finRange n) (intAdj B) (intAdj C) u
    (List.nodup_finRange n) (List.mem_finRange u) (by simpa using hn)
    symBI symCI diagBI diagCI (intAdj_binary B) (intAdj_binary C) ((cleanProduct_iff B C u).mp clean)
  have hB := h.1
  have hC := h.2
  rw [← orderedErrorCount_cast, ← degree_cast] at hB hC
  have hBn : n ≤ 5*orderedErrorCount B C*degree B u := by
    have cast : (n : Int) ≤ ((5*orderedErrorCount B C*degree B u : Nat) : Int) := by simpa using hB
    exact Int.ofNat_le.mp cast
  have hCn : n ≤ 5*orderedErrorCount B C*degree C u := by
    have cast : (n : Int) ≤ ((5*orderedErrorCount B C*degree C u : Nat) : Int) := by simpa using hC
    exact Int.ofNat_le.mp cast
  by_cases hdeg : degree B u ≤ degree C u
  · simpa [Nat.min_eq_left hdeg] using hBn
  · have hdeg' : degree C u ≤ degree B u := by omega
    simpa [Nat.min_eq_right hdeg'] using hCn

theorem no_clean_vertices_linear (n : Nat) (B C : Adjacency n)
    (noClean : ∀u, ¬CleanProduct B C u) : n ≤ 2*orderedErrorCount B C := by
  have h := clique_no_clean_bound (List.finRange n) (intAdj B) (intAdj C)
    (fun u _ hc => noClean u ((cleanProduct_iff B C u).mpr hc))
  rw [← orderedErrorCount_cast] at h
  have cast : (n : Int) ≤ ((2*orderedErrorCount B C : Nat) : Int) := by simpa using h
  exact Int.ofNat_le.mp cast

/-- All cases, including no clean vertices, are exposed without an
    existential or nonemptiness assumption on the graph. -/
theorem clean_degree_or_empty
    (n : Nat) (B C : Adjacency n) (hn : n % 4 ≠ 1)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = false) (diagC : ∀i, C i i = false) :
    n ≤ 2*orderedErrorCount B C ∨
      ∃u, CleanProduct B C u ∧ n ≤ 5*orderedErrorCount B C*min (degree B u) (degree C u) := by
  classical
  by_cases hc : ∃u, CleanProduct B C u
  · obtain ⟨u, hu⟩ := hc
    exact Or.inr ⟨u, hu, simple_undirected_clean_degree_linear n B C u hn symB symC diagB diagC hu⟩
  · apply Or.inl
    apply no_clean_vertices_linear n B C
    intro u hu
    exact hc ⟨u, hu⟩

theorem simple_undirected_max_degree_linear
    (n D : Nat) (B C : Adjacency n) (hn : n % 4 ≠ 1) (hD : 1 ≤ D)
    (symB : ∀i j, B i j = B j i) (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = false) (diagC : ∀i, C i i = false)
    (capB : ∀u, degree B u ≤ D) : n ≤ 5*orderedErrorCount B C*D := by
  rcases clean_degree_or_empty n B C hn symB symC diagB diagC with hsmall | hclean
  · have hscale := Nat.mul_le_mul_left (5*orderedErrorCount B C) hD
    grind
  · obtain ⟨u, _, hu⟩ := hclean
    have hcap := Nat.le_trans (Nat.min_le_left (degree B u) (degree C u)) (capB u)
    exact Nat.le_trans hu (Nat.mul_le_mul_left (5*orderedErrorCount B C) hcap)

end CliqueCleanDegreeGraph128

#print axioms CliqueCleanDegreeGraph128.cleanProduct_iff
#print axioms CliqueCleanDegreeGraph128.simple_undirected_clean_degree_linear
#print axioms CliqueCleanDegreeGraph128.no_clean_vertices_linear
#print axioms CliqueCleanDegreeGraph128.clean_degree_or_empty
#print axioms CliqueCleanDegreeGraph128.simple_undirected_max_degree_linear

/- END CliqueCleanDegreeGraph128.lean -/

#print CliqueCleanDegreeGraph128.degree
#print CliqueCleanDegreeGraph128.CleanProduct
#check CliqueCleanDegreeGraph128.simple_undirected_clean_degree_linear
#check CliqueCleanDegreeGraph128.clean_degree_or_empty
#check CliqueCleanDegreeGraph128.simple_undirected_max_degree_linear
#print axioms CliqueCleanDegreeGraph128.simple_undirected_clean_degree_linear

/- Agent128 unrestricted seven-tenths theorem.
The full frozen clean-degree bundle above remains a verbatim prefix.
The conditional three-quarters dependencies and seven-tenths modules follow.
Only redundant imports are mechanically removed. -/

/- BEGIN CliqueDenseDegree128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueDenseDegree128
open MPFClique14 CliqueWeightedInt128 CliqueReciprocityDirector CliqueCover128 CliqueCore128
open CliqueSupport128 CliqueBlock128 CliqueHighCounts128 CliqueCompression128
open CliqueWeightedCompression128 CliqueFirstRank128 CliqueFinal128 CliqueHighCores128
variable {V : Type} [DecidableEq V]

theorem sum_inner_degree (xs : List V) (B : V → V → Int) (U : V → Bool)
    (symB : ∀ i j, B i j=B j i) :
    isum xs (innerDegree xs B U) = isum xs (fun u => mask U u*deg xs B u) := by
  unfold innerDegree
  rw [isum_swap]
  apply isum_congr
  intro u _
  rw [isum_mul_left]
  congr 1
  apply isum_congr
  intro a _
  exact symB a u

/-- Every clean B-stub is counted either by the high core, by the induced
clean degree budget, or by the bounded-degree dirty vertices. -/
theorem high_core_stub_count (xs : List V) (B : V → V → Int)
    (U HB : V → Bool) (r b : Int) (hr : 0 ≤ r) (hb : 0 ≤ b)
    (symB : ∀ i j, B i j=B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (cleanDegree : ∀ u ∈ xs, U u=true → deg xs B u=r)
    (internalCap : ∀ u ∈ xs, U u=true → innerDegree xs B U u≤b)
    (lowB : ∀ a ∈ xs, HB a=false → deg xs B a≤r) :
    r*size xs U ≤ cut xs B U HB+b*size xs U+r*size xs (fun u => !U u) := by
  have point : ∀ a ∈ xs,
      innerDegree xs B U a ≤ mask HB a*innerDegree xs B U a+
        b*mask U a+r*mask (fun u => !U u) a := by
    intro a ha
    cases hH : HB a with
    | true => cases hU : U a <;> simp [mask,hH,hU] <;> omega
    | false =>
      cases hU : U a with
      | true => simpa [mask,hH,hU] using internalCap a ha hU
      | false =>
        have h1 := innerDegree_le_full xs B U a nonnegB
        have h2 := lowB a ha hH
        simpa [mask,hH,hU] using (Int.le_trans h1 h2)
  have h := isum_mono xs _ _ point
  rw [sum_inner_degree xs B U symB] at h
  have total : isum xs (fun u => mask U u*deg xs B u)=r*size xs U := by
    calc
      _ = isum xs (fun u => r*mask U u) := by
        apply isum_congr
        intro u hu
        cases hU : U u with
        | false => simp [mask,hU]
        | true => simp [mask,hU,cleanDegree u hu hU]
      _ = _ := isum_mul_left xs r (mask U)
  rw [total,isum_add,isum_add,isum_mul_left,isum_mul_left,
    ← cut_inner_identity xs B U HB symB] at h
  exact h

/-- The high-core/clean rectangle has no errors at all. In this application
the usual es term disappears because its column endpoint is clean. -/
theorem clean_column_weighted_count (xs : List V) (B C : V → V → Int)
    (U HB : V → Bool) (symB : ∀ i j, B i j=B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j)
    (clean : CleanOn xs B C U) :
    isum xs (fun u => mask U u*innerDegree xs B HB u*innerDegree xs C U u) ≤
      size xs HB*size xs U := by
  have lower : isum xs (fun u => mask U u*innerDegree xs B HB u*innerDegree xs C U u) ≤
      isum xs (fun u => innerDegree xs B HB u*innerDegree xs C U u) := by
    apply isum_mono
    intro u _
    have hn := Int.mul_nonneg (innerDegree_nonneg xs B HB u nonnegB)
      (innerDegree_nonneg xs C U u nonnegC)
    cases hU : U u <;> simp [mask,hU] <;> omega
  rw [weighted_walk_identity xs B C HB U symB] at lower
  have rectangleBound : rectangle xs B C HB U ≤ size xs HB*size xs U := by
    unfold rectangle
    rw [← mask_product_sum xs HB U]
    apply dsum_mono
    intro a ha u hu
    cases hU : U u with
    | false => simp [mask,hU]
    | true =>
      have hp := (clean u hu hU).2 a ha
      rw [hp]
      have ht : CliqueReciprocityDirector.target a u≤1 := by
        unfold CliqueReciprocityDirector.target
        split <;> omega
      have hscale := Int.mul_le_mul_of_nonneg_left ht
        (Int.mul_nonneg (mask_nonneg HB a) (mask_nonneg U u))
      simpa only [Int.mul_one] using hscale
  exact Int.le_trans lower rectangleBound

/-- Weighted first compression. The support coefficient is the induced
degree b, while the weights are bounded by the full clean degree r. -/
theorem clean_internal_weighted_quadratic
    (xs : List V) (B C : V → V → Int) (U HB : V → Bool) (b r : Int)
    (nd : xs.Nodup) (hb : 0 ≤ b) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (binB : ∀ i j, B i j=0 ∨ B i j=1)
    (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : CleanOn xs B C U)
    (internalCap : ∀ u ∈ xs, U u=true → innerDegree xs B U u≤b)
    (cleanDegree : ∀ u ∈ xs, U u=true → deg xs B u=r) :
    (cut xs B U HB)^2 ≤ r*(size xs (fun a => !U a)+1)*
      (cut xs B U HB+b*isum xs (fun u =>
        mask U u*innerDegree xs B HB u*innerDegree xs C U u)) := by
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  let core := xs.filter (fun a => !U a)
  let vertices := xs.filter U
  let N := compressionBool xs B C U
  let y := innerDegree xs B HB
  let d := fun v => 1+b*innerDegree xs C U v
  have partition : ∀ a ∈ xs, U a=!(fun u => !U u) a := by intro a _; simp
  have decomp : ∀ u ∈ vertices, ∀ v ∈ vertices,
      (bit (N v u) : Int)+prod core B C u v=1 := by
    intro u hu v hv
    have h := filtered_complement_bool xs B C U (fun a => !U a) U u v hu hv
      partition nonnegB nonnegC clean
    cases he : compressionBool xs B C U v u <;> simpa [bit,N,he] using h
  have diag : ∀ v ∈ vertices, N v v=true := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact compressionBool_diagonal xs B C U v hv'.1 nonnegB nonnegC (clean v hv'.1 hv'.2).1
  have positive : ∀ v ∈ vertices, 0<d v := by
    intro v _
    have hp := Int.mul_nonneg hb (innerDegree_nonneg xs C U v nonnegC)
    dsimp [d]
    omega
  have support : ∀ v ∈ vertices, isum vertices (fun u => (bit (N v u) : Int))≤d v := by
    intro v hv
    change isum (xs.filter U) (fun u => (bit (compressionBool xs B C U v u) : Int))≤d v
    rw [filtered_column_bits xs B C U (fun a => !U a) U v hv partition nonnegB nonnegC clean]
    have hv' := List.mem_filter.mp hv
    exact compressed_column_bound_inner xs B C U U v b nd hv'.1 hv'.2 symB symC nonnegC internalCap
  have weightNonneg : ∀ v ∈ vertices, 0≤y v := by
    intro v _
    exact innerDegree_nonneg xs B HB v nonnegB
  have weight : ∀ v ∈ vertices, y v≤r := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    have h := innerDegree_le_full xs B HB v nonnegB
    rw [cleanDegree v hv'.1 hv'.2] at h
    exact h
  have h := literal_int_complement_weighted_quadratic core vertices B C N y d r
    binB binC decomp diag hr positive support weightNonneg weight
  have expand : isum vertices (fun v => y v*d v)=
      isum vertices y+b*isum vertices (fun v => y v*innerDegree xs C U v) := by
    calc
      _ = isum vertices (fun v => y v+b*(y v*innerDegree xs C U v)) := by
        apply isum_congr
        intro v _
        dsimp [d]
        grind
      _ = _ := by rw [isum_add,isum_mul_left]
  rw [expand] at h
  change (isum (xs.filter U) y)^2 ≤ r*((core.length : Int)+1)*
    (isum (xs.filter U) y+b*isum (xs.filter U) (fun v => y v*innerDegree xs C U v)) at h
  simp only [isum_filter] at h
  have hY : isum xs (fun v => mask U v*y v)=cut xs B U HB :=
    (cut_sum_identity xs B U HB).symm
  rw [hY] at h
  simpa only [core,filtered_length,y,Int.mul_assoc] using h

theorem stub_mass_quarter (e m t r s b Y : Int)
    (hr : 1≤r) (hs : 1≤s) (he : 1≤e)
    (hq : 8*e≤r*s) (hbs : b*s≤4*e)
    (hm : 8*e≤m) (ht : t≤2*e)
    (stubs : r*m≤Y+b*m+r*t) : r*m≤4*Y := by
  have hbscale : (2*b)*s≤r*s := by grind
  have half : 2*b≤r := Int.le_of_mul_le_mul_right hbscale (by omega)
  have halfM := Int.mul_le_mul_of_nonneg_right half (show 0≤m by omega)
  have rt := Int.mul_le_mul_of_nonneg_left ht (show 0≤r by omega)
  have rm := Int.mul_le_mul_of_nonneg_left hm (show 0≤r by omega)
  grind

theorem internal_weight_one_sided (e m r b c k h Y Z : Int)
    (he : 1≤e) (hm : 1≤m) (hr : 1≤r) (hb : 0≤b) (hc : 1≤c)
    (hk : 0≤k) (hh : 0≤h) (long : 96*e≤m)
    (mass : r*m≤4*Y) (upper : Y≤r*m)
    (weighted : Y*Y≤r*k*(Y+b*Z)) (count : Z≤h*m)
    (kcap : k≤3*e) (hcap : h*c≤e) :
    m*r*c≤96*e*e*b := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hr0 : 0≤r := by omega
  have hc0 : 0≤c := by omega
  have hrm0 := Int.mul_nonneg hr0 hm0
  have square := Int.mul_self_le_mul_self hrm0 mass
  have wscale := Int.mul_le_mul_of_nonneg_left weighted (show (0:Int)≤16 by decide)
  have zscale := Int.mul_le_mul_of_nonneg_left count hb
  have inner : Y+b*Z≤(r+b*h)*m := by grind
  have innerScale := Int.mul_le_mul_of_nonneg_left inner (Int.mul_nonneg hr0 hk)
  have ub0 : 0≤r*((r+b*h)*m) := Int.mul_nonneg hr0
    (Int.mul_nonneg (by have hp := Int.mul_nonneg hb hh; omega) hm0)
  have coreScale := Int.mul_le_mul_of_nonneg_right kcap ub0
  have combine : (r*m)*(r*m)≤(48*e*(r+b*h))*(r*m) := by grind
  have first := Int.le_of_mul_le_mul_right combine (Int.mul_pos (by omega) (by omega))
  have firstC := Int.mul_le_mul_of_nonneg_right first hc0
  have highScale := Int.mul_le_mul_of_nonneg_left hcap
    (show 0≤48*e*b from Int.mul_nonneg (Int.mul_nonneg (by decide) he0) hb)
  have longScale := Int.mul_le_mul_of_nonneg_right long (Int.mul_nonneg hr0 hc0)
  grind

theorem partition_one_sided_dense_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts,
      err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀ u∈us, deg us B u≤b) (capC : ∀ u∈us, deg us C u≤c)
    (maximumB : deg us B v=b) (maximumC : deg us C w=c)
    (hb : 1≤b) (hc : 1≤c)
    (long : 96*hammingError (us++ts) B C≤(us.length : Int))
    (bigProduct : 8*hammingError (us++ts) B C≤deg (us++ts) B v*deg (us++ts) C v) :
    (us.length : Int)*deg (us++ts) B v*c≤
      96*hammingError (us++ts) B C*hammingError (us++ts) B C*b := by
  let xs := us++ts
  let U := cleanSelector us
  let HB := highSet xs B v
  let r := deg xs B v
  let s := deg xs C v
  let e := hammingError xs B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let k := t+1
  let h := size xs HB
  let Y := cut xs B U HB
  let Z := isum xs (fun u => mask U u*innerDegree xs B HB u*innerDegree xs C U u)
  have hvx : v∈xs := List.mem_append_left ts hv
  have hwx : w∈xs := List.mem_append_left ts hw
  have hUv : U v=true := by simp [U,cleanSelector,hv]
  have hUw : U w=true := by simp [U,cleanSelector,hw]
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have positive := clean_positive_data xs B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1≤e := positive.1
  have hr : 1≤r := positive.2.1
  have hs : 1≤s := positive.2.2
  have hm : 1≤m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hb0 : 0≤b := by omega
  have hr0 : 0≤r := by omega
  have sizeU : size xs U=m := CliqueFinal128.size_clean_partition us ts nd
  have sizeT : size xs (fun a => !U a)=t := complement_selector_size us ts nd
  have innerC : innerDegree xs C U w=c := by
    change innerDegree (us++ts) C (cleanSelector us) w=c
    rw [innerDegree_partition us ts C w nd,maximumC]
  have degrees := clean_degrees_at_reference xs B C U v nd hvx hUv symB symC cleanU
  have internalCap : ∀ u∈xs, U u=true → innerDegree xs B U u≤b := by
    intro u _ hU
    have hu : u∈us := by simpa [U,cleanSelector] using hU
    change innerDegree (us++ts) B (cleanSelector us) u≤b
    rw [innerDegree_partition us ts B u nd]
    exact capB u hu
  have stub0 := high_core_stub_count xs B U HB r b hr0 hb0 symB nonnegB degrees.1
    internalCap (fun a _ ha => high_false_degree xs B v a ha)
  have stubs : r*m≤Y+b*m+r*t := by simpa only [sizeU,sizeT] using stub0
  have td : t≤2*e := dirty_vertex_bound us ts B C dirty
  have degreeBounds := full_degree_error_bounds us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC maximumB maximumC
  have hbs : b*s≤4*e := degreeBounds.2.1
  have m8 : 8*e≤m := by
    change 96*e≤m at long
    omega
  have mass : r*m≤4*Y := stub_mass_quarter e m t r s b Y hr hs he bigProduct hbs m8 td stubs
  have upper : Y≤r*m := by
    have hY := selected_cut_clean_upper xs B C U HB v nd hvx hUv cleanU symB symC nonnegB
    simpa only [sizeU] using hY
  have weighted0 := clean_internal_weighted_quadratic xs B C U HB b r nd hb0 hr0
    symB symC binB binC cleanU internalCap degrees.1
  have weighted : Y*Y≤r*k*(Y+b*Z) := by
    simpa only [sizeT,Int.pow_succ,Int.pow_zero,Int.mul_one,Int.one_mul] using weighted0
  have count : Z≤h*m := by
    have hcount := clean_column_weighted_count xs B C U HB symB nonnegB nonnegC cleanU
    simpa only [sizeU] using hcount
  have kcap : k≤3*e := by dsimp [k]; omega
  have hcap : h*c≤e := by
    have hhigh := selected_high_B_charge xs B C U v w nd hvx hwx hUv hUw
      cleanU symB symC binB binC
    simpa only [innerC] using hhigh
  have hk : 0≤k := by
    have ht0 : 0≤t := Int.natCast_nonneg ts.length
    dsimp [k]
    omega
  have hh : 0≤h := selected_size_nonneg xs HB
  exact internal_weight_one_sided e m r b c k h Y Z
    he hm hr hb0 hc hk hh long mass upper weighted count kcap hcap

theorem partition_clean_degree_product_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts,
      err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀ u∈us, deg us B u≤b) (capC : ∀ u∈us, deg us C u≤c)
    (maximumB : deg us B v=b) (maximumC : deg us C w=c)
    (hb : 1≤b) (hc : 1≤c)
    (long : 96*hammingError (us++ts) B C≤(us.length : Int))
    (bigProduct : 8*hammingError (us++ts) B C≤deg (us++ts) B v*deg (us++ts) C v) :
    (us.length : Int)*(us.length : Int)*(deg (us++ts) B v*deg (us++ts) C v)≤
      9216*hammingError (us++ts) B C*hammingError (us++ts) B C*
        hammingError (us++ts) B C*hammingError (us++ts) B C := by
  have first := partition_one_sided_dense_bound us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC maximumB maximumC hb hc long bigProduct
  have cleanSwap := clean_transpose_block us ts B C symB symC clean
  have dirtySwap : ∀ u∈ts, ∃ a∈us++ts,
      err (us++ts) C B u a≠0 ∨ err (us++ts) C B a u≠0 := by
    intro u hu
    obtain ⟨a,ha,hez⟩ := dirty u hu
    refine ⟨a,ha,?_⟩
    rw [err_transpose (us++ts) B C u a symB symC,
      err_transpose (us++ts) B C a u symB symC]
    exact hez.symm
  have eqB := clean_B_degrees_equal (us++ts) B C w v nd
    (List.mem_append_left ts hw) (List.mem_append_left ts hv) symB symC (clean w hw).1 (clean v hv).1
  have eqC := clean_B_degrees_equal (us++ts) C B w v nd
    (List.mem_append_left ts hw) (List.mem_append_left ts hv) symC symB
      (cleanSwap w hw).1 (cleanSwap v hv).1
  have longSwap : 96*hammingError (us++ts) C B≤(us.length : Int) := by
    rw [hamming_transpose (us++ts) B C symB symC]
    exact long
  have productSwap : 8*hammingError (us++ts) C B≤deg (us++ts) C w*deg (us++ts) B w := by
    rw [hamming_transpose (us++ts) B C symB symC,eqB,eqC]
    simpa only [Int.mul_comm] using bigProduct
  have second := partition_one_sided_dense_bound us ts C B w v c b nd hw hv hn
    symC symB diagC diagB binC binB cleanSwap dirtySwap capC capB maximumC maximumB hc hb
    longSwap productSwap
  rw [hamming_transpose (us++ts) B C symB symC,eqC] at second
  let e := hammingError (us++ts) B C
  let m := (us.length : Int)
  let r := deg (us++ts) B v
  let s := deg (us++ts) C v
  have he0 : 0≤e := hamming_nonneg (us++ts) B C
  have hm0 : 0≤m := Int.natCast_nonneg us.length
  have hr0 : 0≤r := isum_nonneg (us++ts) _ (fun u _ => boolean_nonneg B binB v u)
  have hs0 : 0≤s := isum_nonneg (us++ts) _ (fun u _ => boolean_nonneg C binC v u)
  have hb0 : 0≤b := by omega
  have hc0 : 0≤c := by omega
  change m*r*c≤96*e*e*b at first
  change m*s*b≤96*e*e*c at second
  have hmul := Int.mul_le_mul first second
    (Int.mul_nonneg (Int.mul_nonneg hm0 hs0) hb0)
    (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) he0) he0) hb0)
  have cleared : (m*m*(r*s))*(b*c)≤(9216*e*e*e*e)*(b*c) := by grind
  exact Int.le_of_mul_le_mul_right cleared (Int.mul_pos (by omega) (by omega))

end CliqueDenseDegree128

#print axioms CliqueDenseDegree128.high_core_stub_count
#print axioms CliqueDenseDegree128.clean_column_weighted_count
#print axioms CliqueDenseDegree128.clean_internal_weighted_quadratic
#print axioms CliqueDenseDegree128.stub_mass_quarter
#print axioms CliqueDenseDegree128.internal_weight_one_sided
#print axioms CliqueDenseDegree128.partition_one_sided_dense_bound
#print axioms CliqueDenseDegree128.partition_clean_degree_product_bound

/- END CliqueDenseDegree128.lean -/

/- BEGIN CliqueThreeQuarters128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueThreeQuarters128
open MPFClique14 CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFirstRank128 CliqueFinal128 CliquePartition128 CliqueDenseDegree128
open CliqueGraph128 CliqueWeightedInt128
variable {V : Type} [DecidableEq V]

theorem cleanAt_selector_false (xs : List V) (B C : V → V → Int) (z : V)
    (clean : CleanAt xs B C z) : dirtySelector xs B C z=false := by
  have hall : ∀ a∈xs, err xs B C z a=0 ∧ err xs B C a z=0 := by
    intro a ha
    constructor
    · unfold err; rw [clean.1 a ha]; omega
    · unfold err; rw [clean.2 a ha]; omega
  simpa [dirtySelector] using hall

theorem partition_degree_product_at_clean
    (us ts : List V) (B C : V → V → Int) (z : V)
    (nd : (us++ts).Nodup) (hz : z∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts,
      err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (long : 96*hammingError (us++ts) B C≤(us.length : Int))
    (bigProduct : 8*hammingError (us++ts) B C≤deg (us++ts) B z*deg (us++ts) C z) :
    (us.length : Int)*(us.length : Int)*(deg (us++ts) B z*deg (us++ts) C z)≤
      9216*hammingError (us++ts) B C*hammingError (us++ts) B C*
        hammingError (us++ts) B C*hammingError (us++ts) B C := by
  have hne : us≠[] := by intro h; simp [h] at hz
  obtain ⟨v,hv,w,hw,capB,capC⟩ := exists_internal_maxima us B C hne
  let b := deg us B v
  let c := deg us C w
  have hb0 : 0≤b := isum_nonneg us _ (fun u _ => boolean_nonneg B binB v u)
  have hc0 : 0≤c := isum_nonneg us _ (fun u _ => boolean_nonneg C binC w u)
  have he := (clean_positive_data (us++ts) B C z nd (List.mem_append_left ts hz) hn
    symB symC diagB diagC binB binC (clean z hz)).1
  have hzero : b*c≠0 := by
    intro zero
    have first := partition_first_rank_bound us ts B C b c nd hb0 hc0
      symB symC binB binC clean capB capC
    rw [zero] at first
    have dirtyBound := dirty_vertex_bound us ts B C dirty
    omega
  have hb : 1≤b := by
    by_cases h : b=0
    · simp [h] at hzero
    · omega
  have hc : 1≤c := by
    by_cases h : c=0
    · simp [h] at hzero
    · omega
  have eqB := clean_B_degrees_equal (us++ts) B C v z nd
    (List.mem_append_left ts hv) (List.mem_append_left ts hz) symB symC
    (clean v hv).1 (clean z hz).1
  have cleanSwap := clean_transpose_block us ts B C symB symC clean
  have eqC := clean_B_degrees_equal (us++ts) C B v z nd
    (List.mem_append_left ts hv) (List.mem_append_left ts hz) symC symB
    (cleanSwap v hv).1 (cleanSwap z hz).1
  have h := partition_clean_degree_product_bound us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC rfl rfl hb hc long
    (by rw [eqB,eqC]; exact bigProduct)
  simpa only [eqB,eqC] using h

/-- Refinement of the unrestricted theorem in the sparse-error regime.
Only the actual number of clean vertices and actual clean degree product
appear as extra conditions; all maxima, partitions, and counts are derived. -/
theorem clean_degree_product_bound
    (xs : List V) (B C : V → V → Int) (z : V)
    (nd : xs.Nodup) (hz : z∈xs) (hn : xs.length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : CleanAt xs B C z)
    (long : 96*hammingError xs B C≤((cleanVertices xs B C).length : Int))
    (bigProduct : 8*hammingError xs B C≤deg xs B z*deg xs C z) :
    ((cleanVertices xs B C).length : Int)*((cleanVertices xs B C).length : Int)*
      (deg xs B z*deg xs C z)≤
      9216*hammingError xs B C*hammingError xs B C*hammingError xs B C*hammingError xs B C := by
  have hzc : z∈cleanVertices xs B C := List.mem_filter.mpr
    ⟨hz,by simp [cleanAt_selector_false xs B C z clean]⟩
  have hp := canonical_perm xs B C
  have long' : 96*hammingError (canonicalReorder xs B C) B C≤
      ((cleanVertices xs B C).length : Int) := by
    rw [canonical_hammingError]
    exact long
  have product' : 8*hammingError (canonicalReorder xs B C) B C≤
      deg (canonicalReorder xs B C) B z*deg (canonicalReorder xs B C) C z := by
    rw [canonical_hammingError,deg_perm hp B z,deg_perm hp C z]
    exact bigProduct
  have h := partition_degree_product_at_clean (cleanVertices xs B C) (dirtyVertices xs B C)
    B C z (canonical_nodup xs B C nd) hzc
    (by change (canonicalReorder xs B C).length%4≠1; rw [canonical_length]; exact hn)
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
    long' product'
  change ((cleanVertices xs B C).length : Int)*((cleanVertices xs B C).length : Int)*
      (deg (canonicalReorder xs B C) B z*deg (canonicalReorder xs B C) C z)≤
      9216*hammingError (canonicalReorder xs B C) B C*hammingError (canonicalReorder xs B C) B C*
        hammingError (canonicalReorder xs B C) B C*hammingError (canonicalReorder xs B C) B C at h
  simpa only [canonical_hammingError,deg_perm hp B z,deg_perm hp C z] using h

theorem cube_mono (a b : Int) (ha : 0≤a) (hab : a≤b) : a*a*a≤b*b*b := by
  have hsquare := Int.mul_self_le_mul_self ha hab
  exact Int.mul_le_mul hsquare hab ha (Int.mul_nonneg (by omega) (by omega))

theorem short_quartic (n e : Int) (hn : 0≤n) (he : 1≤e) (short : n≤98*e) :
    n*n*n≤1000000*e*e*e*e := by
  have he0 : 0≤e := by omega
  have cube := cube_mono n (98*e) hn short
  have he3 := Int.mul_nonneg (Int.mul_nonneg he0 he0) he0
  have higher := Int.mul_le_mul_of_nonneg_left he he3
  have he4 := Int.mul_nonneg he3 he0
  grind

theorem long_quartic (n m e q : Int) (hn : 0≤n) (hm : 0≤m) (he : 1≤e)
    (long : 96*e≤m) (sumBound : n≤m+2*e) (product : m≤q)
    (refined : m*m*q≤9216*e*e*e*e) : n*n*n≤1000000*e*e*e*e := by
  have he0 : 0≤e := by omega
  have nbound : n≤2*m := by omega
  have cube := cube_mono n (2*m) hn nbound
  have low := Int.mul_le_mul_of_nonneg_left product (Int.mul_nonneg hm hm)
  have he4 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg he0 he0) he0) he0
  grind

/-- A conditional three-quarters exponent with no small-error assumption.
The only additional graph condition is q >= m, the common clean-degree
product being at least the actual number of clean vertices. -/
theorem clique_three_quarters
    (xs : List V) (B C : V → V → Int) (z : V)
    (nd : xs.Nodup) (hz : z∈xs) (hn : xs.length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : CleanAt xs B C z)
    (product : ((cleanVertices xs B C).length : Int)≤deg xs B z*deg xs C z) :
    (xs.length : Int)*(xs.length : Int)*(xs.length : Int)≤
      1000000*hammingError xs B C*hammingError xs B C*hammingError xs B C*hammingError xs B C := by
  let e := hammingError xs B C
  let m := ((cleanVertices xs B C).length : Int)
  let t := ((dirtyVertices xs B C).length : Int)
  let n := (xs.length : Int)
  let q := deg xs B z*deg xs C z
  have he : 1≤e := (clean_positive_data xs B C z nd hz hn symB symC diagB diagC binB binC clean).1
  have ht : t≤2*e := canonical_dirty_size xs B C
  have hlen : n=m+t := by
    have h := canonical_length xs B C
    change (cleanVertices xs B C++dirtyVertices xs B C).length=xs.length at h
    have hc := congrArg (fun a : Nat => (a : Int)) h
    simp only [List.length_append,Int.natCast_add] at hc
    exact hc.symm
  have hn0 : 0≤n := Int.natCast_nonneg xs.length
  have hm0 : 0≤m := Int.natCast_nonneg (cleanVertices xs B C).length
  by_cases long : 96*e≤m
  · have bigProduct : 8*e≤q := by change m≤q at product; omega
    have refined := clean_degree_product_bound xs B C z nd hz hn symB symC diagB diagC
      binB binC clean long bigProduct
    exact long_quartic n m e q hn0 hm0 he long (by omega) product refined
  · exact short_quartic n e hn0 he (by omega)

def graphDegree {n : Nat} (B : Adjacency n) (v : Fin n) : Nat :=
  nsum (List.finRange n) (fun u => bit (B v u))

def CleanVertex {n : Nat} (B C : Adjacency n) (v : Fin n) : Prop :=
  (∀ j, walkCount B C v j=cliqueEntry v j) ∧
  (∀ j, walkCount B C j v=cliqueEntry j v)

def cleanCount {n : Nat} (B C : Adjacency n) : Nat :=
  (cleanVertices (List.finRange n) (intAdj B) (intAdj C)).length

theorem graphDegree_cast {n : Nat} (B : Adjacency n) (v : Fin n) :
    (graphDegree B v : Int)=deg (List.finRange n) (intAdj B) v := by
  unfold graphDegree deg
  rw [nat_sum_cast]
  rfl

theorem cleanVertex_int {n : Nat} (B C : Adjacency n) (v : Fin n)
    (clean : CleanVertex B C v) : CleanAt (List.finRange n) (intAdj B) (intAdj C) v := by
  constructor
  · intro j _
    rw [← walkCount_cast,← cliqueEntry_cast,clean.1 j]
  · intro j _
    rw [← walkCount_cast,← cliqueEntry_cast,clean.2 j]

/-- The counted vertices are exactly those with correct literal rows and
columns. This establishes the meaning of the extra numerical hypothesis. -/
theorem clean_vertices_correct {n : Nat} (B C : Adjacency n) (v : Fin n) :
    v∈cleanVertices (List.finRange n) (intAdj B) (intAdj C) ↔ CleanVertex B C v := by
  constructor
  · intro hv
    have hf := List.mem_filter.mp hv
    have hd : dirtySelector (List.finRange n) (intAdj B) (intAdj C) v=false := by
      simpa using hf.2
    have hc := dirtySelector_false_clean (List.finRange n) (intAdj B) (intAdj C) v hd
    constructor
    · intro j
      have h := hc.1 j (by simp)
      rw [← walkCount_cast,← cliqueEntry_cast] at h
      omega
    · intro j
      have h := hc.2 j (by simp)
      rw [← walkCount_cast,← cliqueEntry_cast] at h
      omega
  · intro hc
    have hi := cleanVertex_int B C v hc
    exact List.mem_filter.mpr ⟨by simp,by simp [cleanAt_selector_false _ _ _ _ hi]⟩

/-- Actual Boolean-graph endpoint for the conditional three-quarters bound.
Only the common clean-degree product condition q >= m is added to the
original graph model; no rank, partition, support, or scalar oracle occurs. -/
theorem simple_undirected_three_quarters
    (n : Nat) (B C : Adjacency n) (v : Fin n) (hn : n%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=false) (diagC : ∀ i, C i i=false)
    (clean : CleanVertex B C v)
    (product : cleanCount B C≤graphDegree B v*graphDegree C v) :
    n*n*n≤1000000*orderedErrorCount B C*orderedErrorCount B C*
      orderedErrorCount B C*orderedErrorCount B C := by
  have symBI : ∀ i j, intAdj B i j=intAdj B j i := by
    intro i j
    simp only [intAdj,symB i j]
  have symCI : ∀ i j, intAdj C i j=intAdj C j i := by
    intro i j
    simp only [intAdj,symC i j]
  have diagBI : ∀ i, intAdj B i i=0 := by intro i; simp [intAdj,bit,diagB i]
  have diagCI : ∀ i, intAdj C i i=0 := by intro i; simp [intAdj,bit,diagC i]
  have productI : ((cleanVertices (List.finRange n) (intAdj B) (intAdj C)).length : Int)≤
      deg (List.finRange n) (intAdj B) v*deg (List.finRange n) (intAdj C) v := by
    have h := Int.ofNat_le.mpr product
    simpa only [cleanCount,Int.natCast_mul,graphDegree_cast] using h
  have h := clique_three_quarters (List.finRange n) (intAdj B) (intAdj C) v
    (List.nodup_finRange n) (by simp) (by simpa using hn)
    symBI symCI diagBI diagCI (intAdj_binary B) (intAdj_binary C) (cleanVertex_int B C v clean) productI
  rw [← orderedErrorCount_cast] at h
  have cast : ((n*n*n : Nat) : Int)≤((1000000*orderedErrorCount B C*orderedErrorCount B C*
      orderedErrorCount B C*orderedErrorCount B C : Nat) : Int) := by simpa using h
  exact Int.ofNat_le.mp cast

end CliqueThreeQuarters128

#print axioms CliqueThreeQuarters128.partition_degree_product_at_clean
#print axioms CliqueThreeQuarters128.clean_degree_product_bound
#print axioms CliqueThreeQuarters128.clique_three_quarters
#print axioms CliqueThreeQuarters128.clean_vertices_correct
#print axioms CliqueThreeQuarters128.simple_undirected_three_quarters

/- END CliqueThreeQuarters128.lean -/

/- BEGIN CliqueGoodSelection128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueGoodSelection128
open MPFClique14 CliqueWeightedInt128 CliqueReciprocityDirector CliqueCover128 CliqueCore128
open CliqueSupport128 CliqueHighCounts128 CliqueCompression128 CliqueWeightedCompression128
variable {V : Type} [DecidableEq V]

theorem size_nonnegative (xs : List V) (S : V → Bool) : 0 ≤ size xs S := by
  apply isum_nonneg
  intro u _
  exact mask_nonneg S u

theorem subset_mask (xs : List V) (U L : V → Bool)
    (sub : ∀ u ∈ xs, L u=true → U u=true) (u : V) (hu : u∈xs) :
    mask U u*mask L u=mask L u := by
  cases hL : L u with
  | false => simp [mask,hL]
  | true => simp [mask,hL,sub u hu hL]

/-- A principal low-column set is controlled by the actual first compression.
No matrix-rank or support-count premise is assumed. -/
theorem clean_indicator_quadratic
    (xs : List V) (B C : V → V → Int) (U L : V → Bool) (b : Int)
    (nd : xs.Nodup) (hb : 0≤b)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (binB : ∀ i j, B i j=0 ∨ B i j=1)
    (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : CleanOn xs B C U)
    (capB : ∀ u∈xs, U u=true → innerDegree xs B U u≤b)
    (sub : ∀ u∈xs, L u=true → U u=true) :
    (size xs L)^2 ≤ (size xs (fun a => !U a)+1)*
      (size xs L+b*isum xs (fun u => mask L u*innerDegree xs C U u)) := by
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  let core := xs.filter (fun a => !U a)
  let vertices := xs.filter U
  let N := compressionBool xs B C U
  let d := fun v => 1+b*innerDegree xs C U v
  have partition : ∀ a∈xs, U a=!(fun u => !U u) a := by intro a _; simp
  have decomp : ∀ u∈vertices, ∀ v∈vertices,
      (bit (N v u) : Int)+prod core B C u v=1 := by
    intro u hu v hv
    have h := filtered_complement_bool xs B C U (fun a => !U a) U u v hu hv
      partition nonnegB nonnegC clean
    cases he : compressionBool xs B C U v u <;> simpa [bit,N,he] using h
  have diag : ∀ v∈vertices, N v v=true := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact compressionBool_diagonal xs B C U v hv'.1 nonnegB nonnegC (clean v hv'.1 hv'.2).1
  have positive : ∀ v∈vertices, 0<d v := by
    intro v _
    have hp := Int.mul_nonneg hb (innerDegree_nonneg xs C U v nonnegC)
    dsimp [d]
    omega
  have support : ∀ v∈vertices, isum vertices (fun u => (bit (N v u) : Int))≤d v := by
    intro v hv
    change isum (xs.filter U) (fun u => (bit (compressionBool xs B C U v u) : Int))≤d v
    rw [filtered_column_bits xs B C U (fun a => !U a) U v hv partition nonnegB nonnegC clean]
    have hv' := List.mem_filter.mp hv
    exact compressed_column_bound_inner xs B C U U v b nd hv'.1 hv'.2 symB symC nonnegC capB
  have wn : ∀ v∈vertices, 0≤mask L v := by intro v _; exact mask_nonneg L v
  have wc : ∀ v∈vertices, mask L v≤1 := by
    intro v _
    cases hL : L v <;> simp [mask,hL]
  have h := literal_int_complement_weighted_quadratic core vertices B C N (mask L) d 1
    binB binC decomp diag (by decide) positive support wn wc
  have hY : isum vertices (mask L)=size xs L := by
    rw [isum_filter]
    apply isum_congr
    intro u hu
    exact subset_mask xs U L sub u hu
  have hD : isum vertices (fun v => mask L v*d v)=
      size xs L+b*isum xs (fun u => mask L u*innerDegree xs C U u) := by
    rw [isum_filter]
    calc
      _ = isum xs (fun u => mask L u+b*(mask L u*innerDegree xs C U u)) := by
        apply isum_congr
        intro u hu
        have hs := subset_mask xs U L sub u hu
        dsimp [d]
        grind
      _ = _ := by rw [isum_add,isum_mul_left]; rfl
  rw [hY,hD] at h
  simpa only [core,filtered_length,Int.one_mul] using h

theorem low_degree_quarter
    (xs : List V) (B C : V → V → Int) (U L : V → Bool) (e b : Int)
    (nd : xs.Nodup) (he : 1≤e) (hb : 0≤b)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (binB : ∀ i j, B i j=0 ∨ B i j=1)
    (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : CleanOn xs B C U)
    (capB : ∀ u∈xs, U u=true → innerDegree xs B U u≤b)
    (sub : ∀ u∈xs, L u=true → U u=true)
    (low : ∀ u∈xs, L u=true → 24*e*b*innerDegree xs C U u≤size xs U)
    (dirty : size xs (fun a => !U a)≤2*e)
    (long : 64*e≤size xs U) : 4*size xs L≤size xs U := by
  let l := size xs L
  let m := size xs U
  let k := size xs (fun a => !U a)+1
  let Z := isum xs (fun u => mask L u*innerDegree xs C U u)
  have hl : 0≤l := size_nonnegative xs L
  have hm : 0≤m := size_nonnegative xs U
  have hk : 0≤k := by have h := size_nonnegative xs (fun a => !U a); dsimp [k]; omega
  have he0 : 0≤e := by omega
  have hkcap : k≤3*e := by dsimp [k]; omega
  have weighted : l*l≤k*(l+b*Z) := by
    have h := clean_indicator_quadratic xs B C U L b nd hb symB symC binB binC clean capB sub
    simpa [l,k,Z,Int.pow_succ] using h
  have count : 24*e*b*Z≤m*l := by
    calc
      _ = isum xs (fun u => mask L u*(24*e*b*innerDegree xs C U u)) := by
        dsimp [Z]
        rw [← isum_mul_left]
        apply isum_congr
        intro u _
        grind
      _ ≤ isum xs (fun u => mask L u*m) := by
        apply isum_mono
        intro u hu
        cases hL : L u with
        | false => simp [mask,hL]
        | true => simpa [mask,hL,m] using low u hu hL
      _ = m*l := by rw [isum_mul_right]; dsimp [l,size]; grind
  by_cases zero : l=0
  · dsimp [l,m] at zero hm ⊢
    omega
  have hlpos : 0<l := by omega
  have w := Int.mul_le_mul_of_nonneg_left weighted (show 0≤24*e by omega)
  have z := Int.mul_le_mul_of_nonneg_left count hk
  have comb : (24*e*l)*l≤(k*(24*e+m))*l := by grind
  have first := Int.le_of_mul_le_mul_right comb hlpos
  have kc := Int.mul_le_mul_of_nonneg_right hkcap (show 0≤24*e+m by omega)
  have comb2 : (24*l)*e≤(72*e+3*m)*e := by grind
  have cancel := Int.le_of_mul_le_mul_right comb2 (show 0<e by omega)
  change 4*l≤m
  change 64*e≤m at long
  omega

def goodSelector (xs : List V) (C : V → V → Int) (U : V → Bool) (e b : Int) : V → Bool :=
  fun u => U u && decide (size xs U≤24*e*b*innerDegree xs C U u)

theorem good_subset (xs : List V) (C : V → V → Int) (U : V → Bool) (e b : Int)
    (u : V) (h : goodSelector xs C U e b u=true) : U u=true := by
  cases hU : U u <;> simp [goodSelector,hU] at h ⊢

theorem good_threshold (xs : List V) (C : V → V → Int) (U : V → Bool) (e b : Int)
    (u : V) (h : goodSelector xs C U e b u=true) :
    size xs U≤24*e*b*innerDegree xs C U u := by
  have hU := good_subset xs C U e b u h
  simpa [goodSelector,hU] using h

theorem good_half
    (xs : List V) (B C : V → V → Int) (U : V → Bool) (e b : Int)
    (nd : xs.Nodup) (he : 1≤e) (hb : 0≤b)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (binB : ∀ i j, B i j=0 ∨ B i j=1)
    (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : CleanOn xs B C U)
    (capB : ∀ u∈xs, U u=true → innerDegree xs B U u≤b)
    (dirty : size xs (fun a => !U a)≤2*e)
    (long : 64*e≤size xs U) :
    size xs U≤2*size xs (goodSelector xs C U e b) := by
  let L : V → Bool := fun u => U u && decide (24*e*b*innerDegree xs C U u<size xs U)
  have sub : ∀ u∈xs, L u=true → U u=true := by
    intro u _ h
    cases hU : U u <;> simp [L,hU] at h ⊢
  have low : ∀ u∈xs, L u=true → 24*e*b*innerDegree xs C U u≤size xs U := by
    intro u hu h
    have hU := sub u hu h
    have hh : 24*e*b*innerDegree xs C U u<size xs U := by simpa [L,hU] using h
    omega
  have quarter := low_degree_quarter xs B C U L e b nd he hb symB symC binB binC clean capB sub low dirty long
  have split : size xs U=size xs (goodSelector xs C U e b)+size xs L := by
    unfold size
    rw [← isum_add]
    apply isum_congr
    intro u _
    cases hU : U u with
    | false => simp [goodSelector,L,mask,hU]
    | true =>
      by_cases h : size xs U≤24*e*b*innerDegree xs C U u
      · have nh : ¬24*e*b*innerDegree xs C U u<size xs U := by omega
        simp [goodSelector,L,mask,hU,h,nh]
      · have hh : 24*e*b*innerDegree xs C U u<size xs U := by omega
        simp [goodSelector,L,mask,hU,h,hh]
  have hn := size_nonnegative xs U
  omega

end CliqueGoodSelection128

#print axioms CliqueGoodSelection128.clean_indicator_quadratic
#print axioms CliqueGoodSelection128.low_degree_quarter
#print axioms CliqueGoodSelection128.good_half

/- END CliqueGoodSelection128.lean -/

/- BEGIN CliqueGoodCore128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 10000

namespace CliqueGoodCore128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128 CliqueFinal128 CliqueHighCores128 CliqueTrimmed128
open CliqueGoodSelection128
variable {V : Type} [DecidableEq V]

/-- A dirty row has at most one clean product witness in each clean column. -/
theorem clean_neighbor_internal_sum (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (a : V) (ha : a ∈ xs) (hUa : U a = false)
    (nonnegB : ∀i j, 0 ≤ B i j) (nonnegC : ∀i j, 0 ≤ C i j)
    (clean : CleanOn xs B C U) :
    isum xs (fun u => mask U u*B a u*innerDegree xs C U u) ≤ size xs U := by
  have expand : isum xs (fun u => mask U u*B a u*innerDegree xs C U u) =
      isum xs (fun v => mask U v*restrictedProduct xs B C U a v) := by
    calc
      _ = isum xs (fun u => isum xs (fun v => mask U v*(mask U u*B a u*C u v))) := by
        apply isum_congr
        intro u _
        unfold innerDegree
        rw [← isum_mul_left]
        apply isum_congr
        intro v _
        grind
      _ = isum xs (fun v => isum xs (fun u => mask U v*(mask U u*B a u*C u v))) :=
        isum_swap xs xs _
      _ = _ := by
        apply isum_congr
        intro v _
        exact isum_mul_left xs (mask U v) _
  rw [expand]
  apply isum_mono
  intro v hv
  cases hU : U v with
  | false => simp [mask, hU]
  | true =>
    have hne : a ≠ v := by intro heq; subst v; simp [hUa] at hU
    have hfull := (clean v hv hU).2 a ha
    have hle := restrictedProduct_le_full xs B C U a v nonnegB nonnegC
    rw [hfull] at hle
    simpa [mask, hU, CliqueReciprocityDirector.target, hne] using hle

/-- The actual number of good B-neighbors of any dirty vertex is bounded
    by the cleared threshold and clean rectangle count. -/
theorem good_neighbor_cap (xs : List V) (B C : V → V → Int)
    (U G : V → Bool) (a : V) (K : Int)
    (ha : a ∈ xs) (hUa : U a = false) (hm : 1 ≤ size xs U) (hK : 0 ≤ K)
    (nonnegB : ∀i j, 0 ≤ B i j) (nonnegC : ∀i j, 0 ≤ C i j)
    (clean : CleanOn xs B C U)
    (sub : ∀u∈xs, G u = true → U u = true)
    (threshold : ∀u∈xs, G u = true → size xs U ≤ K*innerDegree xs C U u) :
    innerDegree xs B G a ≤ K := by
  have point : ∀u∈xs,
      size xs U*(mask G u*B a u) ≤ K*(mask U u*B a u*innerDegree xs C U u) := by
    intro u hu
    cases hG : G u with
    | false =>
      have h := Int.mul_nonneg hK (Int.mul_nonneg
        (Int.mul_nonneg (mask_nonneg U u) (nonnegB a u)) (innerDegree_nonneg xs C U u nonnegC))
      simpa [mask, hG] using h
    | true =>
      have h := Int.mul_le_mul_of_nonneg_right (threshold u hu hG) (nonnegB a u)
      have hU := sub u hu hG
      simpa [mask, hG, hU, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using h
  have hsum := isum_mono xs _ _ point
  rw [isum_mul_left, isum_mul_left] at hsum
  have row := clean_neighbor_internal_sum xs B C U a ha hUa nonnegB nonnegC clean
  have scaled := Int.mul_le_mul_of_nonneg_left row hK
  change size xs U*innerDegree xs B G a ≤ K*isum xs (fun u => mask U u*B a u*innerDegree xs C U u) at hsum
  by_cases cap : innerDegree xs B G a ≤ K
  · exact cap
  · have positive := Int.mul_pos (show 0 < size xs U by omega)
      (show 0 < innerDegree xs B G a-K by omega)
    grind

theorem restrictedProduct_le_good_degree (xs : List V) (B C : V → V → Int)
    (G : V → Bool) (a d : V) (nonnegB : ∀i j, 0 ≤ B i j)
    (binC : ∀i j, C i j = 0 ∨ C i j = 1) :
    restrictedProduct xs B C G a d ≤ innerDegree xs B G a := by
  apply isum_mono
  intro u _
  have hn := Int.mul_nonneg (mask_nonneg G u) (nonnegB a u)
  rcases binC u d with hz | ho
  · simpa [hz] using hn
  · simp [ho]

def highPairCount (xs : List V) (B C : V → V → Int) (G HB HC : V → Bool) : Int :=
  isum xs (fun u => mask G u*innerDegree xs B HB u*innerDegree xs C HC u)

theorem highPairCount_identity (xs : List V) (B C : V → V → Int)
    (G HB HC : V → Bool) (symB : ∀i j, B i j = B j i) :
    highPairCount xs B C G HB HC =
      dsum xs (fun a d => mask HB a*mask HC d*restrictedProduct xs B C G a d) := by
  have expand : ∀u, mask G u*innerDegree xs B HB u*innerDegree xs C HC u =
      isum xs (fun a => isum xs (fun d => mask HB a*mask HC d*(mask G u*B a u*C u d))) := by
    intro u
    unfold innerDegree
    rw [Int.mul_assoc, CliqueHighCounts128.isum_mul_isum, ← isum_mul_left]
    apply isum_congr
    intro a _
    rw [← isum_mul_left]
    apply isum_congr
    intro d _
    rw [symB u a]
    grind
  unfold highPairCount
  calc
    _ = isum xs (fun u => isum xs (fun a => isum xs
        (fun d => mask HB a*mask HC d*(mask G u*B a u*C u d)))) :=
      isum_congr xs _ _ (fun u _ => expand u)
    _ = isum xs (fun a => isum xs (fun u => isum xs
        (fun d => mask HB a*mask HC d*(mask G u*B a u*C u d)))) := isum_swap xs xs _
    _ = isum xs (fun a => isum xs (fun d => isum xs
        (fun u => mask HB a*mask HC d*(mask G u*B a u*C u d)))) := by
      apply isum_congr
      intro a _
      exact isum_swap xs xs _
    _ = _ := by
      apply isum_congr
      intro a _
      apply isum_congr
      intro d _
      exact isum_mul_left xs (mask HB a*mask HC d) _

theorem highPairCount_upper (xs : List V) (B C : V → V → Int)
    (G HB HC : V → Bool) (K : Int) (hK : 0 ≤ K)
    (symB : ∀i j, B i j = B j i)
    (nonnegB : ∀i j, 0 ≤ B i j) (binC : ∀i j, C i j = 0 ∨ C i j = 1)
    (cap : ∀a∈xs, HB a=true → innerDegree xs B G a ≤ K) :
    highPairCount xs B C G HB HC ≤ size xs HB*size xs HC+K*hammingError xs B C := by
  have nonnegC := boolean_nonneg C binC
  have point : ∀a∈xs, ∀d∈xs,
      mask HB a*mask HC d*restrictedProduct xs B C G a d ≤
      mask HB a*mask HC d+K*errorIndicator xs B C a d := by
    intro a ha d _
    have hn := Int.mul_nonneg hK (errorIndicator_nonneg xs B C a d)
    cases hH : HB a with
    | false => simpa [mask, hH] using hn
    | true =>
      cases hC : HC d with
      | false => simpa [mask, hC] using hn
      | true =>
        have hcap := Int.le_trans (restrictedProduct_le_good_degree xs B C G a d nonnegB binC) (cap a ha hH)
        by_cases herr : err xs B C a d = 0
        · have hfull : prod xs B C a d = CliqueReciprocityDirector.target a d := by
            unfold err at herr
            omega
          have hle := restrictedProduct_le_full xs B C G a d nonnegB nonnegC
          rw [hfull] at hle
          have ht : CliqueReciprocityDirector.target a d ≤ 1 := by
            by_cases he : a=d <;> simp [CliqueReciprocityDirector.target, he]
          simp only [mask, hH, hC, ite_true, Int.one_mul, errorIndicator, herr,
            ne_eq, not_true_eq_false, ite_false, Int.mul_zero, Int.add_zero]
          omega
        · simp only [mask, hH, hC, ite_true, Int.one_mul, errorIndicator, herr,
            ne_eq, not_false_eq_true, ite_true, Int.mul_one]
          omega
  have bound := dsum_mono xs _ _ point
  rw [dsum_add, CliqueHighCounts128.mask_product_sum, dsum_mul_left] at bound
  rw [highPairCount_identity xs B C G HB HC symB]
  exact bound

theorem degree_partition_three (xs : List V) (B : V → V → Int) (U H : V → Bool) (u : V)
    (disjoint : ∀a∈xs, U a=true → H a=false) :
    deg xs B u = innerDegree xs B U u+innerDegree xs B H u+innerDegree xs B (lowDirty U H) u := by
  unfold deg innerDegree
  rw [← isum_add, ← isum_add]
  apply isum_congr
  intro a ha
  cases hU : U a with
  | true => simp [mask, lowDirty, hU, disjoint a ha hU]
  | false => cases hH : H a <;> simp [mask, lowDirty, hU, hH]

theorem good_low_stub_bound (xs : List V) (B : V → V → Int)
    (U G H : V → Bool) (r : Int) (hr : 0 ≤ r)
    (symB : ∀i j, B i j=B j i) (nonnegB : ∀i j, 0 ≤ B i j)
    (cap : ∀a∈xs, H a=false → deg xs B a ≤ r) :
    isum xs (fun u => mask G u*innerDegree xs B (lowDirty U H) u) ≤ r*size xs (fun a => !U a) := by
  rw [← cut_sum_identity]
  have h := cut_degree_bound xs B G (lowDirty U H) r symB nonnegB (by
    intro a ha hlow
    have hlow' : U a=false ∧ H a=false := by simpa [lowDirty] using hlow
    exact cap a ha hlow'.2)
  have hsize := selected_size_mono xs (lowDirty U H) (fun a => !U a) (by
    intro a _ hlow
    have hlow' : U a=false ∧ H a=false := by simpa [lowDirty] using hlow
    simp [hlow'.1])
  exact Int.le_trans h (Int.mul_le_mul_of_nonneg_left hsize hr)

theorem high_product_scalar (r s yB yC zB zC : Int)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (hyB : 0 ≤ yB) (hyC : 0 ≤ yC)
    (hzB : 0 ≤ zB) (hzC : 0 ≤ zC)
    (lowerB : r ≤ 2*yB+2*zB) (lowerC : s ≤ 2*yC+2*zC) :
    r*s ≤ 4*yB*yC+4*s*zB+4*r*zC := by
  have hp := Int.mul_nonneg hyB hyC
  have hpB := Int.mul_nonneg hs hzB
  have hpC := Int.mul_nonneg hr hzC
  by_cases hB : r ≤ 2*zB
  · have h := Int.mul_le_mul_of_nonneg_right hB hs
    grind
  · by_cases hC : s ≤ 2*zC
    · have h := Int.mul_le_mul_of_nonneg_left hC hr
      grind
    · have h1 := Int.mul_le_mul_of_nonneg_right (show r-2*zB ≤ 2*yB by omega)
        (show 0 ≤ s-2*zC by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left (show s-2*zC ≤ 2*yC by omega)
        (show 0 ≤ 2*yB by omega)
      have hz := Int.mul_nonneg hzB hzC
      grind

theorem highPairCount_lower (xs : List V) (B C : V → V → Int)
    (U G HB HC : V → Bool) (e b c r s : Int)
    (_he : 0 ≤ e) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (nonnegB : ∀i j, 0 ≤ B i j) (nonnegC : ∀i j, 0 ≤ C i j)
    (sub : ∀u∈xs, G u=true → U u=true)
    (half : size xs U ≤ 2*size xs G) (long : 64*e ≤ size xs U)
    (dirty : size xs (fun a => !U a) ≤ 2*e)
    (disB : ∀a∈xs, U a=true → HB a=false) (disC : ∀a∈xs, U a=true → HC a=false)
    (degreeB : ∀u∈xs, U u=true → deg xs B u=r)
    (degreeC : ∀u∈xs, U u=true → deg xs C u=s)
    (innerB : ∀u∈xs, U u=true → innerDegree xs B U u ≤ b)
    (innerC : ∀u∈xs, U u=true → innerDegree xs C U u ≤ c)
    (ratioB : 2*b ≤ r) (ratioC : 2*c ≤ s)
    (capB : ∀a∈xs, HB a=false → deg xs B a ≤ r)
    (capC : ∀a∈xs, HC a=false → deg xs C a ≤ s) :
    size xs U*r*s ≤ 16*highPairCount xs B C G HB HC := by
  let zB := fun u => innerDegree xs B (lowDirty U HB) u
  let zC := fun u => innerDegree xs C (lowDirty U HC) u
  have point : ∀u∈xs, mask G u*(r*s) ≤
      4*(mask G u*innerDegree xs B HB u*innerDegree xs C HC u)+
        4*s*(mask G u*zB u)+4*r*(mask G u*zC u) := by
    intro u hu
    cases hG : G u with
    | false => simp [mask, hG]
    | true =>
      have hU := sub u hu hG
      have splitB := degree_partition_three xs B U HB u disB
      have splitC := degree_partition_three xs C U HC u disC
      rw [degreeB u hu hU] at splitB
      rw [degreeC u hu hU] at splitC
      have capBu := innerB u hu hU
      have capCu := innerC u hu hU
      have h := high_product_scalar r s (innerDegree xs B HB u) (innerDegree xs C HC u)
        (zB u) (zC u) hr hs
        (innerDegree_nonneg xs B HB u nonnegB) (innerDegree_nonneg xs C HC u nonnegC)
        (innerDegree_nonneg xs B (lowDirty U HB) u nonnegB)
        (innerDegree_nonneg xs C (lowDirty U HC) u nonnegC) (by dsimp [zB]; omega) (by dsimp [zC]; omega)
      simpa [mask, hG, Int.mul_assoc] using h
  have summed := isum_mono xs _ _ point
  rw [isum_mul_right, isum_add, isum_add, isum_mul_left, isum_mul_left, isum_mul_left] at summed
  change size xs G*(r*s) ≤ 4*highPairCount xs B C G HB HC+
    4*s*isum xs (fun u => mask G u*zB u)+4*r*isum xs (fun u => mask G u*zC u) at summed
  have stubB := good_low_stub_bound xs B U G HB r hr symB nonnegB capB
  have stubC := good_low_stub_bound xs C U G HC s hs symC nonnegC capC
  have dirtyB := Int.mul_le_mul_of_nonneg_left dirty hr
  have dirtyC := Int.mul_le_mul_of_nonneg_left dirty hs
  have sumB : isum xs (fun u => mask G u*zB u) ≤ r*(2*e) := Int.le_trans stubB dirtyB
  have sumC : isum xs (fun u => mask G u*zC u) ≤ s*(2*e) := Int.le_trans stubC dirtyC
  have scaledB := Int.mul_le_mul_of_nonneg_left sumB (show 0 ≤ 4*s by omega)
  have scaledC := Int.mul_le_mul_of_nonneg_left sumC (show 0 ≤ 4*r by omega)
  have qnonneg := Int.mul_nonneg hr hs
  have halfq := Int.mul_le_mul_of_nonneg_right half qnonneg
  have longq := Int.mul_le_mul_of_nonneg_right long qnonneg
  grind

/-- Main good-core rectangle estimate. The cardinality and threshold
    inputs specify the actual selected set; all graph counting is internal. -/
theorem good_core_product_bound (xs : List V) (B C : V → V → Int)
    (U G HB HC : V → Bool) (b c r s : Int)
    (hb : 1 ≤ b) (hc : 1 ≤ c) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : CleanOn xs B C U)
    (sub : ∀u∈xs, G u=true → U u=true)
    (half : size xs U ≤ 2*size xs G) (he : 1 ≤ hammingError xs B C)
    (long : 64*hammingError xs B C ≤ size xs U)
    (threshold : ∀u∈xs, G u=true → size xs U ≤ 24*hammingError xs B C*b*innerDegree xs C U u)
    (dirty : size xs (fun a => !U a) ≤ 2*hammingError xs B C)
    (disB : ∀a∈xs, U a=true → HB a=false) (disC : ∀a∈xs, U a=true → HC a=false)
    (degreeB : ∀u∈xs, U u=true → deg xs B u=r)
    (degreeC : ∀u∈xs, U u=true → deg xs C u=s)
    (innerB : ∀u∈xs, U u=true → innerDegree xs B U u ≤ b)
    (innerC : ∀u∈xs, U u=true → innerDegree xs C U u ≤ c)
    (ratioB : 2*b ≤ r) (ratioC : 2*c ≤ s)
    (capB : ∀a∈xs, HB a=false → deg xs B a ≤ r)
    (capC : ∀a∈xs, HC a=false → deg xs C a ≤ s)
    (supportB : size xs HB*c ≤ hammingError xs B C)
    (supportC : size xs HC*b ≤ hammingError xs B C) :
    size xs U*r*s ≤ 400*hammingError xs B C*hammingError xs B C*b := by
  let e := hammingError xs B C
  have enonneg : 0 ≤ e := by omega
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have hK : 0 ≤ 24*e*b := Int.mul_nonneg (by omega) (by omega)
  have capGood : ∀a∈xs, HB a=true → innerDegree xs B G a ≤ 24*e*b := by
    intro a ha hH
    have hUa : U a=false := by
      cases hU : U a with
      | false => rfl
      | true => have hf := disB a ha hU; simp [hH] at hf
    exact good_neighbor_cap xs B C U G a (24*e*b) ha hUa (by omega) hK
      nonnegB nonnegC clean sub threshold
  have upper := highPairCount_upper xs B C G HB HC (24*e*b) hK symB nonnegB binC capGood
  have lower := highPairCount_lower xs B C U G HB HC e b c r s enonneg hr hs
    symB symC nonnegB nonnegC sub half long dirty disB disC degreeB degreeC innerB innerC
    ratioB ratioC capB capC
  have hB0 := size_nonneg xs HB
  have hC0 := size_nonneg xs HC
  have hBe : size xs HB ≤ e := by
    have h := Int.mul_le_mul_of_nonneg_left hc hB0
    change size xs HB*c ≤ e at supportB
    omega
  have hCe : size xs HC ≤ e := by
    have h := Int.mul_le_mul_of_nonneg_left hb hC0
    change size xs HC*b ≤ e at supportC
    omega
  have hprod1 := Int.mul_le_mul_of_nonneg_right hBe hC0
  have hprod2 := Int.mul_le_mul_of_nonneg_left hCe enonneg
  have hprod3 := Int.mul_le_mul_of_nonneg_left hb (Int.mul_nonneg enonneg enonneg)
  change size xs U*r*s ≤ 400*e*e*b
  grind

/-- Full literal graph bridge used by the unrestricted seven-tenths
    theorem. The good set, its cardinality, all support charges and both
    high-core counts are constructed internally. -/
theorem partition_good_core_product
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃a∈us++ts, err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀u∈us, deg us B u≤b) (capC : ∀u∈us, deg us C u≤c)
    (maxB : deg us B v=b) (maxC : deg us C w=c)
    (hb : 1≤b) (hc : 1≤c)
    (ratioB : 2*b≤deg (us++ts) B v) (ratioC : 2*c≤deg (us++ts) C v)
    (long : 64*hammingError (us++ts) B C≤(us.length : Int)) :
    (us.length : Int)*deg (us++ts) B v*deg (us++ts) C v ≤
      400*hammingError (us++ts) B C*hammingError (us++ts) B C*b := by
  let xs := us++ts
  let U := cleanSelector us
  let HB := highSet xs B v
  let HC := highSet xs C v
  let e := hammingError xs B C
  let G := goodSelector xs C U e b
  have hvx : v∈xs := List.mem_append_left ts hv
  have hUv : U v=true := by simp [U, cleanSelector, hv]
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have positive := clean_positive_data xs B C v nd hvx hn symB symC diagB diagC binB binC (clean v hv)
  have he : 1≤e := positive.1
  have hr : 0≤deg xs B v := by have h := positive.2.1; omega
  have hs : 0≤deg xs C v := by have h := positive.2.2; omega
  have degrees := clean_degrees_at_reference xs B C U v nd hvx hUv symB symC cleanU
  have disB : ∀a∈xs, U a=true → HB a=false := by
    intro a ha hU
    simp [HB, highSet, degrees.1 a ha hU]
  have disC : ∀a∈xs, U a=true → HC a=false := by
    intro a ha hU
    simp [HC, highSet, degrees.2 a ha hU]
  have innerB : ∀u∈xs, U u=true → innerDegree xs B U u≤b := by
    intro u _ hU
    have hu : u∈us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts B u nd]
    exact capB u hu
  have innerC : ∀u∈xs, U u=true → innerDegree xs C U u≤c := by
    intro u _ hU
    have hu : u∈us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts C u nd]
    exact capC u hu
  have usize : size xs U=(us.length : Int) := CliqueFirstRank128.clean_selector_size us ts nd
  have tsize : size xs (fun a => !U a)=(ts.length : Int) := CliqueFirstRank128.complement_selector_size us ts nd
  have dirtySize : size xs (fun a => !U a)≤2*e := by
    rw [tsize]
    exact dirty_vertex_bound us ts B C dirty
  have longSize : 64*e≤size xs U := by rw [usize]; exact long
  have half := good_half xs B C U e b nd he (by omega) symB symC binB binC cleanU innerB dirtySize longSize
  have supports := partition_high_support_charges us ts B C v w nd hv hw clean symB symC binB binC
  rw [maxB, maxC] at supports
  have result := good_core_product_bound xs B C U G HB HC b c (deg xs B v) (deg xs C v)
    hb hc hr hs symB symC binB binC cleanU
    (fun u _ hG => good_subset xs C U e b u hG) half he longSize
    (fun u _ hG => good_threshold xs C U e b u hG) dirtySize disB disC
    degrees.1 degrees.2 innerB innerC ratioB ratioC
    (fun a _ hH => high_false_degree xs B v a hH)
    (fun a _ hH => high_false_degree xs C v a hH) supports.1 supports.2
  rw [usize] at result
  exact result

end CliqueGoodCore128

#print axioms CliqueGoodCore128.clean_neighbor_internal_sum
#print axioms CliqueGoodCore128.good_neighbor_cap
#print axioms CliqueGoodCore128.highPairCount_upper
#print axioms CliqueGoodCore128.highPairCount_lower
#print axioms CliqueGoodCore128.good_core_product_bound
#print axioms CliqueGoodCore128.partition_good_core_product

/- END CliqueGoodCore128.lean -/

/- BEGIN CliqueSevenTenthsScalar128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueSevenTenthsScalar128

theorem power_le (a b : Int) (k : Nat) (ha : 0≤a) (hab : a≤b) : a^k≤b^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ,Int.pow_succ]
    exact Int.mul_le_mul ih hab ha (Int.pow_nonneg (by omega))

theorem fourth_from_global (e m : Int) (_he : 0≤e)
    (global : m*m≤10000*e*e*e) : m^4≤100000000*e^6 := by
  have square := Int.mul_self_le_mul_self
    (show (0:Int)≤m*m from by have h := Int.sq_nonneg m; grind) global
  grind

theorem cube_plus_global (e m A : Int) (he : 0≤e) (hm : 0≤m) (hA : 0≤A)
    (cube : m^3≤A*e^4) (global : m*m≤10000*e*e*e) :
    m^7≤(A*100000000)*e^10 := by
  have fourth := fourth_from_global e m he global
  have product := Int.mul_le_mul cube fourth (Int.pow_nonneg hm)
    (Int.mul_nonneg hA (Int.pow_nonneg he))
  grind

theorem internal_square_first (e m b c : Int) (hm : 0≤m) (hb : 0≤b) (hbc : b≤c)
    (first : m*b*c≤2592*e^2) : m*b^2≤2592*e^2 := by
  have h := Int.mul_le_mul_of_nonneg_left hbc (Int.mul_nonneg hm hb)
  grind

theorem weighted_alternative (e m b c : Int) (hm : 1≤m) (hb : 1≤b) (hc : 1≤c)
    (trace : m*m*(b*b*c)≤1296*e*e*b*m+1728*e*e*e*c) :
    m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3 := by
  by_cases first : m*b*c≤2592*e^2
  · exact Or.inl first
  · by_cases second : m^2*b^2≤3456*e^3
    · exact Or.inr second
    · have hfirst := Int.mul_lt_mul_of_pos_right (show 2592*e^2<m*b*c by omega)
        (Int.mul_pos (show 0<m by omega) (show 0<b by omega))
      have hsecond := Int.mul_lt_mul_of_pos_right (show 3456*e^3<m^2*b^2 by omega)
        (show 0<c by omega)
      exfalso
      grind

theorem good_mass (e m r s b : Int) (he : 0≤e) (hm : 0≤m) (hr : 0≤r) (_hs : 0≤s)
    (degreeR : m≤5*e*r) (degreeS : m≤5*e*s)
    (count : m*r*s≤400*e^2*b) : m^3≤10000*e^4*b := by
  have bounds := Int.mul_le_mul degreeR degreeS hm
    (Int.mul_nonneg (Int.mul_nonneg (by decide) he) hr)
  have mscale := Int.mul_le_mul_of_nonneg_right bounds hm
  have cscale := Int.mul_le_mul_of_nonneg_left count
    (show 0≤25*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he))
  grind

theorem good_first (e m b c : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b) (hbc : b≤c)
    (mass : m^3≤10000*e^4*b) (first : m*b*c≤2592*e^2) :
    m^7≤259200000000*e^10 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have square := Int.mul_self_le_mul_self (Int.pow_nonneg hm0) mass
  have multiplied := Int.mul_le_mul_of_nonneg_right square hm0
  have p := internal_square_first e m b c hm0 hb0 hbc first
  have scaled := Int.mul_le_mul_of_nonneg_left p
    (show 0≤100000000*e^8 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  grind

theorem good_second (e m b : Int) (he : 1≤e) (hm : e≤m)
    (mass : m^3≤10000*e^4*b) (second : m^2*b^2≤3456*e^3) :
    m^7≤345600000000*e^10 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have square := Int.mul_self_le_mul_self (Int.pow_nonneg hm0) mass
  have multiplied := Int.mul_le_mul_of_nonneg_right square (Int.pow_nonneg hm0 : 0≤m^2)
  have scaled := Int.mul_le_mul_of_nonneg_left second
    (show 0≤100000000*e^8 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have eighth : m^8≤345600000000*e^11 := by grind
  have lower := Int.mul_le_mul_of_nonneg_right hm (Int.pow_nonneg hm0 : 0≤m^7)
  have cleared : (m^7)*e≤(345600000000*e^10)*e := by grind
  exact Int.le_of_mul_le_mul_right cleared (by omega)

theorem bad_b_first (e m b c : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b) (hbc : b≤c)
    (smallDegree : m≤10*e*b) (first : m*b*c≤2592*e^2)
    (global : m*m≤10000*e*e*e) : m^7≤25920000000000*e^10 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have square := Int.mul_self_le_mul_self hm0 smallDegree
  have multiplied := Int.mul_le_mul_of_nonneg_right square hm0
  have p := internal_square_first e m b c hm0 hb0 hbc first
  have scaled := Int.mul_le_mul_of_nonneg_left p
    (show 0≤100*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have cube : m^3≤259200*e^4 := by grind
  have h := cube_plus_global e m 259200 he0 hm0 (by decide) cube global
  simpa using h

theorem bad_b_second (e m b : Int) (he : 1≤e) (hm : 1≤m)
    (smallDegree : m≤10*e*b) (second : m^2*b^2≤3456*e^3) :
    m^7≤119439360000*e^10 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have square := Int.mul_self_le_mul_self hm0 smallDegree
  have multiplied := Int.mul_le_mul_of_nonneg_right square (Int.pow_nonneg hm0 : 0≤m^2)
  have scaled := Int.mul_le_mul_of_nonneg_left second
    (show 0≤100*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have fourth : m^4≤345600*e^5 := by grind
  have squared := Int.mul_self_le_mul_self (Int.pow_nonneg hm0) fourth
  have lower := Int.mul_le_mul_of_nonneg_right hm (Int.pow_nonneg hm0 : 0≤m^7)
  grind

theorem bad_c_weight_cap (e m b c : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b)
    (smallDegree : m≤10*e*c)
    (alternative : m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3) :
    m^2*b≤25920*e^3 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  rcases alternative with first | second
  · have lower := Int.mul_le_mul_of_nonneg_left smallDegree (Int.mul_nonneg hm0 hb0)
    have scaled := Int.mul_le_mul_of_nonneg_left first (show 0≤10*e by omega)
    grind
  · have lower := Int.mul_le_mul_of_nonneg_left hb
      (Int.mul_nonneg (Int.pow_nonneg hm0 : 0≤m^2) hb0)
    have he3 := Int.pow_nonneg he0 (m:=3)
    grind

theorem bad_c_mass (e m r b c : Int) (he : 1≤e) (hm : 1≤m) (hr : 0≤r)
    (degreeR : m≤5*e*r) (smallDegree : m≤10*e*c)
    (oneSided : m*r*c≤96*e^2*b) : m^3≤4800*e^4*b := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have pair := Int.mul_le_mul degreeR smallDegree hm0
    (Int.mul_nonneg (Int.mul_nonneg (by decide) he0) hr)
  have multiplied := Int.mul_le_mul_of_nonneg_right pair hm0
  have scaled := Int.mul_le_mul_of_nonneg_left oneSided
    (show 0≤50*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  grind

theorem bad_c_finish (e m b : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b)
    (mass : m^3≤4800*e^4*b) (cap : m^2*b≤25920*e^3)
    (global : m*m≤10000*e*e*e) : m^7≤1244160000000*e^10 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have paired := Int.mul_le_mul mass cap
    (Int.mul_nonneg (Int.pow_nonneg hm0 : 0≤m^2) hb0)
    (Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg he0 : 0≤e^4)) hb0)
  have cleared : m^5*b≤(124416000*e^7)*b := by grind
  have fifth := Int.le_of_mul_le_mul_right cleared (show 0<b by omega)
  have final := Int.mul_le_mul fifth global
    (Int.mul_nonneg hm0 hm0)
    (Int.mul_nonneg (by decide) (Int.pow_nonneg he0 : 0≤e^7))
  grind

theorem seven_tenths_transfer (e m t n : Int)
    (he : 1≤e) (hm : 96*e≤m) (ht : t≤2*e) (hn : n=m+t) (hn0 : 0≤n)
    (bound : m^7≤25920000000000*e^10) : n^7≤100^7*e^10 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have five : 5*n≤6*m := by omega
  have power := power_le (5*n) (6*m) 7 (by omega) five
  have scaled := Int.mul_le_mul_of_nonneg_left bound (show (0:Int)≤6^7 by decide)
  have e10 := Int.pow_nonneg he0 (m:=10)
  have cleared : (5^7)*n^7≤(5^7)*(100^7*e^10) := by grind
  exact Int.le_of_mul_le_mul_left cleared (by decide)

theorem seven_tenths_short (e n : Int) (he : 1≤e) (hn : 0≤n) (bound : n≤98*e) :
    n^7≤100^7*e^10 := by
  have he0 : 0≤e := by omega
  have first := power_le n (100*e) 7 hn (by omega)
  have higher := power_le 1 e 3 (by decide) he
  have scaled := Int.mul_le_mul_of_nonneg_left higher
    (Int.mul_nonneg (show (0:Int)≤100^7 by decide) (Int.pow_nonneg he0 : 0≤e^7))
  grind

end CliqueSevenTenthsScalar128

#print axioms CliqueSevenTenthsScalar128.weighted_alternative
#print axioms CliqueSevenTenthsScalar128.good_first
#print axioms CliqueSevenTenthsScalar128.good_second
#print axioms CliqueSevenTenthsScalar128.bad_b_first
#print axioms CliqueSevenTenthsScalar128.bad_b_second
#print axioms CliqueSevenTenthsScalar128.bad_c_finish
#print axioms CliqueSevenTenthsScalar128.seven_tenths_transfer

/- END CliqueSevenTenthsScalar128.lean -/

/- BEGIN CliqueSevenTenthsBridge128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 12000000

namespace CliqueSevenTenthsBridge128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueHighCounts128 CliqueCompression128 CliqueWeightedCompression128
open CliqueFirstRank128 CliqueFinal128 CliqueHighCores128 CliqueLargeClosure128
open CliqueDenseDegree128 CliqueSevenTenthsScalar128
variable {V : Type} [DecidableEq V]

theorem compressed_alternative (e m b c s k h : Int)
    (he : 1≤e) (hm : 1≤m) (hb : 1≤b) (hc : 1≤c) (hs : 0≤s) (hh : 0≤h)
    (compressed : m*m≤144*k*((1+2*h)*m+e*s))
    (kcap : b*k≤3*e) (hcap : c*(1+2*h)≤3*e) (scap : b*s≤4*e) :
    m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have hc0 : 0≤c := by omega
  have first := Int.mul_le_mul kcap hcap
    (Int.mul_nonneg hc0 (by omega)) (show 0≤3*e by omega)
  have second := Int.mul_le_mul kcap scap (Int.mul_nonneg hb0 hs) (show 0≤3*e by omega)
  have fs := Int.mul_le_mul_of_nonneg_right first
    (Int.mul_nonneg (Int.mul_nonneg (show (0:Int)≤144 by decide) hb0) hm0)
  have ss := Int.mul_le_mul_of_nonneg_right second
    (Int.mul_nonneg (Int.mul_nonneg (show (0:Int)≤144 by decide) he0) hc0)
  have cs := Int.mul_le_mul_of_nonneg_right compressed
    (Int.mul_nonneg (Int.mul_nonneg hb0 hb0) hc0)
  have trace : m*m*(b*b*c)≤1296*e*e*b*m+1728*e*e*e*c := by grind
  exact weighted_alternative e m b c hm hb hc trace

theorem cover_weighted_alternative
    (e m r s b c k h X Y wd : Int)
    (he : 1≤e) (hm : 1≤m) (hr : 1≤r) (hb : 1≤b) (hc : 1≤c)
    (hs : 0≤s) (hk : 0≤k) (hh : 0≤h) (hX : 0≤X)
    (hY : Y≤r*m) (hw : wd≤2*m)
    (large : 2*(e+1+r*s)<m) (short : 12*e≤m)
    (cover : r*m*m≤(m+wd)*X+r*m*(e+1+r*s)) (loss : X-Y≤r*e)
    (weighted : Y*Y≤r*k*(Y+r*(h*wd+e*s)))
    (kcap : b*k≤3*e) (hcap : c*(1+2*h)≤3*e) (scap : b*s≤4*e) :
    m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3 := by
  have mass := cover_to_one_sided_mass e m r s X Y wd hr hm hX hw large short cover loss
  have compressed := weighted_mass_to_compressed_bound e m r s k h Y wd
    (by omega) hr hk hh mass hY hw weighted
  exact compressed_alternative e m b c s k h he hm hb hc hs hh compressed kcap hcap scap

theorem stub_mass_quarter_direct (e m t r b Y : Int) (hr : 0≤r) (he : 1≤e)
    (half : 2*b≤r) (long : 8*e≤m) (dirty : t≤2*e)
    (stubs : r*m≤Y+b*m+r*t) : r*m≤4*Y := by
  have hm : 0≤m := by omega
  have halfM := Int.mul_le_mul_of_nonneg_right half hm
  have rt := Int.mul_le_mul_of_nonneg_left dirty hr
  have rm := Int.mul_le_mul_of_nonneg_left long hr
  grind

theorem partition_large_weighted_alternative
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (binB : ∀ a d, B a d = 0 ∨ B a d = 1)
    (binC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c)
    (hb : 1 ≤ b) (hbc : b ≤ c)
    (hlarge : 2*(hammingError (us ++ ts) B C+1+
      deg (us ++ ts) B v*deg (us ++ ts) C v) < (us.length : Int))
    (hshort : 12*hammingError (us ++ ts) B C < (us.length : Int)) :
    (us.length : Int)*b*c≤2592*(hammingError (us++ts) B C)^2 ∨
      (us.length : Int)^2*b^2≤3456*(hammingError (us++ts) B C)^3 := by
  let xs := us ++ ts
  let U := cleanSelector us
  let r := deg xs B v
  let s := deg xs C v
  let e := hammingError xs B C
  let m := (us.length : Int)
  let H := highUnion xs B C v
  let HB := highSet xs B v
  let W := fun a => !H a
  let k := size xs H+1
  let h := size xs HB
  let wd := size xs W
  let X := cut xs B U H
  let Y := cut xs B U HB
  let Z := isum xs (fun a => mask U a*innerDegree xs B HB a*innerDegree xs C W a)
  have hvx : v ∈ xs := List.mem_append_left ts hv
  have hwx : w ∈ xs := List.mem_append_left ts hw
  have hUv : U v = true := by simp [U,cleanSelector,hv]
  have hUw : U w = true := by simp [U,cleanSelector,hw]
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have positive := clean_positive_data xs B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1 ≤ e := positive.1
  have hr : 1 ≤ r := positive.2.1
  have hs : 1 ≤ s := positive.2.2
  have hr0 : 0 ≤ r := by omega
  have hs0 : 0 ≤ s := by omega
  have hm : 1 ≤ m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hc : 1 ≤ c := by omega
  have sizeU : size xs U = m := CliqueFinal128.size_clean_partition us ts nd
  have innerB : innerDegree xs B U v = b := by
    change innerDegree (us ++ ts) B (cleanSelector us) v=b
    rw [innerDegree_partition us ts B v nd,maximumB]
  have innerC : innerDegree xs C U w = c := by
    change innerDegree (us ++ ts) C (cleanSelector us) w=c
    rw [innerDegree_partition us ts C w nd,maximumC]
  have degreeBounds := full_degree_error_bounds us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC maximumB maximumC
  have hp : b*c ≤ e := degreeBounds.1
  have hbs : b*s ≤ 4*e := degreeBounds.2.1
  have highCaps := selected_high_core_caps xs B C U v w nd hvx hwx hUv hUw
    cleanU symB symC binB binC
    (by rw [innerB]; exact hb)
    (by rw [innerB,innerC]; exact hbc)
    (by rw [innerB,innerC]; exact hp)
  have hk : b*k ≤ 3*e := by
    simpa only [innerB] using highCaps.1
  have hh : c*(1+2*h) ≤ 3*e := by
    simpa only [innerC] using highCaps.2
  have hH0 : 0 ≤ size xs H := selected_size_nonneg xs H
  have hk0 : 0 ≤ k := by dsimp [k]; omega
  have hh0 : 0 ≤ h := selected_size_nonneg xs HB
  have hX0 : 0 ≤ X := selected_cut_nonneg xs B U H nonnegB
  have hY : Y ≤ r*m := by
    have hy := selected_cut_clean_upper xs B C U HB v nd hvx hUv cleanU symB symC nonnegB
    simpa only [sizeU] using hy
  have loss : X-Y ≤ r*e := selected_high_core_loss xs B C U v nd hvx hUv
    cleanU symB symC binB binC (by rw [innerB]; exact hb)
  have td := dirty_vertex_bound us ts B C dirty
  have lengthEq : (xs.length : Int)=m+(ts.length : Int) := by
    simp only [xs,List.length_append,Int.natCast_add]
    rfl
  have complementEq : size xs H+wd=(xs.length : Int) := size_complement xs H
  have wdBound : wd ≤ 2*m := by
    change (ts.length : Int) ≤ 2*e at td
    change 12*e < m at hshort
    omega
  have capBW : ∀ a ∈ xs, W a=true → deg xs B a≤r := by
    intro a _ ha
    exact (high_complement_degree_caps xs B C v a ha).1
  have capCW : ∀ a ∈ xs, W a=true → deg xs C a≤s := by
    intro a _ ha
    exact (high_complement_degree_caps xs B C v a ha).2
  have cleanDegrees := clean_degrees_at_reference xs B C U v nd hvx hUv symB symC cleanU
  have cover : r*m*m ≤ (m+wd)*X+r*m*(e+1+r*s) := by
    have cover0 := clean_union_incidence_lower_full xs B C U H r s hr0 nd
      symB symC binB binC cleanU cleanDegrees.1 cleanDegrees.2 capBW
    simpa only [sizeU] using cover0
  have weighted0 := clean_core_incidence_weighted_quadratic xs B C U H HB W r nd
    symB symC binB binC (by intro a _; rfl) cleanU hr0 capBW cleanDegrees.1
  have sumY : isum xs (fun a => mask U a*innerDegree xs B HB a)=Y :=
    (cut_sum_identity xs B U HB).symm
  rw [sumY] at weighted0
  have weighted1 : Y*Y ≤ r*k*(Y+r*Z) := by
    simpa only [Int.pow_succ,Int.pow_zero,Int.mul_one,Int.one_mul] using weighted0
  have count : Z ≤ h*wd+s*e := high_core_weighted_count xs B C U HB W s hs0
    symB symC binB nonnegC capCW
  have weighted : Y*Y ≤ r*k*(Y+r*(h*wd+e*s)) := by
    have hscale := Int.mul_le_mul_of_nonneg_left count hr0
    have hinner := Int.add_le_add_left hscale Y
    have houter := Int.mul_le_mul_of_nonneg_left hinner (Int.mul_nonneg hr0 hk0)
    grind
  exact cover_weighted_alternative e m r s b c k h X Y wd
    he hm hr hb hc hs0 hk0 hh0 hX0 hY wdBound hlarge (Int.le_of_lt hshort)
    cover loss weighted hk hh hbs

theorem partition_one_sided_half_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts,
      err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀ u∈us, deg us B u≤b) (_capC : ∀ u∈us, deg us C u≤c)
    (_maximumB : deg us B v=b) (maximumC : deg us C w=c)
    (hb : 1≤b) (hc : 1≤c)
    (long : 96*hammingError (us++ts) B C≤(us.length : Int))
    (half : 2*b≤deg (us++ts) B v) :
    (us.length : Int)*deg (us++ts) B v*c≤
      96*hammingError (us++ts) B C*hammingError (us++ts) B C*b := by
  let xs := us++ts
  let U := cleanSelector us
  let HB := highSet xs B v
  let r := deg xs B v
  let e := hammingError xs B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let k := t+1
  let h := size xs HB
  let Y := cut xs B U HB
  let Z := isum xs (fun u => mask U u*innerDegree xs B HB u*innerDegree xs C U u)
  have hvx : v∈xs := List.mem_append_left ts hv
  have hwx : w∈xs := List.mem_append_left ts hw
  have hUv : U v=true := by simp [U,cleanSelector,hv]
  have hUw : U w=true := by simp [U,cleanSelector,hw]
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have positive := clean_positive_data xs B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1≤e := positive.1
  have hr : 1≤r := positive.2.1
  have hm : 1≤m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hb0 : 0≤b := by omega
  have hr0 : 0≤r := by omega
  have sizeU : size xs U=m := CliqueFinal128.size_clean_partition us ts nd
  have sizeT : size xs (fun a => !U a)=t := complement_selector_size us ts nd
  have innerC : innerDegree xs C U w=c := by
    change innerDegree (us++ts) C (cleanSelector us) w=c
    rw [innerDegree_partition us ts C w nd,maximumC]
  have degrees := clean_degrees_at_reference xs B C U v nd hvx hUv symB symC cleanU
  have internalCap : ∀ u∈xs, U u=true → innerDegree xs B U u≤b := by
    intro u _ hU
    have hu : u∈us := by simpa [U,cleanSelector] using hU
    change innerDegree (us++ts) B (cleanSelector us) u≤b
    rw [innerDegree_partition us ts B u nd]
    exact capB u hu
  have stub0 := high_core_stub_count xs B U HB r b hr0 hb0 symB nonnegB degrees.1
    internalCap (fun a _ ha => high_false_degree xs B v a ha)
  have stubs : r*m≤Y+b*m+r*t := by simpa only [sizeU,sizeT] using stub0
  have td : t≤2*e := dirty_vertex_bound us ts B C dirty
  have m8 : 8*e≤m := by
    change 96*e≤m at long
    omega
  have mass : r*m≤4*Y := stub_mass_quarter_direct e m t r b Y hr0 he half m8 td stubs
  have upper : Y≤r*m := by
    have hY := selected_cut_clean_upper xs B C U HB v nd hvx hUv cleanU symB symC nonnegB
    simpa only [sizeU] using hY
  have weighted0 := clean_internal_weighted_quadratic xs B C U HB b r nd hb0 hr0
    symB symC binB binC cleanU internalCap degrees.1
  have weighted : Y*Y≤r*k*(Y+b*Z) := by
    simpa only [sizeT,Int.pow_succ,Int.pow_zero,Int.mul_one,Int.one_mul] using weighted0
  have count : Z≤h*m := by
    have hcount := clean_column_weighted_count xs B C U HB symB nonnegB nonnegC cleanU
    simpa only [sizeU] using hcount
  have kcap : k≤3*e := by dsimp [k]; omega
  have hcap : h*c≤e := by
    have hhigh := selected_high_B_charge xs B C U v w nd hvx hwx hUv hUw
      cleanU symB symC binB binC
    simpa only [innerC] using hhigh
  have hk : 0≤k := by
    have ht0 : 0≤t := Int.natCast_nonneg ts.length
    dsimp [k]
    omega
  have hh : 0≤h := selected_size_nonneg xs HB
  exact internal_weight_one_sided e m r b c k h Y Z
    he hm hr hb0 hc hk hh long mass upper weighted count kcap hcap

end CliqueSevenTenthsBridge128

#print axioms CliqueSevenTenthsBridge128.partition_large_weighted_alternative
#print axioms CliqueSevenTenthsBridge128.partition_one_sided_half_bound

/- END CliqueSevenTenthsBridge128.lean -/

/- BEGIN CliqueSevenTenths128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 16000000

namespace CliqueSevenTenths128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFinal128 CliqueComplete128 CliqueCleanDegree128
open CliqueDenseDegree128 CliqueGoodCore128 CliqueSevenTenthsScalar128 CliqueSevenTenthsBridge128
variable {V : Type} [DecidableEq V]

/-- Positive oriented branch of the unrestricted seven-tenths theorem.
All graph inequalities, good-set counts, and numerical alternatives are
derived from the literal graph hypotheses inside this theorem. -/
theorem partition_oriented_seventh_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts, err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀ u∈us, deg us B u≤b) (capC : ∀ u∈us, deg us C u≤c)
    (maxB : deg us B v=b) (maxC : deg us C w=c)
    (hb : 1≤b) (hbc : b≤c) :
    ((us++ts).length : Int)^7≤100^7*(hammingError (us++ts) B C)^10 := by
  let e := hammingError (us++ts) B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let n := ((us++ts).length : Int)
  let r := deg (us++ts) B v
  let s := deg (us++ts) C v
  let q := r*s
  have hvx : v∈us++ts := List.mem_append_left ts hv
  have positive := clean_positive_data (us++ts) B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1≤e := positive.1
  have hr : 1≤r := positive.2.1
  have hs : 1≤s := positive.2.2
  have he0 : 0≤e := by omega
  have hr0 : 0≤r := by omega
  have hs0 : 0≤s := by omega
  have hc : 1≤c := by omega
  have hm : 1≤m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hm0 : 0≤m := by omega
  have ht0 : 0≤t := Int.natCast_nonneg ts.length
  have hn0 : 0≤n := Int.natCast_nonneg (us++ts).length
  have lengthEq : n=m+t := by simp only [n,m,t,List.length_append,Int.natCast_add]
  have dirtySize : t≤2*e := dirty_vertex_bound us ts B C dirty
  have mlen : m≤n := by omega
  have old := clique_hamming_cubic (us++ts) B C nd hn symB symC diagB diagC binB binC
  have lowerSquare := Int.mul_self_le_mul_self hm0 mlen
  have global : m*m≤10000*e*e*e := by
    change n*n≤10000*e*e*e at old
    exact Int.le_trans lowerSquare old
  have degrees := clique_clean_degree_bounds (us++ts) B C v nd hvx hn
    symB symC diagB diagC binB binC (clean v hv)
  have degreeR : m≤5*e*r := Int.le_trans mlen degrees.1
  have degreeS : m≤5*e*s := Int.le_trans mlen degrees.2
  have e10 : 0≤e^10 := Int.pow_nonneg he0
  by_cases long : 96*e≤m
  · have me : e≤m := by omega
    have bound : m^7≤25920000000000*e^10 := by
      by_cases small : m≤2*(e+1+q)
      · have qlarge : 8*e≤q := by omega
        have qm : m≤4*q := by omega
        have refined0 := partition_clean_degree_product_bound us ts B C v w b c nd hv hw hn
          symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc long qlarge
        have refined : m*m*q≤9216*e^4 := by
          change m*m*q≤9216*e*e*e*e at refined0
          grind
        have scaled := Int.mul_le_mul_of_nonneg_left qm (Int.mul_nonneg hm0 hm0)
        have cube : m^3≤36864*e^4 := by grind
        have h := cube_plus_global e m 36864 he0 hm0 (by decide) cube global
        grind
      · have large : 2*(e+1+r*s)<m := by change ¬m≤2*(e+1+r*s) at small; omega
        have short : 12*e<m := by omega
        have alternative := partition_large_weighted_alternative us ts B C v w b c
          nd hv hw hn symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hbc large short
        change m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3 at alternative
        by_cases ratioB : 2*b≤r
        · by_cases ratioC : 2*c≤s
          · have long64 : 64*e≤m := by omega
            have count0 := partition_good_core_product us ts B C v w b c nd hv hw hn
              symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc ratioB ratioC long64
            have count : m*r*s≤400*e^2*b := by
              change m*r*s≤400*e*e*b at count0
              grind
            have mass := good_mass e m r s b he0 hm0 hr0 hs0 degreeR degreeS count
            rcases alternative with first | second
            · have h := good_first e m b c he hm hb hbc mass first
              grind
            · have h := good_second e m b he me mass second
              grind
          · have halfC : s≤2*c := by omega
            have scaled := Int.mul_le_mul_of_nonneg_left halfC (show 0≤5*e by omega)
            have smallDegree : m≤10*e*c := by grind
            have one0 := partition_one_sided_half_bound us ts B C v w b c nd hv hw hn
              symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc long ratioB
            have one : m*r*c≤96*e^2*b := by
              change m*r*c≤96*e*e*b at one0
              grind
            have cap := bad_c_weight_cap e m b c he hm hb smallDegree alternative
            have mass := bad_c_mass e m r b c he hm hr0 degreeR smallDegree one
            have h := bad_c_finish e m b he hm hb mass cap global
            grind
        · have halfB : r≤2*b := by omega
          have scaled := Int.mul_le_mul_of_nonneg_left halfB (show 0≤5*e by omega)
          have smallDegree : m≤10*e*b := by grind
          rcases alternative with first | second
          · exact bad_b_first e m b c he hm hb hbc smallDegree first global
          · have h := bad_b_second e m b he hm smallDegree second
            grind
    exact seven_tenths_transfer e m t n he long dirtySize lengthEq hn0 bound
  · exact seven_tenths_short e n he hn0 (by omega)

end CliqueSevenTenths128

#print axioms CliqueSevenTenths128.partition_oriented_seventh_bound

/- END CliqueSevenTenths128.lean -/

/- BEGIN CliqueSevenTenthsComplete128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueSevenTenthsComplete128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFirstRank128 CliqueFinal128 CliquePartition128
open CliqueSevenTenthsScalar128
variable {V : Type} [DecidableEq V]

def OrientedPartitionSeventh (us ts : List V) : Prop :=
  ∀ (B C : V → V → Int) (v w : V) (b c : Int),
    (us++ts).Nodup → (us++ts).length % 4 ≠ 1 →
    (∀i j, B i j=B j i) → (∀i j, C i j=C j i) →
    (∀i, B i i=0) → (∀i, C i i=0) →
    (∀i j, B i j=0 ∨ B i j=1) → (∀i j, C i j=0 ∨ C i j=1) →
    (∀u∈us, CleanAt (us++ts) B C u) →
    (∀u∈ts, ∃z∈us++ts, err (us++ts) B C u z≠0 ∨ err (us++ts) B C z u≠0) →
    v∈us → w∈us →
    (∀u∈us, deg us B u≤b) → (∀u∈us, deg us C u≤c) →
    deg us B v=b → deg us C w=c → 1≤b → b≤c →
    ((us++ts).length : Int)^7 ≤ 100^7*(hammingError (us++ts) B C)^10

theorem empty_clean_seventh (ts : List V) (B C : V → V → Int)
    (dirty : ∀u∈ts, ∃v∈ts, err ts B C u v≠0 ∨ err ts B C v u≠0) :
    (ts.length : Int)^7 ≤ 100^7*(hammingError ts B C)^10 := by
  have he := hamming_nonneg ts B C
  have ht := dirty_vertex_bound [] ts B C (by simpa using dirty)
  simp only [List.nil_append] at ht
  by_cases hz : hammingError ts B C=0
  · rw [hz] at ht
    have hn : (ts.length : Int)=0 := by omega
    simp [hz, hn]
  · exact seven_tenths_short (hammingError ts B C) (ts.length : Int)
      (by omega) (Int.natCast_nonneg ts.length) (by omega)

/-- All empty, zero-product, maximum-extraction and orientation cases. -/
theorem partition_seventh_of_oriented
    (us ts : List V) (oriented : OrientedPartitionSeventh us ts)
    (B C : V → V → Int)
    (nd : (us++ts).Nodup) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃z∈us++ts, err (us++ts) B C u z≠0 ∨ err (us++ts) B C z u≠0) :
    ((us++ts).length : Int)^7 ≤ 100^7*(hammingError (us++ts) B C)^10 := by
  by_cases hempty : us=[]
  · subst us
    simpa using empty_clean_seventh ts B C (by simpa using dirty)
  · obtain ⟨v, hv, w, hw, capB, capC⟩ := exists_internal_maxima us B C hempty
    let b := deg us B v
    let c := deg us C w
    have hb0 : 0≤b := isum_nonneg us (B v) (fun u _ => boolean_nonneg B binB v u)
    have hc0 : 0≤c := isum_nonneg us (C w) (fun u _ => boolean_nonneg C binC w u)
    have he := (clean_positive_data (us++ts) B C v nd (List.mem_append_left ts hv)
      hn symB symC diagB diagC binB binC (clean v hv)).1
    by_cases hzero : b*c=0
    · have first := partition_first_rank_bound us ts B C b c nd hb0 hc0 symB symC binB binC clean capB capC
      rw [hzero] at first
      have ht := dirty_vertex_bound us ts B C dirty
      have hnlen : ((us++ts).length : Int)=(us.length : Int)+(ts.length : Int) := by simp
      apply seven_tenths_short (hammingError (us++ts) B C) ((us++ts).length : Int) he
        (Int.natCast_nonneg _)
      simp only [Int.add_zero, Int.mul_one] at first
      omega
    · have hb : 1≤b := by
        by_cases hz : b=0
        · simp [hz] at hzero
        · omega
      have hc : 1≤c := by
        by_cases hz : c=0
        · simp [hz] at hzero
        · omega
      by_cases horder : b≤c
      · exact oriented B C v w b c nd hn symB symC diagB diagC binB binC
          clean dirty hv hw capB capC rfl rfl hb horder
      · have cleanSwap := clean_transpose_block us ts B C symB symC clean
        have dirtySwap : ∀u∈ts, ∃z∈us++ts,
            err (us++ts) C B u z≠0 ∨ err (us++ts) C B z u≠0 := by
          intro u hu
          obtain ⟨z, hz, hez⟩ := dirty u hu
          refine ⟨z, hz, ?_⟩
          rw [err_transpose (us++ts) B C u z symB symC,
            err_transpose (us++ts) B C z u symB symC]
          exact hez.symm
        have h := oriented C B w v c b nd hn symC symB diagC diagB binC binB
          cleanSwap dirtySwap hw hv capC capB rfl rfl hc (by omega)
        rw [hamming_transpose (us++ts) B C symB symC] at h
        exact h

theorem arbitrary_seventh_of_oriented
    (xs : List V) (B C : V → V → Int)
    (oriented : OrientedPartitionSeventh (cleanVertices xs B C) (dirtyVertices xs B C))
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1) :
    (xs.length : Int)^7 ≤ 100^7*(hammingError xs B C)^10 := by
  have h := partition_seventh_of_oriented (cleanVertices xs B C) (dirtyVertices xs B C)
    oriented B C (canonical_nodup xs B C nd)
    (by change (canonicalReorder xs B C).length % 4 ≠ 1; rw [canonical_length]; exact hn)
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
  change ((canonicalReorder xs B C).length : Int)^7 ≤
    100^7*(hammingError (canonicalReorder xs B C) B C)^10 at h
  simpa only [canonical_length, canonical_hammingError] using h

/-- Full unrestricted seven-tenths clique Hamming lower bound, with no
    partition, degree, core, rank, support, or scalar premise. -/
theorem clique_hamming_seventh
    (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1) :
    (xs.length : Int)^7 ≤ 100^7*(hammingError xs B C)^10 := by
  apply arbitrary_seventh_of_oriented xs B C ?_ nd hn symB symC diagB diagC binB binC
  intro D E v w b c nd' hn' symD symE diagD diagE binD binE clean dirty
    hv hw capD capE maxD maxE hb hbc
  exact CliqueSevenTenths128.partition_oriented_seventh_bound
    (cleanVertices xs B C) (dirtyVertices xs B C) D E v w b c
    nd' hv hw hn' symD symE diagD diagE binD binE clean dirty capD capE maxD maxE hb hbc

end CliqueSevenTenthsComplete128

#print axioms CliqueSevenTenthsComplete128.empty_clean_seventh
#print axioms CliqueSevenTenthsComplete128.partition_seventh_of_oriented
#print axioms CliqueSevenTenthsComplete128.arbitrary_seventh_of_oriented
#print axioms CliqueSevenTenthsComplete128.clique_hamming_seventh

/- END CliqueSevenTenthsComplete128.lean -/

/- BEGIN CliqueSevenTenthsGraph128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueSevenTenthsGraph128
open MPFClique14 CliqueReciprocityDirector CliqueCover128 CliqueGraph128
open CliqueSevenTenthsComplete128

/-- Fully verified unrestricted clique approximation theorem in the
    original graph language. Products are ordinary Nat matrix products;
    each erroneous ordered matrix position counts once, including diagonal. -/
theorem simple_undirected_clique_error_seventh
    (n : Nat) (B C : Adjacency n) (hn : n % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=false) (diagC : ∀i, C i i=false) :
    n^7 ≤ 100^7*(orderedErrorCount B C)^10 := by
  have symBI : ∀i j, intAdj B i j=intAdj B j i := by
    intro i j
    simp only [intAdj, symB i j]
  have symCI : ∀i j, intAdj C i j=intAdj C j i := by
    intro i j
    simp only [intAdj, symC i j]
  have diagBI : ∀i, intAdj B i i=0 := by intro i; simp [intAdj, bit, diagB i]
  have diagCI : ∀i, intAdj C i i=0 := by intro i; simp [intAdj, bit, diagC i]
  have h := clique_hamming_seventh (List.finRange n) (intAdj B) (intAdj C)
    (List.nodup_finRange n) (by simpa using hn) symBI symCI diagBI diagCI
    (intAdj_binary B) (intAdj_binary C)
  rw [← orderedErrorCount_cast B C] at h
  have cast : ((n^7 : Nat) : Int) ≤ ((100^7*(orderedErrorCount B C)^10 : Nat) : Int) := by
    simpa using h
  exact Int.ofNat_le.mp cast

end CliqueSevenTenthsGraph128

#check CliqueSevenTenthsGraph128.simple_undirected_clique_error_seventh
#print axioms CliqueSevenTenthsGraph128.simple_undirected_clique_error_seventh

/- END CliqueSevenTenthsGraph128.lean -/

/- Exact public endpoint and axiom audit; no theorem proof-term display. -/
#check CliqueSevenTenthsGraph128.simple_undirected_clique_error_seventh
#print axioms CliqueSevenTenthsGraph128.simple_undirected_clique_error_seventh

/- Agent128 unrestricted five-sevenths theorem.
The full frozen seven-tenths bundle above remains a verbatim prefix.
Refined actual compressed-matrix totals and complete fifth-power closure follow.
Only redundant imports are mechanically removed. -/

/- BEGIN CliqueRefinedTotal128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 100000

namespace CliqueRefinedTotal128
open MPFClique14 CliqueWeightedInt128 CliqueWeightedCompression128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128 CliqueFirstRank128 CliqueFinal128 CliqueHighCores128 CliqueGoodCore128
variable {V : Type} [DecidableEq V]

theorem compressed_total_identity (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (nd : xs.Nodup) (symB : ∀i j, B i j=B j i) :
    totalCount xs B C U W = size xs U+highPairCount xs B C W U U := by
  have deltaSum : dsum xs (fun u v => mask U u*mask U v*delta u v)=size xs U := by
    unfold dsum
    rw [isum_swap]
    apply isum_congr
    intro v hv
    calc
      _ = mask U v*isum xs (fun u => mask U u*delta u v) := by
        rw [← isum_mul_left]
        apply isum_congr
        intro u _
        grind
      _ = mask U v*mask U v := by rw [selected_delta xs U v nd hv]
      _ = mask U v := by cases hU : U v <;> simp [mask, hU]
  have split : totalCount xs B C U W =
      dsum xs (fun u v => mask U u*mask U v*delta u v)+
      dsum xs (fun u v => mask U u*mask U v*restrictedProduct xs B C W u v) := by
    rw [← dsum_add]
    apply isum_congr
    intro u _
    apply isum_congr
    intro v _
    unfold compressed
    grind
  rw [split, deltaSum, ← highPairCount_identity xs B C W U U symB]

theorem compressed_total_refined (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (b c r s : Int)
    (nd : xs.Nodup) (hb : 0≤b) (hc : 0≤c) (hr : 0≤r) (hs : 0≤s)
    (symB : ∀i j, B i j=B j i)
    (nonnegB : ∀i j, 0≤B i j) (nonnegC : ∀i j, 0≤C i j)
    (innerB : ∀u∈xs, U u=true → innerDegree xs B U u≤b)
    (innerC : ∀u∈xs, U u=true → innerDegree xs C U u≤c)
    (capB : ∀w∈xs, W w=true → deg xs B w≤r)
    (capC : ∀w∈xs, W w=true → deg xs C w≤s) :
    totalCount xs B C U W ≤ size xs U*(1+b*c)+size xs (fun u => !U u)*r*s := by
  have point : ∀w∈xs,
      mask W w*innerDegree xs B U w*innerDegree xs C U w ≤
        mask U w*(b*c)+mask (fun u => !U u) w*(r*s) := by
    intro w hw
    have hCU := innerDegree_nonneg xs C U w nonnegC
    cases hU : U w with
    | true =>
      have h := Int.mul_le_mul (innerB w hw hU) (innerC w hw hU) hCU hb
      cases hW : W w with
      | true => simpa [mask, hU, hW] using h
      | false => simpa [mask, hU, hW] using Int.mul_nonneg hb hc
    | false =>
      cases hW : W w with
      | false => simpa [mask, hU, hW] using Int.mul_nonneg hr hs
      | true =>
        have hbr := Int.le_trans (innerDegree_le_full xs B U w nonnegB) (capB w hw hW)
        have hcs := Int.le_trans (innerDegree_le_full xs C U w nonnegC) (capC w hw hW)
        have h := Int.mul_le_mul hbr hcs hCU hr
        simpa [mask, hU, hW] using h
  have summed := isum_mono xs _ _ point
  rw [isum_add, isum_mul_right, isum_mul_right] at summed
  change highPairCount xs B C W U U ≤ size xs U*(b*c)+size xs (fun u => !U u)*(r*s) at summed
  rw [compressed_total_identity xs B C U W nd symB]
  grind

theorem compressed_total_rank (xs : List V) (B C : V → V → Int)
    (U H W : V → Bool)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (partition : ∀a∈xs, W a = !H a) (clean : CleanOn xs B C U) :
    (size xs U)^2 ≤ (size xs H+1)*totalCount xs B C U W := by
  have nonnegB := boolean_nonneg B binB
  have nonnegC := boolean_nonneg C binC
  have decomp : ∀u∈xs.filter U, ∀v∈xs.filter U,
      (bit (compressionBool xs B C W v u) : Int)+prod (xs.filter H) B C u v=1 := by
    intro u hu v hv
    have h := filtered_complement_bool xs B C U H W u v hu hv partition nonnegB nonnegC clean
    cases hn : compressionBool xs B C W v u <;> simpa [bit, hn] using h
  have diag : ∀v∈xs.filter U, compressionBool xs B C W v v=true := by
    intro v hv
    have hv' := List.mem_filter.mp hv
    exact compressionBool_diagonal xs B C W v hv'.1 nonnegB nonnegC (clean v hv'.1 hv'.2).1
  have col : ∀v∈xs.filter U,
      isum (xs.filter U) (fun u => (bit (compressionBool xs B C W v u) : Int))=columnCount xs B C U W v := by
    intro v hv
    exact filtered_column_bits xs B C U H W v hv partition nonnegB nonnegC clean
  have positive : ∀v∈xs.filter U, 0<columnCount xs B C U W v := by
    intro v hv
    have h := term_le_isum (xs.filter U) (fun u => (bit (compressionBool xs B C W v u) : Int))
      v hv (fun u _ => Int.natCast_nonneg _)
    rw [col v hv] at h
    have hd := diag v hv
    simp only [hd, bit, ite_true, Int.natCast_one] at h
    omega
  have bound := literal_int_complement_weighted_quadratic (xs.filter H) (xs.filter U)
    B C (compressionBool xs B C W) (fun _ => 1) (columnCount xs B C U W) 1 binB binC decomp diag
    (by decide) positive (by intro v hv; rw [col v hv]; exact Int.le_refl _) (by intro v _; decide) (by intro v _; decide)
  simp only [isum_one, filtered_length, Int.one_mul] at bound
  rw [isum_filter, ← totalCount_columns] at bound
  exact bound

theorem refined_total_rank_bound (xs : List V) (B C : V → V → Int)
    (U H W : V → Bool) (b c r s : Int)
    (nd : xs.Nodup) (hb : 0≤b) (hc : 0≤c) (hr : 0≤r) (hs : 0≤s)
    (symB : ∀i j, B i j=B j i)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (partition : ∀a∈xs, W a = !H a) (clean : CleanOn xs B C U)
    (innerB : ∀u∈xs, U u=true → innerDegree xs B U u≤b)
    (innerC : ∀u∈xs, U u=true → innerDegree xs C U u≤c)
    (capB : ∀w∈xs, W w=true → deg xs B w≤r)
    (capC : ∀w∈xs, W w=true → deg xs C w≤s) :
    (size xs U)^2 ≤ (size xs H+1)*
      (size xs U*(1+b*c)+size xs (fun u => !U u)*r*s) := by
  have rank := compressed_total_rank xs B C U H W binB binC partition clean
  have total := compressed_total_refined xs B C U W b c r s nd hb hc hr hs symB
    (boolean_nonneg B binB) (boolean_nonneg C binC) innerB innerC capB capC
  have hsize := size_nonneg xs H
  exact Int.le_trans rank (Int.mul_le_mul_of_nonneg_left total (by omega))

theorem partition_refined_total_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃a∈us++ts, err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀u∈us, deg us B u≤b) (capC : ∀u∈us, deg us C u≤c)
    (maxB : deg us B v=b) (maxC : deg us C w=c) (hb : 1≤b) (hbc : b≤c) :
    (us.length : Int)*(us.length : Int)*b ≤
      6*hammingError (us++ts) B C*b*c*(us.length : Int)+
      6*hammingError (us++ts) B C*hammingError (us++ts) B C*deg (us++ts) B v*deg (us++ts) C v := by
  let xs := us++ts
  let U := cleanSelector us
  let H := highUnion xs B C v
  let W := fun a => !H a
  let e := hammingError xs B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let r := deg xs B v
  let s := deg xs C v
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have positive := clean_positive_data xs B C v nd (List.mem_append_left ts hv) hn
    symB symC diagB diagC binB binC (clean v hv)
  have he : 0≤e := by have h := positive.1; dsimp [e]; omega
  have hr : 0≤r := by have h := positive.2.1; dsimp [r]; omega
  have hs : 0≤s := by have h := positive.2.2; dsimp [s]; omega
  have hc : 1≤c := by omega
  have innerB : ∀u∈xs, U u=true → innerDegree xs B U u≤b := by
    intro u _ hU
    have hu : u∈us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts B u nd]
    exact capB u hu
  have innerC : ∀u∈xs, U u=true → innerDegree xs C U u≤c := by
    intro u _ hU
    have hu : u∈us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts C u nd]
    exact capC u hu
  have bound := refined_total_rank_bound xs B C U H W b c r s nd (by omega) (by omega) hr hs
    symB binB binC (by intro a _; rfl) cleanU innerB innerC
    (fun a _ hW => (high_complement_degree_caps xs B C v a hW).1)
    (fun a _ hW => (high_complement_degree_caps xs B C v a hW).2)
  have usize : size xs U=m := CliqueFirstRank128.clean_selector_size us ts nd
  have tsize : size xs (fun a => !U a)=t := CliqueFirstRank128.complement_selector_size us ts nd
  rw [usize, tsize] at bound
  have kcap := (partition_high_core_caps us ts B C v w nd hv hw hn clean symB symC diagB diagC
    binB binC (by rw [maxB]; exact hb) (by rw [maxB, maxC]; exact hbc)).1
  rw [maxB] at kcap
  have dirtySize : t≤2*e := dirty_vertex_bound us ts B C dirty
  have hm : 0≤m := Int.natCast_nonneg us.length
  have ht : 0≤t := Int.natCast_nonneg ts.length
  have hp : 1≤b*c := by
    have h := Int.mul_le_mul_of_nonneg_right hb (show 0≤c by omega)
    omega
  have qnonneg := Int.mul_nonneg hr hs
  have totalNonneg : 0≤m*(1+b*c)+t*r*s := by
    have h1 := Int.mul_nonneg hm (show 0≤1+b*c by omega)
    have h2 := Int.mul_nonneg ht qnonneg
    grind
  have first := Int.mul_le_mul_of_nonneg_right bound (show 0≤b by omega)
  have second := Int.mul_le_mul_of_nonneg_right kcap totalNonneg
  have cleanScale := Int.mul_le_mul_of_nonneg_left (show 1+b*c≤2*(b*c) by omega)
    (Int.mul_nonneg (show 0≤3*e by omega) hm)
  have dirtyScale := Int.mul_le_mul_of_nonneg_right dirtySize qnonneg
  have dirtyScale' := Int.mul_le_mul_of_nonneg_left dirtyScale (show 0≤3*e by omega)
  change m*m*b≤6*e*b*c*m+6*e*e*r*s
  grind

end CliqueRefinedTotal128

#print axioms CliqueRefinedTotal128.compressed_total_identity
#print axioms CliqueRefinedTotal128.compressed_total_refined
#print axioms CliqueRefinedTotal128.compressed_total_rank
#print axioms CliqueRefinedTotal128.refined_total_rank_bound
#print axioms CliqueRefinedTotal128.partition_refined_total_bound

/- END CliqueRefinedTotal128.lean -/

/- BEGIN CliqueFiveSeventhsScalar128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 16000000

namespace CliqueFiveSeventhsScalar128
open CliqueSevenTenthsScalar128

theorem cube_plus_global_fifth (e m A : Int) (he : 0≤e) (hm : 0≤m) (hA : 0≤A)
    (cube : m^3≤A*e^4) (global : m*m≤10000*e*e*e) :
    m^5≤(A*10000)*e^7 := by
  have product := Int.mul_le_mul cube global (Int.mul_nonneg hm hm)
    (Int.mul_nonneg hA (Int.pow_nonneg he))
  grind

theorem eighth_to_fifth (e m : Int) (he : 1≤e) (hm : 0≤m)
    (global : m*m≤10000*e*e*e) (eighth : m^8≤1000000000000*e^11) :
    m^5≤100000000*e^7 := by
  have he0 : 0≤e := by omega
  by_cases cube : m^3≤10000*e^4
  · have h := cube_plus_global_fifth e m 10000 he0 hm (by decide) cube global
    simpa using h
  · have low : 10000*e^4≤m^3 := by omega
    have multiplied := Int.mul_le_mul_of_nonneg_right low (Int.pow_nonneg hm : 0≤m^5)
    have e4 := power_le 1 e 4 (by decide) he
    have positive : 0<10000*e^4 := by grind
    have cleared : (10000*e^4)*m^5≤(10000*e^4)*(100000000*e^7) := by grind
    exact Int.le_of_mul_le_mul_left cleared positive

theorem good_second_fifth (e m b : Int) (he : 1≤e) (hm : 0≤m)
    (mass : m^3≤10000*e^4*b) (second : m^2*b^2≤3456*e^3)
    (global : m*m≤10000*e*e*e) : m^5≤100000000*e^7 := by
  have he0 : 0≤e := by omega
  have square := Int.mul_self_le_mul_self (Int.pow_nonneg hm) mass
  have multiplied := Int.mul_le_mul_of_nonneg_right square (Int.pow_nonneg hm : 0≤m^2)
  have scaled := Int.mul_le_mul_of_nonneg_left second
    (show 0≤100000000*e^8 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have e11 := Int.pow_nonneg he0 (m:=11)
  have eighth : m^8≤1000000000000*e^11 := by grind
  exact eighth_to_fifth e m he hm global eighth

theorem bad_b_first_fifth (e m b c : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b) (hbc : b≤c)
    (smallDegree : m≤10*e*b) (first : m*b*c≤2592*e^2)
    (global : m*m≤10000*e*e*e) : m^5≤2592000000*e^7 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have square := Int.mul_self_le_mul_self hm0 smallDegree
  have multiplied := Int.mul_le_mul_of_nonneg_right square hm0
  have p := internal_square_first e m b c hm0 hb0 hbc first
  have scaled := Int.mul_le_mul_of_nonneg_left p
    (show 0≤100*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have cube : m^3≤259200*e^4 := by grind
  have h := cube_plus_global_fifth e m 259200 he0 hm0 (by decide) cube global
  simpa using h

theorem bad_b_second_fifth (e m b : Int) (he : 1≤e) (hm : 1≤m)
    (smallDegree : m≤10*e*b) (second : m^2*b^2≤3456*e^3)
    (global : m*m≤10000*e*e*e) : m^5≤100000000*e^7 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have square := Int.mul_self_le_mul_self hm0 smallDegree
  have multiplied := Int.mul_le_mul_of_nonneg_right square (Int.pow_nonneg hm0 : 0≤m^2)
  have scaled := Int.mul_le_mul_of_nonneg_left second
    (show 0≤100*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have fourth : m^4≤345600*e^5 := by grind
  have squared := Int.mul_self_le_mul_self (Int.pow_nonneg hm0) fourth
  have e10 := Int.pow_nonneg he0 (m:=10)
  have grow := Int.mul_le_mul_of_nonneg_right he e10
  have eighth : m^8≤1000000000000*e^11 := by grind
  exact eighth_to_fifth e m he hm0 global eighth

theorem mass_times_cap (e m b A D : Int) (he : 0≤e) (hm : 0≤m) (hb : 1≤b)
    (hA : 0≤A) (mass : m^3≤A*e^4*b) (cap : m^2*b≤D*e^3) :
    m^5≤(A*D)*e^7 := by
  have hb0 : 0≤b := by omega
  have paired := Int.mul_le_mul mass cap
    (Int.mul_nonneg (Int.pow_nonneg hm : 0≤m^2) hb0)
    (Int.mul_nonneg (Int.mul_nonneg hA (Int.pow_nonneg he : 0≤e^4)) hb0)
  have cleared : m^5*b≤((A*D)*e^7)*b := by grind
  exact Int.le_of_mul_le_mul_right cleared (by omega)

theorem refined_count_alternative (e m r s b c : Int) (he : 0≤e) (hm : 0≤m) (hb : 1≤b)
    (trace : m*m*b≤6*e*b*c*m+6*e*e*r*s)
    (count : m*r*s≤400*e^2*b) : m≤12*e*c ∨ m^3≤4800*e^4 := by
  have multiplied := Int.mul_le_mul_of_nonneg_right trace hm
  have scaled := Int.mul_le_mul_of_nonneg_left count
    (show 0≤6*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he))
  have cleared : m^3*b≤(6*e*c*m^2+2400*e^4)*b := by grind
  have middle := Int.le_of_mul_le_mul_right cleared (show 0<b by omega)
  by_cases small : m≤12*e*c
  · exact Or.inl small
  · have low : 12*e*c≤m := by omega
    have multipliedLow := Int.mul_le_mul_of_nonneg_right low (Int.pow_nonneg hm : 0≤m^2)
    exact Or.inr (by grind)

theorem good_first_fifth (e m b c : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b)
    (mass : m^3≤10000*e^4*b) (smallDegree : m≤12*e*c)
    (first : m*b*c≤2592*e^2) : m^5≤311040000*e^7 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have lower := Int.mul_le_mul_of_nonneg_left smallDegree (Int.mul_nonneg hm0 hb0)
  have scaled := Int.mul_le_mul_of_nonneg_left first (show 0≤12*e by omega)
  have cap : m^2*b≤31104*e^3 := by grind
  have h := mass_times_cap e m b 10000 31104 he0 hm0 hb (by decide) mass cap
  simpa using h

theorem five_sevenths_transfer (e m t n : Int)
    (he : 1≤e) (hm : 96*e≤m) (ht : t≤2*e) (hn : n=m+t) (hn0 : 0≤n)
    (bound : m^5≤2592000000*e^7) : n^5≤100^5*e^7 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have five : 5*n≤6*m := by omega
  have power := power_le (5*n) (6*m) 5 (by omega) five
  have scaled := Int.mul_le_mul_of_nonneg_left bound (show (0:Int)≤6^5 by decide)
  have e7 := Int.pow_nonneg he0 (m:=7)
  have cleared : (5^5)*n^5≤(5^5)*(100^5*e^7) := by grind
  exact Int.le_of_mul_le_mul_left cleared (by decide)

theorem five_sevenths_short (e n : Int) (he : 1≤e) (hn : 0≤n) (bound : n≤98*e) :
    n^5≤100^5*e^7 := by
  have he0 : 0≤e := by omega
  have first := power_le n (100*e) 5 hn (by omega)
  have higher := power_le 1 e 2 (by decide) he
  have scaled := Int.mul_le_mul_of_nonneg_left higher
    (Int.mul_nonneg (show (0:Int)≤100^5 by decide) (Int.pow_nonneg he0 : 0≤e^5))
  grind

end CliqueFiveSeventhsScalar128

#print axioms CliqueFiveSeventhsScalar128.eighth_to_fifth
#print axioms CliqueFiveSeventhsScalar128.refined_count_alternative
#print axioms CliqueFiveSeventhsScalar128.good_first_fifth
#print axioms CliqueFiveSeventhsScalar128.bad_b_second_fifth
#print axioms CliqueFiveSeventhsScalar128.five_sevenths_transfer

/- END CliqueFiveSeventhsScalar128.lean -/

/- BEGIN CliqueFiveSevenths128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 16000000

namespace CliqueFiveSevenths128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFinal128 CliqueComplete128 CliqueCleanDegree128
open CliqueDenseDegree128 CliqueGoodCore128 CliqueSevenTenthsScalar128 CliqueSevenTenthsBridge128
open CliqueFiveSeventhsScalar128 CliqueRefinedTotal128
variable {V : Type} [DecidableEq V]

/-- Positive oriented branch of the unrestricted five-sevenths theorem.
All graph inequalities, good-set counts, and numerical alternatives are
derived from the literal graph hypotheses inside this theorem. -/
theorem partition_oriented_fifth_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts, err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀ u∈us, deg us B u≤b) (capC : ∀ u∈us, deg us C u≤c)
    (maxB : deg us B v=b) (maxC : deg us C w=c)
    (hb : 1≤b) (hbc : b≤c) :
    ((us++ts).length : Int)^5≤100^5*(hammingError (us++ts) B C)^7 := by
  let e := hammingError (us++ts) B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let n := ((us++ts).length : Int)
  let r := deg (us++ts) B v
  let s := deg (us++ts) C v
  let q := r*s
  have hvx : v∈us++ts := List.mem_append_left ts hv
  have positive := clean_positive_data (us++ts) B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1≤e := positive.1
  have hr : 1≤r := positive.2.1
  have hs : 1≤s := positive.2.2
  have he0 : 0≤e := by omega
  have hr0 : 0≤r := by omega
  have hs0 : 0≤s := by omega
  have hc : 1≤c := by omega
  have hm : 1≤m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hm0 : 0≤m := by omega
  have ht0 : 0≤t := Int.natCast_nonneg ts.length
  have hn0 : 0≤n := Int.natCast_nonneg (us++ts).length
  have lengthEq : n=m+t := by simp only [n,m,t,List.length_append,Int.natCast_add]
  have dirtySize : t≤2*e := dirty_vertex_bound us ts B C dirty
  have mlen : m≤n := by omega
  have old := clique_hamming_cubic (us++ts) B C nd hn symB symC diagB diagC binB binC
  have lowerSquare := Int.mul_self_le_mul_self hm0 mlen
  have global : m*m≤10000*e*e*e := by
    change n*n≤10000*e*e*e at old
    exact Int.le_trans lowerSquare old
  have degrees := clique_clean_degree_bounds (us++ts) B C v nd hvx hn
    symB symC diagB diagC binB binC (clean v hv)
  have degreeR : m≤5*e*r := Int.le_trans mlen degrees.1
  have degreeS : m≤5*e*s := Int.le_trans mlen degrees.2
  have e7 : 0≤e^7 := Int.pow_nonneg he0
  by_cases long : 96*e≤m
  · have bound : m^5≤2592000000*e^7 := by
      by_cases small : m≤2*(e+1+q)
      · have qlarge : 8*e≤q := by omega
        have qm : m≤4*q := by omega
        have refined0 := partition_clean_degree_product_bound us ts B C v w b c nd hv hw hn
          symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc long qlarge
        have refined : m*m*q≤9216*e^4 := by
          change m*m*q≤9216*e*e*e*e at refined0
          grind
        have scaled := Int.mul_le_mul_of_nonneg_left qm (Int.mul_nonneg hm0 hm0)
        have cube : m^3≤36864*e^4 := by grind
        have h := cube_plus_global_fifth e m 36864 he0 hm0 (by decide) cube global
        grind
      · have large : 2*(e+1+r*s)<m := by change ¬m≤2*(e+1+r*s) at small; omega
        have short : 12*e<m := by omega
        have alternative := partition_large_weighted_alternative us ts B C v w b c
          nd hv hw hn symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hbc large short
        change m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3 at alternative
        by_cases ratioB : 2*b≤r
        · by_cases ratioC : 2*c≤s
          · have long64 : 64*e≤m := by omega
            have count0 := partition_good_core_product us ts B C v w b c nd hv hw hn
              symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc ratioB ratioC long64
            have count : m*r*s≤400*e^2*b := by
              change m*r*s≤400*e*e*b at count0
              grind
            have mass := good_mass e m r s b he0 hm0 hr0 hs0 degreeR degreeS count
            have trace0 := partition_refined_total_bound us ts B C v w b c nd hv hw hn
              symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hbc
            have trace : m*m*b≤6*e*b*c*m+6*e*e*r*s := trace0
            have refinedAlt := refined_count_alternative e m r s b c he0 hm0 hb trace count
            rcases refinedAlt with smallDegree | cube
            · rcases alternative with first | second
              · have h := good_first_fifth e m b c he hm hb mass smallDegree first
                grind
              · have h := good_second_fifth e m b he hm0 mass second global
                grind
            · have h := cube_plus_global_fifth e m 4800 he0 hm0 (by decide) cube global
              grind
          · have halfC : s≤2*c := by omega
            have scaled := Int.mul_le_mul_of_nonneg_left halfC (show 0≤5*e by omega)
            have smallDegree : m≤10*e*c := by grind
            have one0 := partition_one_sided_half_bound us ts B C v w b c nd hv hw hn
              symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc long ratioB
            have one : m*r*c≤96*e^2*b := by
              change m*r*c≤96*e*e*b at one0
              grind
            have cap := bad_c_weight_cap e m b c he hm hb smallDegree alternative
            have mass := bad_c_mass e m r b c he hm hr0 degreeR smallDegree one
            have h := mass_times_cap e m b 4800 25920 he0 hm0 hb (by decide) mass cap
            grind
        · have halfB : r≤2*b := by omega
          have scaled := Int.mul_le_mul_of_nonneg_left halfB (show 0≤5*e by omega)
          have smallDegree : m≤10*e*b := by grind
          rcases alternative with first | second
          · exact bad_b_first_fifth e m b c he hm hb hbc smallDegree first global
          · have h := bad_b_second_fifth e m b he hm smallDegree second global
            grind
    exact five_sevenths_transfer e m t n he long dirtySize lengthEq hn0 bound
  · exact five_sevenths_short e n he hn0 (by omega)

end CliqueFiveSevenths128

#print axioms CliqueFiveSevenths128.partition_oriented_fifth_bound

/- END CliqueFiveSevenths128.lean -/

/- BEGIN CliqueFiveSeventhsComplete128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueFiveSeventhsComplete128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFirstRank128 CliqueFinal128 CliquePartition128
open CliqueFiveSeventhsScalar128
variable {V : Type} [DecidableEq V]

def OrientedPartitionFifth (us ts : List V) : Prop :=
  ∀ (B C : V → V → Int) (v w : V) (b c : Int),
    (us++ts).Nodup → (us++ts).length % 4 ≠ 1 →
    (∀i j, B i j=B j i) → (∀i j, C i j=C j i) →
    (∀i, B i i=0) → (∀i, C i i=0) →
    (∀i j, B i j=0 ∨ B i j=1) → (∀i j, C i j=0 ∨ C i j=1) →
    (∀u∈us, CleanAt (us++ts) B C u) →
    (∀u∈ts, ∃z∈us++ts, err (us++ts) B C u z≠0 ∨ err (us++ts) B C z u≠0) →
    v∈us → w∈us →
    (∀u∈us, deg us B u≤b) → (∀u∈us, deg us C u≤c) →
    deg us B v=b → deg us C w=c → 1≤b → b≤c →
    ((us++ts).length : Int)^5 ≤ 100^5*(hammingError (us++ts) B C)^7

theorem empty_clean_fifth (ts : List V) (B C : V → V → Int)
    (dirty : ∀u∈ts, ∃v∈ts, err ts B C u v≠0 ∨ err ts B C v u≠0) :
    (ts.length : Int)^5 ≤ 100^5*(hammingError ts B C)^7 := by
  have he := hamming_nonneg ts B C
  have ht := dirty_vertex_bound [] ts B C (by simpa using dirty)
  simp only [List.nil_append] at ht
  by_cases hz : hammingError ts B C=0
  · rw [hz] at ht
    have hn : (ts.length : Int)=0 := by omega
    simp [hz, hn]
  · exact five_sevenths_short (hammingError ts B C) (ts.length : Int)
      (by omega) (Int.natCast_nonneg ts.length) (by omega)

/-- All empty, zero-product, maximum-extraction and orientation cases. -/
theorem partition_fifth_of_oriented
    (us ts : List V) (oriented : OrientedPartitionFifth us ts)
    (B C : V → V → Int)
    (nd : (us++ts).Nodup) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃z∈us++ts, err (us++ts) B C u z≠0 ∨ err (us++ts) B C z u≠0) :
    ((us++ts).length : Int)^5 ≤ 100^5*(hammingError (us++ts) B C)^7 := by
  by_cases hempty : us=[]
  · subst us
    simpa using empty_clean_fifth ts B C (by simpa using dirty)
  · obtain ⟨v, hv, w, hw, capB, capC⟩ := exists_internal_maxima us B C hempty
    let b := deg us B v
    let c := deg us C w
    have hb0 : 0≤b := isum_nonneg us (B v) (fun u _ => boolean_nonneg B binB v u)
    have hc0 : 0≤c := isum_nonneg us (C w) (fun u _ => boolean_nonneg C binC w u)
    have he := (clean_positive_data (us++ts) B C v nd (List.mem_append_left ts hv)
      hn symB symC diagB diagC binB binC (clean v hv)).1
    by_cases hzero : b*c=0
    · have first := partition_first_rank_bound us ts B C b c nd hb0 hc0 symB symC binB binC clean capB capC
      rw [hzero] at first
      have ht := dirty_vertex_bound us ts B C dirty
      have hnlen : ((us++ts).length : Int)=(us.length : Int)+(ts.length : Int) := by simp
      apply five_sevenths_short (hammingError (us++ts) B C) ((us++ts).length : Int) he
        (Int.natCast_nonneg _)
      simp only [Int.add_zero, Int.mul_one] at first
      omega
    · have hb : 1≤b := by
        by_cases hz : b=0
        · simp [hz] at hzero
        · omega
      have hc : 1≤c := by
        by_cases hz : c=0
        · simp [hz] at hzero
        · omega
      by_cases horder : b≤c
      · exact oriented B C v w b c nd hn symB symC diagB diagC binB binC
          clean dirty hv hw capB capC rfl rfl hb horder
      · have cleanSwap := clean_transpose_block us ts B C symB symC clean
        have dirtySwap : ∀u∈ts, ∃z∈us++ts,
            err (us++ts) C B u z≠0 ∨ err (us++ts) C B z u≠0 := by
          intro u hu
          obtain ⟨z, hz, hez⟩ := dirty u hu
          refine ⟨z, hz, ?_⟩
          rw [err_transpose (us++ts) B C u z symB symC,
            err_transpose (us++ts) B C z u symB symC]
          exact hez.symm
        have h := oriented C B w v c b nd hn symC symB diagC diagB binC binB
          cleanSwap dirtySwap hw hv capC capB rfl rfl hc (by omega)
        rw [hamming_transpose (us++ts) B C symB symC] at h
        exact h

theorem arbitrary_fifth_of_oriented
    (xs : List V) (B C : V → V → Int)
    (oriented : OrientedPartitionFifth (cleanVertices xs B C) (dirtyVertices xs B C))
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1) :
    (xs.length : Int)^5 ≤ 100^5*(hammingError xs B C)^7 := by
  have h := partition_fifth_of_oriented (cleanVertices xs B C) (dirtyVertices xs B C)
    oriented B C (canonical_nodup xs B C nd)
    (by change (canonicalReorder xs B C).length % 4 ≠ 1; rw [canonical_length]; exact hn)
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
  change ((canonicalReorder xs B C).length : Int)^5 ≤
    100^5*(hammingError (canonicalReorder xs B C) B C)^7 at h
  simpa only [canonical_length, canonical_hammingError] using h

/-- Full unrestricted five-sevenths clique Hamming lower bound, with no
    partition, degree, core, rank, support, or scalar premise. -/
theorem clique_hamming_fifth
    (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1) :
    (xs.length : Int)^5 ≤ 100^5*(hammingError xs B C)^7 := by
  apply arbitrary_fifth_of_oriented xs B C ?_ nd hn symB symC diagB diagC binB binC
  intro D E v w b c nd' hn' symD symE diagD diagE binD binE clean dirty
    hv hw capD capE maxD maxE hb hbc
  exact CliqueFiveSevenths128.partition_oriented_fifth_bound
    (cleanVertices xs B C) (dirtyVertices xs B C) D E v w b c
    nd' hv hw hn' symD symE diagD diagE binD binE clean dirty capD capE maxD maxE hb hbc

end CliqueFiveSeventhsComplete128

#print axioms CliqueFiveSeventhsComplete128.empty_clean_fifth
#print axioms CliqueFiveSeventhsComplete128.partition_fifth_of_oriented
#print axioms CliqueFiveSeventhsComplete128.arbitrary_fifth_of_oriented
#print axioms CliqueFiveSeventhsComplete128.clique_hamming_fifth

/- END CliqueFiveSeventhsComplete128.lean -/

/- BEGIN CliqueFiveSeventhsGraph128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueFiveSeventhsGraph128
open MPFClique14 CliqueReciprocityDirector CliqueCover128 CliqueGraph128
open CliqueFiveSeventhsComplete128

/-- Fully verified unrestricted clique approximation theorem in the
    original graph language. Products are ordinary Nat matrix products;
    each erroneous ordered matrix position counts once, including diagonal. -/
theorem simple_undirected_clique_error_fifth
    (n : Nat) (B C : Adjacency n) (hn : n % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=false) (diagC : ∀i, C i i=false) :
    n^5 ≤ 100^5*(orderedErrorCount B C)^7 := by
  have symBI : ∀i j, intAdj B i j=intAdj B j i := by
    intro i j
    simp only [intAdj, symB i j]
  have symCI : ∀i j, intAdj C i j=intAdj C j i := by
    intro i j
    simp only [intAdj, symC i j]
  have diagBI : ∀i, intAdj B i i=0 := by intro i; simp [intAdj, bit, diagB i]
  have diagCI : ∀i, intAdj C i i=0 := by intro i; simp [intAdj, bit, diagC i]
  have h := clique_hamming_fifth (List.finRange n) (intAdj B) (intAdj C)
    (List.nodup_finRange n) (by simpa using hn) symBI symCI diagBI diagCI
    (intAdj_binary B) (intAdj_binary C)
  rw [← orderedErrorCount_cast B C] at h
  have cast : ((n^5 : Nat) : Int) ≤ ((100^5*(orderedErrorCount B C)^7 : Nat) : Int) := by
    simpa using h
  exact Int.ofNat_le.mp cast

end CliqueFiveSeventhsGraph128

#check CliqueFiveSeventhsGraph128.simple_undirected_clique_error_fifth
#print axioms CliqueFiveSeventhsGraph128.simple_undirected_clique_error_fifth

/- END CliqueFiveSeventhsGraph128.lean -/

/- Exact public endpoint and axiom audit; no theorem proof-term display. -/
#check CliqueFiveSeventhsGraph128.simple_undirected_clique_error_fifth
#print axioms CliqueFiveSeventhsGraph128.simple_undirected_clique_error_fifth

/- Agent128 unrestricted three-quarters theorem.
The full frozen five-sevenths bundle above remains a verbatim prefix.
Actual averaged clean degree products and the complete cubic closure follow.
Only redundant imports are mechanically removed. -/

/- BEGIN CliqueAverageTotal128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 100000

namespace CliqueAverageTotal128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueCompression128 CliqueFinal128 CliqueHighCores128 CliqueGoodCore128 CliqueRefinedTotal128
open CliqueTrimmed128
variable {V : Type} [DecidableEq V]

theorem clean_core_internal_count (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (symB : ∀i j, B i j=B j i)
    (nonnegB : ∀i j, 0≤B i j) (nonnegC : ∀i j, 0≤C i j)
    (clean : CleanOn xs B C U) (disjoint : ∀a∈xs, U a=true → H a=false) :
    highPairCount xs B C U H U ≤ size xs H*size xs U := by
  rw [highPairCount_identity xs B C U H U symB]
  have h : dsum xs (fun a d => mask H a*mask U d*restrictedProduct xs B C U a d) ≤
      dsum xs (fun a d => mask H a*mask U d) := by
    apply dsum_mono
    intro a ha d hd
    cases hH : H a with
    | false => simp [mask, hH]
    | true =>
      cases hU : U d with
      | false => simp [mask, hU]
      | true =>
        have hne : a≠d := by
          intro heq
          subst d
          have hf := disjoint a ha hU
          simp [hH] at hf
        have cap := restrictedProduct_le_full xs B C U a d nonnegB nonnegC
        rw [(clean d hd hU).2 a ha] at cap
        simpa [mask, hH, hU, CliqueReciprocityDirector.target, hne] using cap
  rw [CliqueHighCounts128.mask_product_sum] at h
  exact h

theorem total_with_degree_product (xs : List V) (B C : V → V → Int)
    (U W : V → Bool) (r s : Int) (nd : xs.Nodup) (hr : 0≤r) (hs : 0≤s)
    (symB : ∀i j, B i j=B j i)
    (nonnegB : ∀i j, 0≤B i j) (nonnegC : ∀i j, 0≤C i j)
    (capB : ∀w∈xs, W w=true → deg xs B w≤r)
    (capC : ∀w∈xs, W w=true → deg xs C w≤s) :
    totalCount xs B C U W ≤ size xs U+highPairCount xs B C U U U+size xs (fun u => !U u)*r*s := by
  have point : ∀w∈xs,
      mask W w*innerDegree xs B U w*innerDegree xs C U w ≤
      mask U w*innerDegree xs B U w*innerDegree xs C U w+mask (fun a => !U a) w*(r*s) := by
    intro w hw
    have hBU := innerDegree_nonneg xs B U w nonnegB
    have hCU := innerDegree_nonneg xs C U w nonnegC
    cases hU : U w with
    | true =>
      cases hW : W w with
      | true => simp [mask, hU, hW]
      | false => simpa [mask, hU, hW] using Int.mul_nonneg hBU hCU
    | false =>
      cases hW : W w with
      | false => simpa [mask, hU, hW] using Int.mul_nonneg hr hs
      | true =>
        have h := Int.mul_le_mul
          (Int.le_trans (innerDegree_le_full xs B U w nonnegB) (capB w hw hW))
          (Int.le_trans (innerDegree_le_full xs C U w nonnegC) (capC w hw hW)) hCU hr
        simpa [mask, hU, hW] using h
  have h := isum_mono xs _ _ point
  rw [isum_add, isum_mul_right] at h
  rw [compressed_total_identity xs B C U W nd symB]
  change highPairCount xs B C W U U ≤ highPairCount xs B C U U U+size xs (fun a => !U a)*(r*s) at h
  grind

theorem clean_degree_product_average (xs : List V) (B C : V → V → Int)
    (U H : V → Bool) (e b c r : Int)
    (hb : 0≤b) (hc : 0≤c) (hr : 0≤r)
    (symB : ∀i j, B i j=B j i)
    (nonnegB : ∀i j, 0≤B i j) (nonnegC : ∀i j, 0≤C i j)
    (clean : CleanOn xs B C U) (disjoint : ∀a∈xs, U a=true → H a=false)
    (degreeB : ∀u∈xs, U u=true → deg xs B u=r)
    (innerB : ∀u∈xs, U u=true → innerDegree xs B U u≤b)
    (innerC : ∀u∈xs, U u=true → innerDegree xs C U u≤c)
    (ratio : 2*b≤r) (low : ∀a∈xs, H a=false → deg xs B a≤r)
    (dirty : size xs (fun a => !U a)≤2*e) :
    r*highPairCount xs B C U U U ≤ 2*b*size xs H*size xs U+4*e*r*b*c := by
  let z := fun u => innerDegree xs B (lowDirty U H) u
  have point : ∀u∈xs,
      r*(mask U u*innerDegree xs B U u*innerDegree xs C U u) ≤
      2*b*(mask U u*innerDegree xs B H u*innerDegree xs C U u)+2*b*c*(mask U u*z u) := by
    intro u hu
    cases hU : U u with
    | false => simp [mask, hU]
    | true =>
      have bu0 := innerDegree_nonneg xs B U u nonnegB
      have cu0 := innerDegree_nonneg xs C U u nonnegC
      have y0 := innerDegree_nonneg xs B H u nonnegB
      have z0 := innerDegree_nonneg xs B (lowDirty U H) u nonnegB
      have bcU := innerB u hu hU
      have ccU := innerC u hu hU
      have split := degree_partition_three xs B U H u disjoint
      rw [degreeB u hu hU] at split
      have lower : r≤2*innerDegree xs B H u+2*z u := by dsimp [z]; omega
      have h1 := Int.mul_le_mul_of_nonneg_right bcU (Int.mul_nonneg hr cu0)
      have h2 := Int.mul_le_mul_of_nonneg_right lower (Int.mul_nonneg hb cu0)
      have h3 := Int.mul_le_mul_of_nonneg_left ccU
        (Int.mul_nonneg (show 0≤2*b by omega) z0)
      simp only [mask, hU, ite_true, Int.one_mul]
      dsimp [z] at *
      grind
  have h := isum_mono xs _ _ point
  rw [isum_mul_left, isum_add, isum_mul_left, isum_mul_left] at h
  change r*highPairCount xs B C U U U ≤
    2*b*highPairCount xs B C U H U+2*b*c*isum xs (fun u => mask U u*z u) at h
  have core := clean_core_internal_count xs B C U H symB nonnegB nonnegC clean disjoint
  have coreScaled := Int.mul_le_mul_of_nonneg_left core (show 0≤2*b by omega)
  have stub := good_low_stub_bound xs B U U H r hr symB nonnegB low
  have dirtyScaled := Int.mul_le_mul_of_nonneg_left dirty hr
  have totalStub : isum xs (fun u => mask U u*z u)≤r*(2*e) := Int.le_trans stub dirtyScaled
  have stubScaled := Int.mul_le_mul_of_nonneg_left totalStub (Int.mul_nonneg (show 0≤2*b by omega) hc)
  grind

theorem partition_averaged_total_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃a∈us++ts, err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀u∈us, deg us B u≤b) (capC : ∀u∈us, deg us C u≤c)
    (maxB : deg us B v=b) (maxC : deg us C w=c) (hb : 1≤b) (hbc : b≤c)
    (ratioB : 2*b≤deg (us++ts) B v) :
    (us.length : Int)*(us.length : Int)*b*deg (us++ts) B v*c ≤
      3*hammingError (us++ts) B C*(us.length : Int)*deg (us++ts) B v*c+
      6*hammingError (us++ts) B C*hammingError (us++ts) B C*b*(us.length : Int)+
      12*hammingError (us++ts) B C*hammingError (us++ts) B C*b*c*c*deg (us++ts) B v+
      6*hammingError (us++ts) B C*hammingError (us++ts) B C*deg (us++ts) B v*deg (us++ts) B v*deg (us++ts) C v*c := by
  let xs := us++ts
  let U := cleanSelector us
  let H := highUnion xs B C v
  let HB := highSet xs B v
  let W := fun a => !H a
  let e := hammingError xs B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let r := deg xs B v
  let s := deg xs C v
  let D := highPairCount xs B C U U U
  have cleanU : CleanOn xs B C U := clean_partition_predicate us ts B C clean
  have hvx : v∈xs := List.mem_append_left ts hv
  have hUv : U v=true := by simp [U, cleanSelector, hv]
  have positive := clean_positive_data xs B C v nd hvx hn symB symC diagB diagC binB binC (clean v hv)
  have he : 0≤e := by have h := positive.1; dsimp [e]; omega
  have hr : 0≤r := by have h := positive.2.1; dsimp [r]; omega
  have hs : 0≤s := by have h := positive.2.2; dsimp [s]; omega
  have hc : 0≤c := by omega
  have hb0 : 0≤b := by omega
  have nnB := boolean_nonneg B binB
  have nnC := boolean_nonneg C binC
  have innerB : ∀u∈xs, U u=true → innerDegree xs B U u≤b := by
    intro u _ hU
    have hu : u∈us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts B u nd]
    exact capB u hu
  have innerC : ∀u∈xs, U u=true → innerDegree xs C U u≤c := by
    intro u _ hU
    have hu : u∈us := by simpa [U, cleanSelector] using hU
    rw [innerDegree_partition us ts C u nd]
    exact capC u hu
  have usize : size xs U=m := CliqueFirstRank128.clean_selector_size us ts nd
  have tsize : size xs (fun a => !U a)=t := CliqueFirstRank128.complement_selector_size us ts nd
  have dirtySize : t≤2*e := dirty_vertex_bound us ts B C dirty
  have degrees := clean_degrees_at_reference xs B C U v nd hvx hUv symB symC cleanU
  have disB : ∀a∈xs, U a=true → HB a=false := by
    intro a ha hU
    simp [HB, highSet, degrees.1 a ha hU]
  have avg := clean_degree_product_average xs B C U HB e b c r hb0 hc hr symB nnB nnC
    cleanU disB degrees.1 innerB innerC ratioB
    (fun a _ hH => high_false_degree xs B v a hH) (by rw [tsize]; exact dirtySize)
  rw [usize] at avg
  have total := total_with_degree_product xs B C U W r s nd hr hs symB nnB nnC
    (fun a _ hW => (high_complement_degree_caps xs B C v a hW).1)
    (fun a _ hW => (high_complement_degree_caps xs B C v a hW).2)
  rw [usize, tsize] at total
  have rank := compressed_total_rank xs B C U H W binB binC (by intro a _; rfl) cleanU
  rw [usize] at rank
  have kcap := (partition_high_core_caps us ts B C v w nd hv hw hn clean symB symC diagB diagC
    binB binC (by rw [maxB]; exact hb) (by rw [maxB, maxC]; exact hbc)).1
  rw [maxB] at kcap
  have support := (partition_high_support_charges us ts B C v w nd hv hw clean symB symC binB binC).1
  rw [maxC] at support
  have hm : 0≤m := Int.natCast_nonneg us.length
  have ht : 0≤t := Int.natCast_nonneg ts.length
  have hD : 0≤D := isum_nonneg xs _ (by
    intro u _
    exact Int.mul_nonneg (Int.mul_nonneg (mask_nonneg U u) (innerDegree_nonneg xs B U u nnB))
      (innerDegree_nonneg xs C U u nnC))
  have hK := size_nonneg xs H
  have qnonneg := Int.mul_nonneg hr hs
  have hT : 0≤m+D+t*r*s := by have h := Int.mul_nonneg ht qnonneg; grind
  have rankTotal := Int.le_trans rank (Int.mul_le_mul_of_nonneg_left total (show 0≤size xs H+1 by omega))
  have first := Int.mul_le_mul_of_nonneg_right rankTotal hb0
  have second := Int.mul_le_mul_of_nonneg_right kcap hT
  have third := Int.mul_le_mul_of_nonneg_left
    (Int.mul_le_mul_of_nonneg_right dirtySize qnonneg) (show 0≤3*e by omega)
  have cleared : m*m*b≤3*e*m+3*e*D+6*e*e*r*s := by grind
  have finalScale := Int.mul_le_mul_of_nonneg_right cleared (Int.mul_nonneg hr hc)
  have avgScale := Int.mul_le_mul_of_nonneg_right avg (Int.mul_nonneg (show 0≤3*e by omega) hc)
  have supportScale := Int.mul_le_mul_of_nonneg_right support
    (Int.mul_nonneg (Int.mul_nonneg (show 0≤6*e by omega) hb0) hm)
  change m*m*b*r*c≤3*e*m*r*c+6*e*e*b*m+12*e*e*b*c*c*r+6*e*e*r*r*s*c
  grind

end CliqueAverageTotal128

#print axioms CliqueAverageTotal128.clean_core_internal_count
#print axioms CliqueAverageTotal128.total_with_degree_product
#print axioms CliqueAverageTotal128.clean_degree_product_average
#print axioms CliqueAverageTotal128.partition_averaged_total_bound

/- END CliqueAverageTotal128.lean -/

/- BEGIN CliqueThreeFourthsScalar128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 16000000

namespace CliqueThreeFourthsScalar128
open CliqueSevenTenthsScalar128 CliqueFiveSeventhsScalar128

theorem averaged_trace_cube (e m r s b c : Int)
    (he : 1≤e) (hm : 96*e≤m) (hr : 1≤r) (hb : 1≤b) (hc : 1≤c)
    (degree : m≤5*e*r) (core : c*r≤4*e) (smallDegree : m≤12*e*c)
    (count : m*r*s≤400*e^2*b)
    (trace : m*m*b*r*c≤3*e*m*r*c+6*e*e*b*m+12*e*e*b*c*c*r+6*e*e*r*r*s*c) :
    m^3≤6000*e^4 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hr0 : 0≤r := by omega
  have hb0 : 0≤b := by omega
  have hc0 : 0≤c := by omega
  have pair := Int.mul_le_mul degree smallDegree hm0
    (Int.mul_nonneg (show 0≤5*e by omega) hr0)
  have rc : m*m≤60*e^2*r*c := by grind
  have dc := Int.mul_le_mul_of_nonneg_right degree hc0
  have coreScale := Int.mul_le_mul_of_nonneg_left core (show 0≤5*e by omega)
  have mc : m*c≤20*e^2 := by grind
  have traced := Int.mul_le_mul_of_nonneg_right trace hm0
  have rcScale := Int.mul_le_mul_of_nonneg_left rc
    (show 0≤6*e^2*b from Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg he0)) hb0)
  have mcScale := Int.mul_le_mul_of_nonneg_left mc
    (show 0≤12*e^2*b*c*r from Int.mul_nonneg
      (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg he0)) hb0) hc0) hr0)
  have countScale := Int.mul_le_mul_of_nonneg_left count
    (show 0≤6*e^2*r*c from Int.mul_nonneg
      (Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg he0)) hr0) hc0)
  have mb := Int.mul_le_mul_of_nonneg_left hb hm0
  have first : 6*e≤m*b := by omega
  have firstScale := Int.mul_le_mul_of_nonneg_right first
    (show 0≤m*m*r*c from Int.mul_nonneg
      (Int.mul_nonneg (Int.mul_nonneg hm0 hm0) hr0) hc0)
  have positive : 0<b*r*c := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have cleared : m^3*(b*r*c)≤(6000*e^4)*(b*r*c) := by grind
  exact Int.le_of_mul_le_mul_right cleared positive

theorem bad_b_first_cube (e m b c : Int) (he : 1≤e) (hm : 1≤m) (hb : 1≤b) (hbc : b≤c)
    (smallDegree : m≤10*e*b) (first : m*b*c≤2592*e^2) : m^3≤259200*e^4 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have hb0 : 0≤b := by omega
  have square := Int.mul_self_le_mul_self hm0 smallDegree
  have multiplied := Int.mul_le_mul_of_nonneg_right square hm0
  have p := internal_square_first e m b c hm0 hb0 hbc first
  have scaled := Int.mul_le_mul_of_nonneg_left p
    (show 0≤100*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  grind

theorem bad_b_second_cube (e m b : Int) (he : 1≤e) (hm : e≤m)
    (smallDegree : m≤10*e*b) (second : m^2*b^2≤3456*e^3) :
    m^3≤345600*e^4 := by
  have he0 : 0≤e := by omega
  have hm0 : 0≤m := by omega
  have square := Int.mul_self_le_mul_self hm0 smallDegree
  have multiplied := Int.mul_le_mul_of_nonneg_right square (Int.pow_nonneg hm0 : 0≤m^2)
  have scaled := Int.mul_le_mul_of_nonneg_left second
    (show 0≤100*e^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg he0))
  have fourth : m^4≤345600*e^5 := by grind
  have lower := Int.mul_le_mul_of_nonneg_right hm (Int.pow_nonneg hm0 : 0≤m^3)
  have cleared : m^3*e≤(345600*e^4)*e := by grind
  exact Int.le_of_mul_le_mul_right cleared (by omega)

theorem three_fourths_transfer (e m t n : Int)
    (he : 1≤e) (hm : 96*e≤m) (ht : t≤2*e) (hn : n=m+t) (hn0 : 0≤n)
    (bound : m^3≤345600*e^4) : n^3≤100^3*e^4 := by
  have he0 : 0≤e := by omega
  have five : 5*n≤6*m := by omega
  have power := power_le (5*n) (6*m) 3 (by omega) five
  have scaled := Int.mul_le_mul_of_nonneg_left bound (show (0:Int)≤6^3 by decide)
  have e4 := Int.pow_nonneg he0 (m:=4)
  have cleared : (5^3)*n^3≤(5^3)*(100^3*e^4) := by grind
  exact Int.le_of_mul_le_mul_left cleared (by decide)

theorem three_fourths_short (e n : Int) (he : 1≤e) (hn : 0≤n) (bound : n≤98*e) :
    n^3≤100^3*e^4 := by
  have he0 : 0≤e := by omega
  have first := power_le n (100*e) 3 hn (by omega)
  have scaled := Int.mul_le_mul_of_nonneg_left he
    (Int.mul_nonneg (show (0:Int)≤100^3 by decide) (Int.pow_nonneg he0 : 0≤e^3))
  grind

end CliqueThreeFourthsScalar128

#print axioms CliqueThreeFourthsScalar128.averaged_trace_cube
#print axioms CliqueThreeFourthsScalar128.bad_b_second_cube
#print axioms CliqueThreeFourthsScalar128.three_fourths_transfer

/- END CliqueThreeFourthsScalar128.lean -/

/- BEGIN CliqueThreeFourths128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 16000000

namespace CliqueThreeFourths128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFinal128 CliqueComplete128 CliqueCleanDegree128
open CliqueDenseDegree128 CliqueGoodCore128 CliqueSevenTenthsScalar128 CliqueSevenTenthsBridge128
open CliqueFiveSeventhsScalar128 CliqueRefinedTotal128
open CliqueThreeFourthsScalar128 CliqueAverageTotal128
variable {V : Type} [DecidableEq V]

/-- Positive oriented branch of the unrestricted three-fourths theorem.
All graph inequalities, good-set counts, and numerical alternatives are
derived from the literal graph hypotheses inside this theorem. -/
theorem partition_oriented_three_fourths_bound
    (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us++ts).Nodup) (hv : v∈us) (hw : w∈us) (hn : (us++ts).length%4≠1)
    (symB : ∀ i j, B i j=B j i) (symC : ∀ i j, C i j=C j i)
    (diagB : ∀ i, B i i=0) (diagC : ∀ i, C i i=0)
    (binB : ∀ i j, B i j=0 ∨ B i j=1) (binC : ∀ i j, C i j=0 ∨ C i j=1)
    (clean : ∀ u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀ u∈ts, ∃ a∈us++ts, err (us++ts) B C u a≠0 ∨ err (us++ts) B C a u≠0)
    (capB : ∀ u∈us, deg us B u≤b) (capC : ∀ u∈us, deg us C u≤c)
    (maxB : deg us B v=b) (maxC : deg us C w=c)
    (hb : 1≤b) (hbc : b≤c) :
    ((us++ts).length : Int)^3≤100^3*(hammingError (us++ts) B C)^4 := by
  let e := hammingError (us++ts) B C
  let m := (us.length : Int)
  let t := (ts.length : Int)
  let n := ((us++ts).length : Int)
  let r := deg (us++ts) B v
  let s := deg (us++ts) C v
  let q := r*s
  have hvx : v∈us++ts := List.mem_append_left ts hv
  have positive := clean_positive_data (us++ts) B C v nd hvx hn symB symC diagB diagC
    binB binC (clean v hv)
  have he : 1≤e := positive.1
  have hr : 1≤r := positive.2.1
  have hs : 1≤s := positive.2.2
  have he0 : 0≤e := by omega
  have hr0 : 0≤r := by omega
  have hs0 : 0≤s := by omega
  have hc : 1≤c := by omega
  have hm : 1≤m := by
    have hlen := List.length_pos_of_mem hv
    dsimp [m]
    omega
  have hm0 : 0≤m := by omega
  have ht0 : 0≤t := Int.natCast_nonneg ts.length
  have hn0 : 0≤n := Int.natCast_nonneg (us++ts).length
  have lengthEq : n=m+t := by simp only [n,m,t,List.length_append,Int.natCast_add]
  have dirtySize : t≤2*e := dirty_vertex_bound us ts B C dirty
  have mlen : m≤n := by omega
  have old := clique_hamming_cubic (us++ts) B C nd hn symB symC diagB diagC binB binC
  have lowerSquare := Int.mul_self_le_mul_self hm0 mlen
  have global : m*m≤10000*e*e*e := by
    change n*n≤10000*e*e*e at old
    exact Int.le_trans lowerSquare old
  have degrees := clique_clean_degree_bounds (us++ts) B C v nd hvx hn
    symB symC diagB diagC binB binC (clean v hv)
  have degreeR : m≤5*e*r := Int.le_trans mlen degrees.1
  have degreeS : m≤5*e*s := Int.le_trans mlen degrees.2
  have degreeErrors := full_degree_error_bounds us ts B C v w b c nd hv hw hn
    symB symC diagB diagC binB binC clean dirty capB capC maxB maxC
  have core : c*r≤4*e := degreeErrors.2.2
  have e4 : 0≤e^4 := Int.pow_nonneg he0
  by_cases long : 96*e≤m
  · have me : e≤m := by omega
    have bound : m^3≤345600*e^4 := by
      by_cases small : m≤2*(e+1+q)
      · have qlarge : 8*e≤q := by omega
        have qm : m≤4*q := by omega
        have refined0 := partition_clean_degree_product_bound us ts B C v w b c nd hv hw hn
          symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc long qlarge
        have refined : m*m*q≤9216*e^4 := by
          change m*m*q≤9216*e*e*e*e at refined0
          grind
        have scaled := Int.mul_le_mul_of_nonneg_left qm (Int.mul_nonneg hm0 hm0)
        grind
      · have large : 2*(e+1+r*s)<m := by change ¬m≤2*(e+1+r*s) at small; omega
        have short : 12*e<m := by omega
        by_cases ratioB : 2*b≤r
        · have count : m*r*s≤400*e^2*b := by
            by_cases ratioC : 2*c≤s
            · have long64 : 64*e≤m := by omega
              have count0 := partition_good_core_product us ts B C v w b c nd hv hw hn
                symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc ratioB ratioC long64
              change m*r*s≤400*e*e*b at count0
              grind
            · have halfC : s≤2*c := by omega
              have one0 := partition_one_sided_half_bound us ts B C v w b c nd hv hw hn
                symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hc long ratioB
              change m*r*c≤96*e*e*b at one0
              have scaled := Int.mul_le_mul_of_nonneg_left halfC (Int.mul_nonneg hm0 hr0)
              have e2b : 0≤e^2*b := Int.mul_nonneg (Int.pow_nonneg he0) (by omega)
              grind
          have trace0 := partition_refined_total_bound us ts B C v w b c nd hv hw hn
            symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hbc
          have trace : m*m*b≤6*e*b*c*m+6*e*e*r*s := trace0
          have refinedAlt := refined_count_alternative e m r s b c he0 hm0 hb trace count
          rcases refinedAlt with smallDegree | cube
          · have average0 := partition_averaged_total_bound us ts B C v w b c nd hv hw hn
              symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hbc ratioB
            have average : m*m*b*r*c≤3*e*m*r*c+6*e*e*b*m+
                12*e*e*b*c*c*r+6*e*e*r*r*s*c := average0
            have h := averaged_trace_cube e m r s b c he long hr hb hc degreeR core smallDegree count average
            grind
          · grind
        · have alternative := partition_large_weighted_alternative us ts B C v w b c
            nd hv hw hn symB symC diagB diagC binB binC clean dirty capB capC maxB maxC hb hbc large short
          change m*b*c≤2592*e^2 ∨ m^2*b^2≤3456*e^3 at alternative
          have halfB : r≤2*b := by omega
          have scaled := Int.mul_le_mul_of_nonneg_left halfB (show 0≤5*e by omega)
          have smallDegree : m≤10*e*b := by grind
          rcases alternative with first | second
          · have h := bad_b_first_cube e m b c he hm hb hbc smallDegree first
            grind
          · exact bad_b_second_cube e m b he me smallDegree second
    exact three_fourths_transfer e m t n he long dirtySize lengthEq hn0 bound
  · exact three_fourths_short e n he hn0 (by omega)

end CliqueThreeFourths128

#print axioms CliqueThreeFourths128.partition_oriented_three_fourths_bound

/- END CliqueThreeFourths128.lean -/

/- BEGIN CliqueThreeFourthsComplete128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueThreeFourthsComplete128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
open CliqueBlock128 CliqueFirstRank128 CliqueFinal128 CliquePartition128
open CliqueThreeFourthsScalar128
variable {V : Type} [DecidableEq V]

def OrientedPartitionThreeFourths (us ts : List V) : Prop :=
  ∀ (B C : V → V → Int) (v w : V) (b c : Int),
    (us++ts).Nodup → (us++ts).length % 4 ≠ 1 →
    (∀i j, B i j=B j i) → (∀i j, C i j=C j i) →
    (∀i, B i i=0) → (∀i, C i i=0) →
    (∀i j, B i j=0 ∨ B i j=1) → (∀i j, C i j=0 ∨ C i j=1) →
    (∀u∈us, CleanAt (us++ts) B C u) →
    (∀u∈ts, ∃z∈us++ts, err (us++ts) B C u z≠0 ∨ err (us++ts) B C z u≠0) →
    v∈us → w∈us →
    (∀u∈us, deg us B u≤b) → (∀u∈us, deg us C u≤c) →
    deg us B v=b → deg us C w=c → 1≤b → b≤c →
    ((us++ts).length : Int)^3 ≤ 100^3*(hammingError (us++ts) B C)^4

theorem empty_clean_three_fourths (ts : List V) (B C : V → V → Int)
    (dirty : ∀u∈ts, ∃v∈ts, err ts B C u v≠0 ∨ err ts B C v u≠0) :
    (ts.length : Int)^3 ≤ 100^3*(hammingError ts B C)^4 := by
  have he := hamming_nonneg ts B C
  have ht := dirty_vertex_bound [] ts B C (by simpa using dirty)
  simp only [List.nil_append] at ht
  by_cases hz : hammingError ts B C=0
  · rw [hz] at ht
    have hn : (ts.length : Int)=0 := by omega
    simp [hz, hn]
  · exact three_fourths_short (hammingError ts B C) (ts.length : Int)
      (by omega) (Int.natCast_nonneg ts.length) (by omega)

/-- All empty, zero-product, maximum-extraction and orientation cases. -/
theorem partition_three_fourths_of_oriented
    (us ts : List V) (oriented : OrientedPartitionThreeFourths us ts)
    (B C : V → V → Int)
    (nd : (us++ts).Nodup) (hn : (us++ts).length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1)
    (clean : ∀u∈us, CleanAt (us++ts) B C u)
    (dirty : ∀u∈ts, ∃z∈us++ts, err (us++ts) B C u z≠0 ∨ err (us++ts) B C z u≠0) :
    ((us++ts).length : Int)^3 ≤ 100^3*(hammingError (us++ts) B C)^4 := by
  by_cases hempty : us=[]
  · subst us
    simpa using empty_clean_three_fourths ts B C (by simpa using dirty)
  · obtain ⟨v, hv, w, hw, capB, capC⟩ := exists_internal_maxima us B C hempty
    let b := deg us B v
    let c := deg us C w
    have hb0 : 0≤b := isum_nonneg us (B v) (fun u _ => boolean_nonneg B binB v u)
    have hc0 : 0≤c := isum_nonneg us (C w) (fun u _ => boolean_nonneg C binC w u)
    have he := (clean_positive_data (us++ts) B C v nd (List.mem_append_left ts hv)
      hn symB symC diagB diagC binB binC (clean v hv)).1
    by_cases hzero : b*c=0
    · have first := partition_first_rank_bound us ts B C b c nd hb0 hc0 symB symC binB binC clean capB capC
      rw [hzero] at first
      have ht := dirty_vertex_bound us ts B C dirty
      have hnlen : ((us++ts).length : Int)=(us.length : Int)+(ts.length : Int) := by simp
      apply three_fourths_short (hammingError (us++ts) B C) ((us++ts).length : Int) he
        (Int.natCast_nonneg _)
      simp only [Int.add_zero, Int.mul_one] at first
      omega
    · have hb : 1≤b := by
        by_cases hz : b=0
        · simp [hz] at hzero
        · omega
      have hc : 1≤c := by
        by_cases hz : c=0
        · simp [hz] at hzero
        · omega
      by_cases horder : b≤c
      · exact oriented B C v w b c nd hn symB symC diagB diagC binB binC
          clean dirty hv hw capB capC rfl rfl hb horder
      · have cleanSwap := clean_transpose_block us ts B C symB symC clean
        have dirtySwap : ∀u∈ts, ∃z∈us++ts,
            err (us++ts) C B u z≠0 ∨ err (us++ts) C B z u≠0 := by
          intro u hu
          obtain ⟨z, hz, hez⟩ := dirty u hu
          refine ⟨z, hz, ?_⟩
          rw [err_transpose (us++ts) B C u z symB symC,
            err_transpose (us++ts) B C z u symB symC]
          exact hez.symm
        have h := oriented C B w v c b nd hn symC symB diagC diagB binC binB
          cleanSwap dirtySwap hw hv capC capB rfl rfl hc (by omega)
        rw [hamming_transpose (us++ts) B C symB symC] at h
        exact h

theorem arbitrary_three_fourths_of_oriented
    (xs : List V) (B C : V → V → Int)
    (oriented : OrientedPartitionThreeFourths (cleanVertices xs B C) (dirtyVertices xs B C))
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1) :
    (xs.length : Int)^3 ≤ 100^3*(hammingError xs B C)^4 := by
  have h := partition_three_fourths_of_oriented (cleanVertices xs B C) (dirtyVertices xs B C)
    oriented B C (canonical_nodup xs B C nd)
    (by change (canonicalReorder xs B C).length % 4 ≠ 1; rw [canonical_length]; exact hn)
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
  change ((canonicalReorder xs B C).length : Int)^3 ≤
    100^3*(hammingError (canonicalReorder xs B C) B C)^4 at h
  simpa only [canonical_length, canonical_hammingError] using h

/-- Full unrestricted three-quarters clique Hamming lower bound, with no
    partition, degree, core, rank, support, or scalar premise. -/
theorem clique_hamming_three_fourths
    (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=0) (diagC : ∀i, C i i=0)
    (binB : ∀i j, B i j=0 ∨ B i j=1) (binC : ∀i j, C i j=0 ∨ C i j=1) :
    (xs.length : Int)^3 ≤ 100^3*(hammingError xs B C)^4 := by
  apply arbitrary_three_fourths_of_oriented xs B C ?_ nd hn symB symC diagB diagC binB binC
  intro D E v w b c nd' hn' symD symE diagD diagE binD binE clean dirty
    hv hw capD capE maxD maxE hb hbc
  exact CliqueThreeFourths128.partition_oriented_three_fourths_bound
    (cleanVertices xs B C) (dirtyVertices xs B C) D E v w b c
    nd' hv hw hn' symD symE diagD diagE binD binE clean dirty capD capE maxD maxE hb hbc

end CliqueThreeFourthsComplete128

#print axioms CliqueThreeFourthsComplete128.empty_clean_three_fourths
#print axioms CliqueThreeFourthsComplete128.partition_three_fourths_of_oriented
#print axioms CliqueThreeFourthsComplete128.arbitrary_three_fourths_of_oriented
#print axioms CliqueThreeFourthsComplete128.clique_hamming_three_fourths

/- END CliqueThreeFourthsComplete128.lean -/

/- BEGIN CliqueThreeFourthsGraph128.lean -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueThreeFourthsGraph128
open MPFClique14 CliqueReciprocityDirector CliqueCover128 CliqueGraph128
open CliqueThreeFourthsComplete128

/-- Fully verified unrestricted clique approximation theorem in the
    original graph language. Products are ordinary Nat matrix products;
    each erroneous ordered matrix position counts once, including diagonal. -/
theorem simple_undirected_clique_error_three_fourths
    (n : Nat) (B C : Adjacency n) (hn : n % 4 ≠ 1)
    (symB : ∀i j, B i j=B j i) (symC : ∀i j, C i j=C j i)
    (diagB : ∀i, B i i=false) (diagC : ∀i, C i i=false) :
    n^3 ≤ 100^3*(orderedErrorCount B C)^4 := by
  have symBI : ∀i j, intAdj B i j=intAdj B j i := by
    intro i j
    simp only [intAdj, symB i j]
  have symCI : ∀i j, intAdj C i j=intAdj C j i := by
    intro i j
    simp only [intAdj, symC i j]
  have diagBI : ∀i, intAdj B i i=0 := by intro i; simp [intAdj, bit, diagB i]
  have diagCI : ∀i, intAdj C i i=0 := by intro i; simp [intAdj, bit, diagC i]
  have h := clique_hamming_three_fourths (List.finRange n) (intAdj B) (intAdj C)
    (List.nodup_finRange n) (by simpa using hn) symBI symCI diagBI diagCI
    (intAdj_binary B) (intAdj_binary C)
  rw [← orderedErrorCount_cast B C] at h
  have cast : ((n^3 : Nat) : Int) ≤ ((100^3*(orderedErrorCount B C)^4 : Nat) : Int) := by
    simpa using h
  exact Int.ofNat_le.mp cast

end CliqueThreeFourthsGraph128

#check CliqueThreeFourthsGraph128.simple_undirected_clique_error_three_fourths
#print axioms CliqueThreeFourthsGraph128.simple_undirected_clique_error_three_fourths

/- END CliqueThreeFourthsGraph128.lean -/

/- Exact public endpoint and axiom audit; no theorem proof-term display. -/
#check CliqueThreeFourthsGraph128.simple_undirected_clique_error_three_fourths
#print axioms CliqueThreeFourthsGraph128.simple_undirected_clique_error_three_fourths
