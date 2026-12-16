import Std

namespace GridCritical50

/-! Combinatorial core of canonical geometric-word length extension and
    bounded-run amplification. The finite automaton/Perron and permuton
    analytic bridges are proved in the accompanying manuscript. -/

section Extend
variable {S A : Type} [DecidableEq S]

def run (step : S → A → S) (s : S) : List A → S
  | [] => s
  | a :: w => run step (step s a) w

def extend (step : S → A → S) (k : Nat) (s : S) : List A → List A
  | [] => []
  | a :: w => if step s a = s then a :: (List.replicate k a ++ w)
              else a :: extend step k (step s a) w

def contract (step : S → A → S) (k : Nat) (s : S) : List A → List A
  | [] => []
  | a :: w => if step s a = s then a :: w.drop k
              else a :: contract step k (step s a) w

def HasLoop (step : S → A → S) (s : S) : List A → Prop
  | [] => False
  | a :: w => step s a = s ∨ HasLoop step (step s a) w

theorem contract_extend (step : S → A → S) (k : Nat) (s : S) (w : List A) :
    contract step k s (extend step k s w) = w := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    by_cases h : step s a = s
    · simp [extend, contract, h]
    · simp [extend, contract, h, ih]

theorem extend_injective (step : S → A → S) (k : Nat) (s : S) (u v : List A)
    (h : extend step k s u = extend step k s v) : u = v := by
  have h' := congrArg (contract step k s) h
  simpa only [contract_extend] using h'

omit [DecidableEq S] in
theorem run_replicate_loop (step : S → A → S) (s : S) (a : A)
    (h : step s a = s) (k : Nat) : run step s (List.replicate k a) = s := by
  induction k with
  | zero => rfl
  | succ k ih => simp [List.replicate_succ, run, h, ih]

