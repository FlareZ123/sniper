import MelfiDivisorDensity

/-! Independent finite strengthening of the Melfi counting argument.
The real-analytic moment and anticoncentration bounds remain analytic. -/
namespace MelfiEndpoint23
open MelfiDensity

theorem distinct_prime_coprime {p q : Nat} (hp : PrimeNat p)
    (hq : PrimeNat q) (hne : p ≠ q) : p.Coprime q := by
  have hnot : ¬ q ∣ p := by
    intro h
    rcases hp.2 q h with he | he
    · have hq1 := hq.1; omega
    · exact hne he.symm
  exact coprime_of_prime_not_dvd hq hnot

theorem prime_coprime_prod {p : Nat} (hp : PrimeNat p) (ps : List Nat)
    (hprime : ∀ q ∈ ps, PrimeNat q) (hnot : p ∉ ps) : p.Coprime ps.prod := by
  induction ps with
  | nil => simp
  | cons q qs ih =>
    rw [List.prod_cons]
    apply Nat.Coprime.mul_right
    · exact distinct_prime_coprime hp (hprime q (by simp)) (by
        intro h; apply hnot; simp [h])
    · apply ih
      · intro r hr; exact hprime r (List.mem_cons_of_mem q hr)
      · intro h; exact hnot (List.mem_cons_of_mem q h)

theorem prime_product_dvd (ps : List Nat) (t : Nat) (hnd : ps.Nodup)
    (hprime : ∀ p ∈ ps, PrimeNat p ∧ p ∣ t) : ps.prod ∣ t := by
  induction ps with
  | nil => simp
  | cons p qs ih =>
    have hp := hprime p (by simp)
    have hn := List.nodup_cons.mp hnd
    have hqs : ∀ q ∈ qs, PrimeNat q ∧ q ∣ t := fun q h =>
      hprime q (List.mem_cons_of_mem p h)
    rw [List.prod_cons]
    exact Nat.Coprime.mul_dvd_of_dvd_of_dvd
      (prime_coprime_prod hp.1 qs (fun q h => (hqs q h).1) hn.1)
      hp.2 (ih hn.2 hqs)

theorem lower_product (Q : Nat) (ps : List Nat) (h : ∀ p ∈ ps, Q ≤ p) :
    Q ^ ps.length ≤ ps.prod := by
  induction ps with
  | nil => simp
  | cons p qs ih =>
    rw [List.length_cons, Nat.pow_succ, Nat.mul_comm (Q ^ qs.length) Q,
      List.prod_cons]
    exact Nat.mul_le_mul (h p (by simp)) (ih (fun q hq => h q (List.mem_cons_of_mem p hq)))

/-- The exact finite substitute for the logarithmic large-prime factor bound. -/
theorem large_prime_power_bound {Q t : Nat} (ht : 0 < t) (ps : List Nat)
    (hnd : ps.Nodup) (h : ∀ p ∈ ps, Q ≤ p ∧ PrimeNat p ∧ p ∣ t) :
    Q ^ ps.length ≤ t := by
  exact Nat.le_trans (lower_product Q ps (fun p hp => (h p hp).1))
    (Nat.le_of_dvd ht (prime_product_dvd ps t hnd (fun p hp => (h p hp).2)))

