import Std

namespace TwoValue

/-- Along a deletion recurrence, an intermediate count propagates. -/
theorem middle_step (k a b : Nat)
    (allowed : a + b = 0 ∨ a + b = 1 ∨ a + b = k)
    (lo : 2 ≤ a) (hi : a + 2 ≤ k) : 2 ≤ b ∧ b + 2 ≤ k := by
  omega

/-- A nonnegative count sequence eventually zero cannot contain an
    intermediate count if every adjacent sum is zero, one, or k. -/
theorem no_middle (g : Nat → Nat) (k N : Nat)
    (allowed : ∀ n, g n + g (n+1) = 0 ∨
      g n + g (n+1) = 1 ∨ g n + g (n+1) = k)
    (terminal : g N = 0) : ¬ (2 ≤ g 0 ∧ g 0 + 2 ≤ k) := by
  intro h
  have hn : ∀ n, 2 ≤ g n ∧ g n + 2 ≤ k := by
    intro n
    induction n with
    | zero => exact h
    | succ n ih => exact middle_step k (g n) (g (n+1)) (allowed n) ih.1 ih.2
  have hN := hn N
  omega

/-- With both sides outside the forbidden middle, the minority is at most 1. -/
theorem minority (k a b : Nat) (sum : a + b = k)
    (_ha : ¬ (2 ≤ a ∧ a + 2 ≤ k))
    (hb : ¬ (2 ≤ b ∧ b + 2 ≤ k)) : a ≤ 1 ∨ b ≤ 1 := by
  omega

def combineBit (m a b : Bool) : Bool :=
  if a != m || b != m then !m else m

/-- Combining two disjoint minority supports preserves coordinate sums. -/
theorem combine_sum (m a b : Bool) (disj : a = m ∨ b = m) :
    (combineBit m a b).toNat + m.toNat = a.toNat + b.toNat := by
  cases m <;> cases a <;> cases b <;> simp_all [combineBit, Bool.toNat]

/-- A row that is outside another pair must be the majority row whenever
    the two combined assignments coincide. -/
theorem outside_eq_majority {α ι : Type} (m : α → Bool) (row : ι → α → Bool)
    (disj : ∀ i j, i ≠ j → ∀ x, row i x = m x ∨ row j x = m x)
    (p q r s : ι) (hpr : p ≠ r) (hps : p ≠ s)
    (heq : ∀ x, combineBit (m x) (row p x) (row q x) =
                      combineBit (m x) (row r x) (row s x)) : row p = m := by
  funext x
  by_cases hp : row p x = m x
  · exact hp
  · have hr : row r x = m x := (disj p r hpr x).resolve_left hp
    have hs : row s x = m x := (disj p s hps x).resolve_left hp
    have he := heq x
    rw [hr, hs] at he
    cases hm : m x <;> cases hpx : row p x <;> cases hqx : row q x <;>
      simp_all [combineBit]

/-- Equal combined pairs can only be the same unordered pair, when rows
    are distinct and each coordinate has at most one minority. -/
theorem pair_injection {α ι : Type} [DecidableEq ι]
    (m : α → Bool) (row : ι → α → Bool)
    (hinj : Function.Injective row)
    (disj : ∀ i j, i ≠ j → ∀ x, row i x = m x ∨ row j x = m x)
    (p q r s : ι) (hpq : p ≠ q) (hrs : r ≠ s)
    (heq : ∀ x, combineBit (m x) (row p x) (row q x) =
                      combineBit (m x) (row r x) (row s x)) :
    (p = r ∧ q = s) ∨ (p = s ∧ q = r) := by
  have comm : ∀ (a b c : Bool), combineBit a b c = combineBit a c b := by
    intro a b c
    cases a <;> cases b <;> cases c <;> rfl
  have hsym : ∀ x, combineBit (m x) (row r x) (row s x) =
                      combineBit (m x) (row p x) (row q x) := fun x => (heq x).symm
  by_cases hpr : p = r
  · by_cases hqs : q = s
    · exact Or.inl ⟨hpr,hqs⟩
    · have hqr : q ≠ r := fun h => hpq (hpr.trans h.symm)
      have hsp : s ≠ p := fun h => hrs (hpr.symm.trans h.symm)
      have hsq : s ≠ q := Ne.symm hqs
      have hq : row q = m := outside_eq_majority m row disj q p r s hqr hqs
        (fun x => (comm (m x) (row q x) (row p x)).trans (heq x))
      have hs : row s = m := outside_eq_majority m row disj s r p q hsp hsq
        (fun x => (comm (m x) (row s x) (row r x)).trans (hsym x))
      exact False.elim (hqs (hinj (hq.trans hs.symm)))
  · by_cases hps : p = s
    · by_cases hqr : q = r
      · exact Or.inr ⟨hps,hqr⟩
      · have hqs : q ≠ s := fun h => hpq (hps.trans h.symm)
        have hrp : r ≠ p := Ne.symm hpr
        have hrq : r ≠ q := Ne.symm hqr
        have hq : row q = m := outside_eq_majority m row disj q p r s hqr hqs
          (fun x => (comm (m x) (row q x) (row p x)).trans (heq x))
        have hr : row r = m := outside_eq_majority m row disj r s p q hrp hrq hsym
        exact False.elim (hqr (hinj (hq.trans hr.symm)))
    · have hp : row p = m := outside_eq_majority m row disj p q r s hpr hps heq
      by_cases hrq : r = q
      · have hsp : s ≠ p := Ne.symm hps
        have hsq : s ≠ q := fun h => hrs (hrq.trans h.symm)
        have hs : row s = m := outside_eq_majority m row disj s r p q hsp hsq
          (fun x => (comm (m x) (row s x) (row r x)).trans (hsym x))
        exact False.elim (hps (hinj (hp.trans hs.symm)))
      · have hr : row r = m := outside_eq_majority m row disj r s p q (Ne.symm hpr) hrq hsym
        exact False.elim (hpr (hinj (hp.trans hr.symm)))

/-- The binomial pair count exceeds k for k>=4. -/
theorem pair_count (k : Nat) (h : 4 ≤ k) : k < k * (k-1) / 2 := by
  have hk : k - 1 ≥ 3 := by omega
  have hmul := Nat.mul_le_mul_left k hk
  omega

#print axioms no_middle
#print axioms minority
#print axioms combine_sum
#print axioms pair_injection
#print axioms pair_count
end TwoValue