omit [DecidableEq S] in
theorem run_append (step : S → A → S) (s : S) (u v : List A) :
    run step s (u ++ v) = run step (run step s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons a u ih => simpa [run] using ih (step s a)

theorem run_extend (step : S → A → S) (k : Nat) (s : S) (w : List A) :
    run step s (extend step k s w) = run step s w := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    by_cases h : step s a = s
    · simp [extend, run, h, run_append, run_replicate_loop step s a h k]
    · simp [extend, run, h, ih]

theorem extend_length (step : S → A → S) (k : Nat) (s : S) (w : List A)
    (h : HasLoop step s w) : (extend step k s w).length = w.length + k := by
  induction w generalizing s with
  | nil => simp [HasLoop] at h
  | cons a w ih =>
    by_cases e : step s a = s
    · simp [extend, e]; omega
    · have h' : HasLoop step (step s a) w := by simpa [HasLoop,e] using h
      simp [extend,e,ih _ h']; omega

omit [DecidableEq S] in
theorem loopfree_rank (step : S → A → S) (rank : S → Nat)
    (inc : ∀ s a, step s a ≠ s → rank s < rank (step s a))
    (s : S) (w : List A) (h : ¬ HasLoop step s w) :
    rank s + w.length ≤ rank (run step s w) := by
  induction w generalizing s with
  | nil => simp [run]
  | cons a w ih =>
    have e : step s a ≠ s := fun e => h (Or.inl e)
    have h' : ¬ HasLoop step (step s a) w := fun h' => h (Or.inr h')
    have h1 := inc s a e
    have h2 := ih (step s a) h'
    simp [run]; omega

omit [DecidableEq S] in
theorem long_word_has_loop (step : S → A → S) (rank : S → Nat) (B : Nat)
    (inc : ∀ s a, step s a ≠ s → rank s < rank (step s a))
    (bd : ∀ s, rank s ≤ B) (s : S) (w : List A) (h : B < w.length) :
    HasLoop step s w := by
  apply Classical.byContradiction
  intro hn
  have hr := loopfree_rank step rank inc s w hn
  have hb := bd (run step s w)
  omega

end Extend

/- The bad-letter flag of the lexicographic trace normal form: a is
   forbidden after a prefix iff some larger letter in that prefix can
   move past every intervening letter independent of a. -/
section Trace
variable {A : Type}
def flagStep (indep lt : A → A → Bool) (flags : A → Bool) (c : A) : A → Bool :=
  fun a => if indep a c then flags a || lt a c else false

theorem flagStep_idem (indep lt : A → A → Bool) (flags : A → Bool) (c : A) :
    flagStep indep lt (flagStep indep lt flags c) c = flagStep indep lt flags c := by
  funext a
  unfold flagStep
  cases indep a c <;> cases flags a <;> cases lt a c <;> rfl

theorem repeated_letter_allowed (indep lt : A → A → Bool)
    (irref : ∀ a, indep a a = false) (flags : A → Bool) (c : A) :
    flagStep indep lt flags c c = false := by simp [flagStep,irref]

def NormalFrom (indep lt : A → A → Bool) (flags : A → Bool) : List A → Prop
  | [] => True
  | c :: w => flags c = false ∧ NormalFrom indep lt (flagStep indep lt flags c) w

def flagRun (indep lt : A → A → Bool) (flags : A → Bool) : List A → A → Bool
  | [] => flags
  | c :: w => flagRun indep lt (flagStep indep lt flags c) w

theorem normal_append (indep lt : A → A → Bool) (flags : A → Bool) (u v : List A) :
    NormalFrom indep lt flags (u ++ v) ↔
    NormalFrom indep lt flags u ∧ NormalFrom indep lt (flagRun indep lt flags u) v := by
  induction u generalizing flags with
  | nil => simp [NormalFrom, flagRun]
  | cons c u ih => simp [NormalFrom, flagRun, ih, and_assoc]

theorem normal_dup (indep lt : A → A → Bool) (irref : ∀ a, indep a a = false)
    (flags : A → Bool) (u v : List A) (c : A)
    (h : NormalFrom indep lt flags (u ++ c :: v)) :
    NormalFrom indep lt flags (u ++ c :: c :: v) := by
  rw [normal_append] at h ⊢
  rcases h with ⟨hu,hv⟩
  refine ⟨hu, ?_⟩
  simpa [NormalFrom, repeated_letter_allowed indep lt irref, flagStep_idem] using hv
end Trace

/- Earlier lexicographic coordinate memberships agree, and at the first
   differing coordinate the preferred gridding strictly contains the
   old membership. Any restriction keeping a marked point retains the
   witness. Coordinate predicates can be column then row predicates. -/
section Witness
variable {A : Type}
def Witness (live : A → Prop) (g h : Nat → A → Prop) (k : Nat) : Prop :=
  (∀ a, live a → ∀ j, j < k → (g j a ↔ h j a)) ∧
  (∀ a, live a → h k a → g k a) ∧
  (∃ a, live a ∧ g k a ∧ ¬ h k a)

theorem witness_restrict (live keep : A → Prop) (g h : Nat → A → Prop) (k : Nat)
    (hw : Witness live g h k) (hm : ∃ a, live a ∧ keep a ∧ g k a ∧ ¬ h k a) :
    Witness (fun a => live a ∧ keep a) g h k := by
  refine ⟨?_, ?_, ?_⟩
  · intro a ha j hj; exact hw.1 a ha.1 j hj
  · intro a ha hh; exact hw.2.1 a ha.1 hh
  · rcases hm with ⟨a,ha,hk,hg,hn⟩; exact ⟨a,⟨ha,hk⟩,hg,hn⟩

theorem witness_survives_one_twin_deletion (live : A → Prop)
    (g h : Nat → A → Prop) (k : Nat) (x y : A) (hxy : x ≠ y)
    (hw : Witness live g h k) :
    Witness (fun a => live a ∧ a ≠ x) g h k ∨
    Witness (fun a => live a ∧ a ≠ y) g h k := by
  classical
  rcases hw.2.2 with ⟨a,ha,hg,hn⟩
  by_cases hx : a = x
  · right
    apply witness_restrict live (fun a => a ≠ y) g h k hw
    exact ⟨a,ha,fun hy => hxy (hx.symm.trans hy),hg,hn⟩
  · left
    apply witness_restrict live (fun a => a ≠ x) g h k hw
    exact ⟨a,ha,hx,hg,hn⟩
end Witness

/- A repeated letter's right languages form an inclusion chain after a
   safe transition. Repeated state in such a chain forces a self-loop
   in a residual-minimal automaton. This lemma works directly with
   predicates instead of taking their quotient. -/
section Residual
variable {Q A : Type}
def ResidualLe (accept : Q → List A → Prop) (q r : Q) : Prop :=
  ∀ w, accept q w → accept r w

theorem chain_antisym (accept : Q → List A → Prop)
    (minimal : ∀ q r, ResidualLe accept q r → ResidualLe accept r q → q = r)
    (q r s : Q) (hqr : ResidualLe accept q r) (hrs : ResidualLe accept r s)
    (hs : s = q) : q = r := by
  subst s
  exact minimal q r hqr hrs

theorem repeated_chain_adjacent_eq (accept : Q → List A → Prop)
    (minimal : ∀ q r, ResidualLe accept q r → ResidualLe accept r q → q = r)
    (seq : Nat → Q) (mono : ∀ i j, i ≤ j → ResidualLe accept (seq i) (seq j))
    (i j : Nat) (hij : i < j) (hrep : seq i = seq j) : seq i = seq (i+1) := by
  apply minimal
  · exact mono i (i+1) (by omega)
  · have h := mono (i+1) j (by omega)
    rwa [← hrep] at h
end Residual

/- Run amplification: each original positive run has length <= B. An
   inflated run adds exactly B copies. Threshold decoding recovers both
   the original length and the chosen flag; no counting ambiguity. -/
section Runs

def inflate (B : Nat) (p : Nat × Bool) : Nat := p.1 + if p.2 then B else 0

def decode (B k : Nat) : Nat × Bool := if B < k then (k-B,true) else (k,false)

theorem decode_inflate (B : Nat) (p : Nat × Bool) (hp : 0 < p.1 ∧ p.1 ≤ B) :
    decode B (inflate B p) = p := by
  rcases p with ⟨l,b⟩
  cases b <;> simp [inflate,decode] at * <;> omega

theorem decode_vector (B : Nat) (ps : List (Nat × Bool))
    (hp : ∀ p ∈ ps, 0 < p.1 ∧ p.1 ≤ B) :
    (ps.map (inflate B)).map (decode B) = ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have h := hp p (by simp)
    have ht : ∀ q ∈ ps, 0 < q.1 ∧ q.1 ≤ B := fun q hq => hp q (by simp [hq])
    simp [decode_inflate B p h, ih ht]

theorem inflate_vector_injective (B : Nat) (u v : List (Nat × Bool))
    (hu : ∀ p ∈ u, 0 < p.1 ∧ p.1 ≤ B) (hv : ∀ p ∈ v, 0 < p.1 ∧ p.1 ≤ B)
    (h : u.map (inflate B) = v.map (inflate B)) : u = v := by
  have hd := congrArg (List.map (decode B)) h
  simpa only [decode_vector B u hu, decode_vector B v hv] using hd

def flagCount : List (Nat × Bool) → Nat
  | [] => 0
  | p :: ps => (if p.2 then 1 else 0) + flagCount ps

theorem inflate_length_cost (B : Nat) (ps : List (Nat × Bool)) :
    (ps.map (inflate B)).sum = (ps.map Prod.fst).sum + B * flagCount ps := by
  induction ps with
  | nil => simp [flagCount]
  | cons p ps ih =>
    rcases p with ⟨l,b⟩
    cases b <;> simp [inflate,flagCount,ih,Nat.mul_add] <;> omega
end Runs

#print axioms contract_extend
#print axioms extend_injective
#print axioms run_extend
#print axioms extend_length
#print axioms long_word_has_loop
#print axioms flagStep_idem
#print axioms normal_dup
#print axioms witness_survives_one_twin_deletion
#print axioms repeated_chain_adjacent_eq
#print axioms decode_inflate
#print axioms inflate_vector_injective
#print axioms inflate_length_cost
end GridCritical50