noncomputable def largePrimeFactors (Q t : Nat) : List Nat := by
  classical
  exact (List.range' 1 t).filter (fun p => decide (Q ≤ p ∧ PrimeNat p ∧ p ∣ t))

theorem mem_largePrimeFactors {p Q t : Nat} (ht : 0 < t) :
    p ∈ largePrimeFactors Q t ↔ Q ≤ p ∧ PrimeNat p ∧ p ∣ t := by
  classical
  simp only [largePrimeFactors, List.mem_filter, decide_eq_true_eq, List.mem_range']
  constructor
  · intro h; exact h.2
  · intro h
    refine ⟨⟨p-1, ?_, ?_⟩, h⟩
    · have hp := h.2.1.1
      have hd := Nat.le_of_dvd ht h.2.2
      omega
    · have hp := h.2.1.1; omega

theorem largePrimeFactors_nodup (Q t : Nat) : (largePrimeFactors Q t).Nodup := by
  classical
  exact List.filter_sublist.nodup (List.nodup_range' (s := 1) (n := t))

theorem largePrimeFactors_len_lt {Q t B : Nat} (hQ : 0 < Q) (ht : 0 < t)
    (hB : t < Q^B) : (largePrimeFactors Q t).length < B := by
  have h := large_prime_power_bound ht (largePrimeFactors Q t)
    (largePrimeFactors_nodup Q t) (fun p hp => (mem_largePrimeFactors ht).mp hp)
  by_cases hn : (largePrimeFactors Q t).length < B
  · exact hn
  · have hb : B ≤ (largePrimeFactors Q t).length := by omega
    have := Nat.pow_le_pow_right hQ hb
    omega

/-- Union bound for a list of positive candidate integers, with duplicates
allowed, each below Q^B.  We use B as a weak uniform cardinality cap. -/
noncomputable def coverPrimes (Q : Nat) (ts : List Nat) : List Nat :=
  ts.flatMap (largePrimeFactors Q)

theorem coverPrimes_length_le {Q B : Nat} (hQ : 0 < Q) (ts : List Nat)
    (h : ∀ t ∈ ts, 0 < t ∧ t < Q^B) :
    (coverPrimes Q ts).length ≤ ts.length * B := by
  induction ts with
  | nil => simp [coverPrimes]
  | cons t ts ih =>
    have ht := h t (by simp)
    have h₁ := Nat.le_of_lt (largePrimeFactors_len_lt hQ ht.1 ht.2)
    have h₂ := ih (fun s hs => h s (List.mem_cons_of_mem t hs))
    simp only [coverPrimes, List.flatMap_cons, List.length_append, List.length_cons,
      Nat.add_mul, Nat.one_mul] at *
    omega

theorem coverPrimes_complete {Q p : Nat} {ts : List Nat} {t : Nat}
    (ht : t ∈ ts) (hpos : 0 < t) (h : Q ≤ p ∧ PrimeNat p ∧ p ∣ t) :
    p ∈ coverPrimes Q ts := by
  exact List.mem_flatMap.mpr ⟨t, ht, (mem_largePrimeFactors hpos).mpr h⟩

/-- Literal finite count for all primes p ≥ Q for which n=mp admits some
representation with 1 ≤ r ≤ R.  Q^B > m^2+R supplies an integer logarithm cap. -/
noncomputable def offsetCandidates (m R : Nat) : List Nat :=
  (List.range' 1 R).flatMap (candidateIntegers m)

theorem sum_map_const (l : List Nat) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem offsetCandidates_length (m R : Nat) :
    (offsetCandidates m R).length = R * 2 ^ (divisors m).length := by
  simp [offsetCandidates, List.length_flatMap, candidate_length, sum_map_const]

theorem offsetCandidates_bound {m R t : Nat} (hm : 0 < m)
    (ht : t ∈ offsetCandidates m R) : 0 < t ∧ t ≤ m*m+R := by
  rcases List.mem_flatMap.mp ht with ⟨r, hr, ht'⟩
  rcases List.mem_range'.mp hr with ⟨i, hi, he⟩
  have h := candidate_pos_bound hm (show 0 < r by omega) ht'
  omega

theorem finite_window_count {m R Q B : Nat} (hm : 0 < m) (hQ : 0 < Q)
    (hB : m*m+R < Q^B) (ps : List Nat) (hnd : ps.Nodup)
    (h : ∀ p ∈ ps, Q ≤ p ∧ PrimeNat p ∧
      ∃ r, 0 < r ∧ r ≤ R ∧ HasDeficit (m*p) r) :
    ps.length ≤ R * 2 ^ (divisors m).length * B := by
  have hsub : ps ⊆ coverPrimes Q (offsetCandidates m R) := by
    intro p hp
    rcases h p hp with ⟨hq, hprime, r, hr, hrR, hdef⟩
    rcases candidate_prime_witness hm hprime hr hdef with ⟨t, ht, htpos, _, hdiv⟩
    have hrmem : r ∈ List.range' 1 R := by
      apply List.mem_range'.mpr
      exact ⟨r-1, by omega, by omega⟩
    have hmem : t ∈ offsetCandidates m R := List.mem_flatMap.mpr ⟨r, hrmem, ht⟩
    exact coverPrimes_complete hmem htpos ⟨hq, hprime, hdiv⟩
  have hlen := hnd.length_le_of_subset hsub
  have hc := coverPrimes_length_le hQ (offsetCandidates m R) (fun t ht => by
    have h := offsetCandidates_bound hm ht
    exact ⟨h.1, Nat.lt_of_le_of_lt h.2 hB⟩)
  rw [offsetCandidates_length] at hc
  exact Nat.le_trans hlen hc

end MelfiEndpoint23

#print axioms MelfiEndpoint23.distinct_prime_coprime
#print axioms MelfiEndpoint23.prime_product_dvd
#print axioms MelfiEndpoint23.lower_product
#print axioms MelfiEndpoint23.large_prime_power_bound
#print axioms MelfiEndpoint23.largePrimeFactors_len_lt
#print axioms MelfiEndpoint23.coverPrimes_length_le
#print axioms MelfiEndpoint23.offsetCandidates_length
#print axioms MelfiEndpoint23.finite_window_count
