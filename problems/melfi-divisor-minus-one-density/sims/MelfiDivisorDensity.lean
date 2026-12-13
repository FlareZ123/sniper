import Std

/-! Exact finite arithmetic core of the Melfi divisor-minus-offset argument.
The analytic moment and smooth-number estimates are not formalized here. -/
namespace MelfiDensity

def PrimeNat (p : Nat) : Prop :=
  1 < p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

/-- The literal original predicate when r=1. The equality avoids truncated
    subtraction; for n>=r it is equivalent to sum = n-r. -/
def HasDeficit (n r : Nat) : Prop :=
  ∃ ds : List Nat, ds.Nodup ∧
    (∀ d ∈ ds, 0 < d ∧ d ∣ n) ∧ ds.sum + r = n

def unscaled (p : Nat) (ds : List Nat) : List Nat :=
  ds.filter (fun d => d % p != 0)

theorem coprime_of_prime_not_dvd {p d : Nat}
    (hp : PrimeNat p) (hnd : ¬ p ∣ d) : d.Coprime p := by
  apply Nat.coprime_iff_gcd_eq_one.mpr
  rcases hp.2 (d.gcd p) (Nat.gcd_dvd_right d p) with h | h
  · exact h
  · exfalso
    apply hnd
    rw [← h]
    exact Nat.gcd_dvd_left d p

theorem unscaled_dvd_m {p d m : Nat} (hp : PrimeNat p)
    (hnd : ¬ p ∣ d) (hd : d ∣ m * p) : d ∣ m := by
  exact Nat.Coprime.dvd_of_dvd_mul_right (coprime_of_prime_not_dvd hp hnd) hd

theorem unscaled_sum_mod (p : Nat) (ds : List Nat) :
    ds.sum % p = (unscaled p ds).sum % p := by
  induction ds with
  | nil => rfl
  | cons a l ih =>
    by_cases h : a % p = 0
    · simp [unscaled, h, List.sum_cons, Nat.add_mod, ih]
    · simp [unscaled, h, List.sum_cons, Nat.add_mod, ih]

theorem factor_witness {m p r : Nat} (hp : PrimeNat p)
    (h : HasDeficit (m * p) r) :
    ∃ ds : List Nat, ds.Nodup ∧
      (∀ d ∈ ds, 0 < d ∧ d ∣ m) ∧ p ∣ ds.sum + r := by
  rcases h with ⟨ds, hn, hd, he⟩
  refine ⟨unscaled p ds, List.filter_sublist.nodup hn, ?_, ?_⟩
  · intro d hm
    have hm' := List.mem_filter.mp hm
    have hh := hd d hm'.1
    refine ⟨hh.1, unscaled_dvd_m hp ?_ hh.2⟩
    intro hdiv
    have hz := Nat.dvd_iff_mod_eq_zero.mp hdiv
    simpa [hz] using hm'.2
  · apply Nat.dvd_iff_mod_eq_zero.mpr
    calc
      ((unscaled p ds).sum + r) % p =
          ((unscaled p ds).sum % p + r % p) % p := Nat.add_mod ..
      _ = (ds.sum % p + r % p) % p := by rw [← unscaled_sum_mod]
      _ = (ds.sum + r) % p := (Nat.add_mod ..).symm
      _ = 0 := by rw [he]; simp

/-- Enumeration counts choices with multiplicity; duplicate sums are harmless. -/
def subsetSums : List Nat → List Nat
  | [] => [0]
  | a :: l => subsetSums l ++ (subsetSums l).map (fun s => a+s)

theorem subsetSums_length (l : List Nat) :
    (subsetSums l).length = 2 ^ l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [subsetSums, ih, Nat.pow_succ, Nat.mul_two]

