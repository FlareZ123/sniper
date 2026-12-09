import Std

namespace CyclicPunctured81

-- A primitive eta cannot contribute to Q(2 delta,-delta) at reduced size.
-- The character relation requires i+2j to be a positive multiple of n.
theorem no_primitive_adjacent_cross
    (n k i j : Nat) (hk : 2*k < n) (hi : 0 < i) (hj : 0 < j)
    (hij : i+j <= k) (hmod : (i+2*j) % n = 0) : False := by
  have hl : i+2*j < n := by omega
  rw [Nat.mod_eq_of_lt hl] at hmod
  omega

-- An opposite pair in a cyclic subgroup of order d requires i+j>=d.
theorem no_opposite_above_size
    (d k i j : Nat) (hdk : k < d) (hi : 0 < i) (hj : 0 < j)
    (hij : i+j <= k) (hmod : (i+j) % d = 0) : False := by
  have hl : i+j < d := by omega
  rw [Nat.mod_eq_of_lt hl] at hmod
  omega

-- The averaging step makes the adjacent relation homogeneous.
theorem adjacent_zero (f : Nat -> Int) (n : Nat) (h1 : f 1 = 0)
    (h : forall a, 2 <= a -> a < n -> f a + f (a-1) = 0) :
    forall a, 1 <= a -> a < n -> f a = 0 := by
  intro a
  induction a with
  | zero => omega
  | succ a ih =>
    intro _ ha
    by_cases hz : a = 0
    · subst a
      exact h1
    · have hp := ih (by omega) (by omega)
      have hh := h (a+1) (by omega) ha
      have he : a+1-1 = a := by omega
      rw [he, hp, Int.add_zero] at hh
      exact hh

-- Exact integer triangular transform; coefficient at d is recovered from
-- all multiples of d. Coefficients at non-divisors of n may be set to zero.
def divisorSum (c : Nat -> Int) (d : Nat) : Nat -> Int
  | 0 => 0
  | k+1 => divisorSum c d k + (if d ∣ k+1 then c (k+1) else 0)

theorem divisorSum_below (c : Nat -> Int) (d k : Nat) (hk : k < d) :
    divisorSum c d k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [divisorSum, ih (by omega)]
    have hnd : ¬ d ∣ k+1 := by
      intro h
      have hle := Nat.le_of_dvd (by omega : 0 < k+1) h
      omega
    simp [hnd]

theorem divisorSum_diag (c : Nat -> Int) (d : Nat) (hd : 0 < d) :
    divisorSum c d d = c d := by
  cases d with
  | zero => omega
  | succ k =>
    rw [divisorSum, divisorSum_below c (k+1) k (by omega)]
    simp

theorem divisor_transform_injective (c : Nat -> Int) (k : Nat)
    (hz : forall d, 0 < d -> d <= k -> divisorSum c d k = 0) :
    forall d, 0 < d -> d <= k -> c d = 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    have htop : c (k+1) = 0 := by
      rw [← divisorSum_diag c (k+1) (by omega)]
      exact hz (k+1) (by omega) (by omega)
    have hprev : forall d, 0 < d -> d <= k -> divisorSum c d k = 0 := by
      intro d hd hdk
      have h := hz d hd (by omega)
      rw [divisorSum, htop] at h
      by_cases hdiv : d ∣ k+1 <;> simpa [hdiv] using h
    intro d hd hdk
    by_cases he : d = k+1
    · simpa [he] using htop
    · exact ih hprev d hd (by omega)

-- Restrict triangular inversion to indices >=2: the trivial character
-- need not have zero moment and its coefficient is never used.
theorem divisor_transform_injective_ge_two (c : Nat -> Int) (k : Nat)
    (hz : forall d, 2 <= d -> d <= k -> divisorSum c d k = 0) :
    forall d, 2 <= d -> d <= k -> c d = 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hk : k = 0
    · omega
    have htop : c (k+1) = 0 := by
      rw [← divisorSum_diag c (k+1) (by omega)]
      exact hz (k+1) (by omega) (by omega)
    have hprev : forall d, 2 <= d -> d <= k -> divisorSum c d k = 0 := by
      intro d hd hdk
      have h := hz d hd (by omega)
      rw [divisorSum, htop] at h
      by_cases hdiv : d ∣ k+1 <;> simpa [hdiv] using h
    intro d hd hdk
    by_cases he : d = k+1
    · simpa [he] using htop
    · exact ih hprev d hd (by omega)

-- If d is not a divisor of n, all coefficients in this row vanish.
theorem divisorSum_zero_of_not_dvd (c : Nat -> Int) (n d k : Nat)
    (hnd : ¬ d ∣ n) (hs : forall e, ¬ e ∣ n -> c e = 0) :
    divisorSum c d k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [divisorSum, ih]
    by_cases hdiv : d ∣ k+1
    · have he : ¬ (k+1) ∣ n := fun h => hnd (Nat.dvd_trans hdiv h)
      simp [hdiv, hs (k+1) he]
    · simp [hdiv]

-- Exact end of the analytic argument: only moments of nontrivial
-- divisors of n need to vanish, but the order-p coefficient is nonzero.
theorem no_zero_moment_system (c : Nat -> Int) (n k p : Nat)
    (hp : 2 <= p) (hpk : p <= k) (hcp : c p ≠ 0)
    (hs : forall e, ¬ e ∣ n -> c e = 0)
    (h : forall d, 2 <= d -> d <= k -> d ∣ n -> divisorSum c d k = 0) : False := by
  have hz : forall d, 2 <= d -> d <= k -> divisorSum c d k = 0 := by
    intro d hd hdk
    by_cases hdiv : d ∣ n
    · exact h d hd hdk hdiv
    · exact divisorSum_zero_of_not_dvd c n d k hdiv hs
  exact hcp (divisor_transform_injective_ge_two c k hz p hp hpk)

#print axioms no_primitive_adjacent_cross
#print axioms no_opposite_above_size
#print axioms adjacent_zero
#print axioms divisorSum_below
#print axioms divisorSum_diag
#print axioms divisor_transform_injective
#print axioms divisor_transform_injective_ge_two
#print axioms divisorSum_zero_of_not_dvd
#print axioms no_zero_moment_system
end CyclicPunctured81
