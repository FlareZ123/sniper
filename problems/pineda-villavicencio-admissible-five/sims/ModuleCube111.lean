import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ModuleCube111

def RowModule {n : Nat} (B : Fin n → Fin n → Bool)
    (S removed : Fin n → Bool) : Prop :=
  ∀ i j k, S i = true → S j = true → S k = false → removed k = false → B i k = B j k

def DeletedModule {n : Nat} (B : Fin n → Fin n → Bool)
    (S : Fin n → Bool) (u : Fin n) : Prop :=
  RowModule B S (fun k => decide (k = u))

-- A common outside assignment exists exactly when the selected rows are a module.
-- In the cube construction these are exactly the fixed bits of every collapsed
-- edge E_i, outside the free coordinates S union {u}.
theorem module_iff_common_word {n : Nat} (B : Fin n → Fin n → Bool)
    (S : Fin n → Bool) (u : Fin n) (hne : ∃ i, S i = true) :
    DeletedModule B S u ↔
      ∃ w : Fin n → Bool, ∀ i k, S i = true → S k = false → k ≠ u → B i k = w k := by
  constructor
  · intro hm
    obtain ⟨i0, hi0⟩ := hne
    refine ⟨B i0, ?_⟩
    intro i k hi hk hku
    exact hm i i0 k hi hi0 hk (by simp [hku])
  · rintro ⟨w, hw⟩ i j k hi hj hk hku
    have hu : k ≠ u := by simpa using hku
    exact (hw i k hi hk hu).trans (hw j k hj hk hu).symm

-- A triple of rows indistinguishable outside a deleted column always yields a
-- pair indistinguishable after deleting one of the triple's columns.
theorem three_bits_pair (a b c : Bool) : a = b ∨ a = c ∨ b = c := by
  cases a <;> cases b <;> cases c <;> decide

