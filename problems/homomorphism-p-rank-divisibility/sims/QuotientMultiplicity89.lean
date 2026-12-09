import Std

namespace WangQuotientMultiplicity89

/-- Sum f(0) + ... + f(n-1), with the last summand exposed by recursion. -/
def sumRange : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n + 1, f => sumRange n f + f n

theorem dvd_mul_right_of_dvd {p a b : Nat} (h : p ∣ a) : p ∣ a * b := by
  rcases h with ⟨k, hk⟩
  rw [hk]
  rw [Nat.mul_assoc]
  exact Nat.dvd_mul_right p (k * b)

theorem dvd_mul_factor {p m a b : Nat} (h : p ∣ m * a) (hab : a ∣ b) :
    p ∣ m * b := by
  rcases hab with ⟨k, hk⟩
  rw [hk, ← Nat.mul_assoc]
  exact dvd_mul_right_of_dvd h

theorem sumRange_dvd {p n : Nat} {f : Nat → Nat}
    (h : ∀ i, i < n → p ∣ f i) : p ∣ sumRange n f := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
      change p ∣ sumRange n f + f n
      apply Nat.dvd_add
      · exact ih (fun i hi => h i (Nat.lt_trans hi (Nat.lt_succ_self n)))
      · exact h n (Nat.lt_succ_self n)

/-- Quotient types are indexed in nondecreasing order of group order.
    mult i counts kernels with quotient type i; aut i is its automorphism count;
    emb i j is the number of embeddings of quotient i into quotient j.
    Earlier-to-later embedding counts are either zero (equal order, nonisomorphic)
    or divisible by the source automorphism count. Later-to-earlier embeddings
    vanish. The theorem extracts the exact diagonal divisibility condition from
    all target-column congruences. -/
theorem profile_iff
    (p n : Nat) (mult aut : Nat → Nat) (emb : Nat → Nat → Nat)
    (hdiag : ∀ i, emb i i = aut i)
    (hforward : ∀ i j, i < j → (emb i j = 0 ∨ aut i ∣ emb i j))
    (hback : ∀ i j, j < i → emb i j = 0) :
    (∀ j, j < n → p ∣ sumRange n (fun i => mult i * emb i j)) ↔
    (∀ i, i < n → p ∣ mult i * aut i) := by
  constructor
  · intro hsum
    induction n with
    | zero =>
        intro i hi
        exact False.elim (Nat.not_lt_zero i hi)
    | succ n ih =>
        have hsmall : ∀ j, j < n →
            p ∣ sumRange n (fun i => mult i * emb i j) := by
          intro j hj
          have hfull := hsum j (Nat.lt_succ_of_lt hj)
          have hz := hback n j hj
          change p ∣ sumRange n (fun i => mult i * emb i j) + mult n * emb n j at hfull
          rw [hz, Nat.mul_zero, Nat.add_zero] at hfull
          exact hfull
        have ihall : ∀ i, i < n → p ∣ mult i * aut i := ih hsmall
        intro i hi
        have ile : i ≤ n := Nat.le_of_lt_succ hi
        rcases Nat.lt_or_eq_of_le ile with hlt | heq
        · exact ihall i hlt
        · subst i
          have hfull := hsum n (Nat.lt_succ_self n)
          change p ∣ sumRange n (fun i => mult i * emb i n) + mult n * emb n n at hfull
          rw [hdiag n] at hfull
          have hold : p ∣ sumRange n (fun i => mult i * emb i n) := by
            apply sumRange_dvd
            intro i h_i
            rcases hforward i n h_i with hz | hdiv
            · rw [hz]
              exact Nat.dvd_zero p
            · exact dvd_mul_factor (ihall i h_i) hdiv
          exact (Nat.dvd_add_iff_left hold).mpr (by simpa [Nat.add_comm] using hfull)
  · intro hterm j hj
    apply sumRange_dvd
    intro i hi
    by_cases hij : i < j
    · rcases hforward i j hij with hz | hdiv
      · rw [hz]
        exact Nat.dvd_zero p
      · exact dvd_mul_factor (hterm i hi) hdiv
    · by_cases heq : i = j
      · subst i
        rw [hdiag j]
        exact hterm j hj
      · have hji : j < i := by
          rcases Nat.lt_or_gt_of_ne heq with h | h
          · exact False.elim (hij h)
          · exact h
        rw [hback i j hji]
        exact Nat.dvd_zero p

end WangQuotientMultiplicity89

#print axioms WangQuotientMultiplicity89.profile_iff
