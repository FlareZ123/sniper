import Std

namespace TaggedRank21

def tri : Nat -> Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_mono {a b : Nat} (h : a <= b) : tri a <= tri b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; exact Nat.le_refl _
    · have hab : a <= b := by omega
      have hm := ih hab
      simp only [tri]
      omega

-- The fully constrained subset is the unique least-valuation term, including
-- the empty subset, once there are at least four independent marked characters.
theorem tri_gap (k j : Nat) (hk : 4 <= k) (hj : j < k) :
    tri j + k < tri k + j := by
  induction k generalizing j with
  | zero => omega
  | succ k ih =>
    by_cases hsmall : k < 4
    · have he : k = 3 := by omega
      subst k
      have hcases : j = 0 \/ j = 1 \/ j = 2 \/ j = 3 := by omega
      rcases hcases with h | h | h | h <;> subst j <;> decide
    · have hk4 : 4 <= k := by omega
      by_cases he : j = k
      · subst j; simp only [tri]; omega
      · have hjk : j < k := by omega
        have prev := ih j hk4 hjk
        simp only [tri]
        omega

theorem unique_subset_exponent (d k j : Nat) (hk : 4 <= k)
    (hkd : k <= d) (hj : j < k) :
    tri d - tri k + k < tri d - tri j + j := by
  have h1 := tri_mono hkd
  have h2 := tri_mono (Nat.le_of_lt hj)
  have h3 := tri_gap k j hk hj
  omega

theorem strict_improvement (d k : Nat) (hk : 4 <= k) (hkd : k <= d) :
    tri d - tri k + k < tri d := by
  have h := unique_subset_exponent d k 0 hk hkd (by omega)
  simpa [tri] using h

theorem power_divisor (p a b : Nat) (h : a <= b) : p^a ∣ p^b := by
  refine ⟨p^(b-a), ?_⟩
  rw [← Nat.pow_add, show a+(b-a)=b by omega]

theorem unique_leading (p b u rest : Nat) (hp : 0 < p) (hu : ¬ p ∣ u)
    (hr : p^(b+1) ∣ rest) :
    p^b ∣ p^b*u+rest ∧ ¬ p^(b+1) ∣ p^b*u+rest := by
  obtain ⟨v,hv⟩ := hr
  rw [hv, Nat.pow_succ, Nat.mul_assoc, ← Nat.mul_add]
  constructor
  · exact Nat.dvd_mul_right ..
  · intro h
    have hb : 0 < p^b := Nat.pow_pos hp
    have h' : p ∣ u+p*v := (Nat.mul_dvd_mul_iff_left hb).mp h
    exact hu ((Nat.dvd_add_iff_left (Nat.dvd_mul_right p v)).mpr h')

-- If the least exponent is b and all other subset terms are divisible by p^(b+1),
-- the exact valuation cannot change by cancellation.
theorem dvd_sum (d : Nat) (xs : List Nat) (h : ∀ x ∈ xs, d ∣ x) : d ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.sum_cons]
    exact Nat.dvd_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem tagged_exact_valuation (p d k u : Nat) (hk : 4 <= k) (hkd : k <= d)
    (hp : 0 < p) (hu : ¬ p ∣ u) (xs : List Nat)
    (hxs : ∀ x ∈ xs, ∃ j, j < k ∧ p^(tri d-tri j+j) ∣ x) :
    let b := tri d-tri k+k
    p^b ∣ p^b*u+xs.sum ∧ ¬ p^(b+1) ∣ p^b*u+xs.sum := by
  dsimp only
  apply unique_leading _ _ _ _ hp hu
  apply dvd_sum
  intro x hx
  obtain ⟨j,hj,hdiv⟩ := hxs x hx
  exact Nat.dvd_trans (power_divisor p _ _ (by have h := unique_subset_exponent d k j hk hkd hj; omega)) hdiv

theorem strict_target_separation (r L c b : Nat) (hL : b < L) (hb : b < c)
    (hLr : L <= r) : r-L+b < min r (r-L+c) := by
  omega

#print axioms tri_mono
#print axioms tri_gap
#print axioms unique_subset_exponent
#print axioms strict_improvement
#print axioms power_divisor
#print axioms unique_leading
#print axioms dvd_sum
#print axioms tagged_exact_valuation
#print axioms strict_target_separation

end TaggedRank21