theorem triple_module_gives_pair {n : Nat} (B : Fin n → Fin n → Bool)
    (a b c u : Fin n)
    (_hab : a ≠ b) (_hac : a ≠ c) (_hbc : b ≠ c)
    (_hau : a ≠ u) (_hbu : b ≠ u) (_hcu : c ≠ u)
    (h : DeletedModule B (fun k => decide (k = a ∨ k = b ∨ k = c)) u) :
    DeletedModule B (fun k => decide (k = a ∨ k = b)) c ∨
    DeletedModule B (fun k => decide (k = a ∨ k = c)) b ∨
    DeletedModule B (fun k => decide (k = b ∨ k = c)) a := by
  have pairStep (p q r : Fin n) (hp : p = a ∨ p = b ∨ p = c)
      (hq : q = a ∨ q = b ∨ q = c)
      (hcover : ∀ k, k = a ∨ k = b ∨ k = c → k = p ∨ k = q ∨ k = r)
      (heq : B p u = B q u) :
      DeletedModule B (fun k => decide (k = p ∨ k = q)) r := by
    intro i j k hi hj hk hr
    have hi' : i = p ∨ i = q := by simpa using hi
    have hj' : j = p ∨ j = q := by simpa using hj
    have hk' : ¬ (k = p ∨ k = q) := by simpa using hk
    have hr' : k ≠ r := by simpa using hr
    have hpkq : B p k = B q k := by
      by_cases hku : k = u
      · simpa [hku] using heq
      · apply h p q k (by simpa using hp) (by simpa using hq) _ (by simp [hku])
        simp only [decide_eq_false_iff_not]
        intro hs
        rcases hcover k hs with h1 | h2 | h3
        · exact hk' (Or.inl h1)
        · exact hk' (Or.inr h2)
        · exact hr' h3
    rcases hi' with hi' | hi' <;> rcases hj' with hj' | hj'
    · rw [hi', hj']
    · rw [hi', hj']; exact hpkq
    · rw [hi', hj']; exact hpkq.symm
    · rw [hi', hj']
  rcases three_bits_pair (B a u) (B b u) (B c u) with hab' | hac' | hbc'
  · exact Or.inl (pairStep a b c (Or.inl rfl) (Or.inr (Or.inl rfl)) (fun _ hk => hk) hab')
  · exact Or.inr (Or.inl (pairStep a c b (Or.inl rfl) (Or.inr (Or.inr rfl)) (by intro k hk; rcases hk with h1 | h2 | h3; exact Or.inl h1; exact Or.inr (Or.inr h2); exact Or.inr (Or.inl h3)) hac'))
  · exact Or.inr (Or.inr (pairStep b c a (Or.inr (Or.inl rfl)) (Or.inr (Or.inr rfl)) (by intro k hk; rcases hk with h1 | h2 | h3; exact Or.inr (Or.inr h1); exact Or.inl h2; exact Or.inr (Or.inl h3)) hbc'))

-- N I - J has no nonzero kernel on a proper principal block.  Formulate
-- the row equations directly over integers; the same algebra works over R.
theorem proper_block_constant (N t c : Int) (hlt : t < N)
    (h : N*c = t*c) : c = 0 := by
  have hz : (N-t)*c = 0 := by
    rw [Int.sub_mul, h, Int.sub_self]
  rcases Int.mul_eq_zero.mp hz with hzero | hc
  · omega
  · exact hc

def mask {n : Nat} (s : Fin (2^n)) : Fin n → Bool := fun i => s.val.testBit i.val

def card {n : Nat} (s : Fin (2^n)) : Nat :=
  (List.range n).countP (fun i => s.val.testBit i)

def B6 (i j : Fin 6) : Bool :=
  ([50,41,24,6,5,3] : List Nat)[i.val]!.testBit j.val

def IsPrime {n : Nat} (B : Fin n → Fin n → Bool) : Prop :=
  ∀ s : Fin (2^n), 2 ≤ card s → card s < n → ¬ RowModule B (mask s) (fun _ => false)

def HasDeletedModule {n : Nat} (B : Fin n → Fin n → Bool) (m : Nat) : Prop :=
  ∃ (u : Fin n) (s : Fin (2^n)), card s = m ∧ mask s u = false ∧ DeletedModule B (mask s) u

instance {n : Nat} (B : Fin n → Fin n → Bool) (S removed : Fin n → Bool) :
    Decidable (RowModule B S removed) := by unfold RowModule; infer_instance
instance {n : Nat} (B : Fin n → Fin n → Bool) (S : Fin n → Bool) (u : Fin n) :
    Decidable (DeletedModule B S u) := by unfold DeletedModule; infer_instance
instance {n : Nat} (B : Fin n → Fin n → Bool) : Decidable (IsPrime B) := by
  unfold IsPrime; infer_instance
instance {n : Nat} (B : Fin n → Fin n → Bool) (m : Nat) : Decidable (HasDeletedModule B m) := by
  unfold HasDeletedModule; infer_instance

theorem prime6 : IsPrime B6 := by decide
theorem deleted2 : HasDeletedModule B6 2 := by decide
theorem noDeleted3 : ¬ HasDeletedModule B6 3 := by decide
theorem noDeleted4 : ¬ HasDeletedModule B6 4 := by decide

def B6b (i j : Fin 6) : Bool :=
  ([14,41,51,18,36,13] : List Nat)[i.val]!.testBit j.val

theorem prime6b : IsPrime B6b := by decide
theorem deleted2b : HasDeletedModule B6b 2 := by decide
theorem deleted3b : HasDeletedModule B6b 3 := by decide
theorem noDeleted4b : ¬ HasDeletedModule B6b 4 := by decide

end ModuleCube111
#print axioms ModuleCube111.module_iff_common_word
#print axioms ModuleCube111.triple_module_gives_pair
#print axioms ModuleCube111.proper_block_constant
#print axioms ModuleCube111.prime6
#print axioms ModuleCube111.deleted2
#print axioms ModuleCube111.noDeleted3
#print axioms ModuleCube111.noDeleted4
#print axioms ModuleCube111.prime6b
#print axioms ModuleCube111.deleted2b
#print axioms ModuleCube111.deleted3b
#print axioms ModuleCube111.noDeleted4b