theorem perm_sum {l l' : List Nat} (h : l.Perm l') : l.sum = l'.sum := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [List.sum_cons, ih]
  | swap a b l => simp [List.sum_cons]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem subsetSums_complete (l xs : List Nat) (hn : xs.Nodup)
    (hsub : ∀ x ∈ xs, x ∈ l) : xs.sum ∈ subsetSums l := by
  induction l generalizing xs with
  | nil =>
    cases xs with
    | nil => simp [subsetSums]
    | cons a xs => have h := hsub a (by simp); simp at h
  | cons a l ih =>
    by_cases ha : a ∈ xs
    · have hsub' : ∀ x ∈ xs.erase a, x ∈ l := by
        intro x hx
        have hh := hn.mem_erase_iff.mp hx
        rcases List.mem_cons.mp (hsub x hh.2) with he | hm
        · exact False.elim (hh.1 he)
        · exact hm
      have hm := ih (xs.erase a) (hn.erase a) hsub'
      have he := perm_sum (List.perm_cons_erase ha)
      simp only [List.sum_cons] at he
      rw [he]
      apply List.mem_append.mpr
      exact Or.inr (List.mem_map.mpr ⟨(xs.erase a).sum, hm, rfl⟩)
    · have hsub' : ∀ x ∈ xs, x ∈ l := by
        intro x hx
        rcases List.mem_cons.mp (hsub x hx) with he | hm
        · exact False.elim (ha (he ▸ hx))
        · exact hm
      exact List.mem_append.mpr (Or.inl (ih xs hn hsub'))

theorem subsetSums_bound (l : List Nat) {s : Nat} (h : s ∈ subsetSums l) :
    s ≤ l.sum := by
  induction l generalizing s with
  | nil => simp [subsetSums] at h; simp [h]
  | cons a l ih =>
    rcases List.mem_append.mp h with hh | hh
    · have := ih hh
      simp only [List.sum_cons]; omega
    · rcases List.mem_map.mp hh with ⟨t, ht, he⟩
      have := ih ht
      simp only [List.sum_cons]
      omega

def divisors (m : Nat) : List Nat :=
  (List.range' 1 m).filter (fun d => m % d == 0)

theorem mem_divisors_iff {d m : Nat} (hm : 0 < m) :
    d ∈ divisors m ↔ 0 < d ∧ d ∣ m := by
  simp only [divisors, List.mem_filter, List.mem_range', beq_iff_eq]
  constructor
  · rintro ⟨⟨i, hi, he⟩, hmod⟩
    exact ⟨by omega, Nat.dvd_iff_mod_eq_zero.mpr hmod⟩
  · rintro ⟨hd, hdiv⟩
    refine ⟨⟨d-1, ?_, ?_⟩, Nat.dvd_iff_mod_eq_zero.mp hdiv⟩
    · have := Nat.le_of_dvd hm hdiv; omega
    · omega

theorem divisors_nodup (m : Nat) : (divisors m).Nodup :=
  List.filter_sublist.nodup (List.nodup_range' (s := 1) (n := m))

theorem divisors_length_le (m : Nat) : (divisors m).length ≤ m := by
  simpa [divisors] using List.length_filter_le (fun d => m % d == 0) (List.range' 1 m)

theorem sum_le_len_mul (l : List Nat) (m : Nat)
    (h : ∀ d ∈ l, d ≤ m) : l.sum ≤ l.length*m := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun d hd => h d (List.mem_cons_of_mem _ hd))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem divisors_sum_le (m : Nat) (hm : 0 < m) :
    (divisors m).sum ≤ m*m := by
  have h := sum_le_len_mul (divisors m) m (fun d hd =>
    Nat.le_of_dvd hm ((mem_divisors_iff hm).mp hd).2)
  exact Nat.le_trans h (Nat.mul_le_mul_right m (divisors_length_le m))

def candidateIntegers (m r : Nat) : List Nat :=
  (subsetSums (divisors m)).map (fun s => s+r)

theorem candidate_length (m r : Nat) :
    (candidateIntegers m r).length = 2 ^ (divisors m).length := by
  simp [candidateIntegers, subsetSums_length]

theorem candidate_pos_bound {m r t : Nat} (hm : 0 < m) (hr : 0 < r)
    (ht : t ∈ candidateIntegers m r) : 0 < t ∧ t ≤ m*m+r := by
  rcases List.mem_map.mp ht with ⟨s, hs, he⟩
  have hb := Nat.le_trans (subsetSums_bound (divisors m) hs) (divisors_sum_le m hm)
  omega

/-- Every solution with prime factor p gives p as a divisor of one of an
    explicit list of exactly 2^tau(m) positive integers <=m^2+r. -/
theorem candidate_prime_witness {m p r : Nat} (hm : 0 < m)
    (hp : PrimeNat p) (hr : 0 < r) (h : HasDeficit (m*p) r) :
    ∃ t ∈ candidateIntegers m r, 0 < t ∧ t ≤ m*m+r ∧ p ∣ t := by
  rcases factor_witness hp h with ⟨ds, hn, hd, hdiv⟩
  have hs := subsetSums_complete (divisors m) ds hn
    (fun d hd' => (mem_divisors_iff hm).mpr (hd d hd'))
  have ht : ds.sum+r ∈ candidateIntegers m r :=
    List.mem_map.mpr ⟨ds.sum, hs, rfl⟩
  exact ⟨ds.sum+r, ht, (candidate_pos_bound hm hr ht).1,
    (candidate_pos_bound hm hr ht).2, hdiv⟩

end MelfiDensity

#print axioms MelfiDensity.unscaled_dvd_m
#print axioms MelfiDensity.unscaled_sum_mod
#print axioms MelfiDensity.factor_witness
#print axioms MelfiDensity.subsetSums_length
#print axioms MelfiDensity.subsetSums_complete
#print axioms MelfiDensity.mem_divisors_iff
#print axioms MelfiDensity.divisors_nodup
#print axioms MelfiDensity.candidate_length
#print axioms MelfiDensity.candidate_pos_bound
#print axioms MelfiDensity.candidate_prime_witness
