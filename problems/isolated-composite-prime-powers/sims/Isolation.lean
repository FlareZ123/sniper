import Std

namespace PrimePowerIsolation

-- Elementary finite-period lemma, without importing Mathlib.
theorem power_period (a d : Nat) (ha : 0 < a) (hd : 1 < d)
    (hc : Nat.Coprime d a) : ∃ t : Nat, 0 < t ∧ a^t % d = 1 := by
  classical
  apply Classical.byContradiction
  intro H
  have distinct : ∀ i j : Nat, i < j → a^i % d ≠ a^j % d := by
    intro i j hij hm
    have hi : a^i ≤ a^j := Nat.pow_le_pow_right ha (Nat.le_of_lt hij)
    have h1 := Nat.dvd_sub_mod (n := d) (a^j)
    have h2 := Nat.dvd_sub_mod (n := d) (a^i)
    have hs := Nat.dvd_sub h1 h2
    have hle1 := Nat.mod_le (a^i) d
    have hle2 := Nat.mod_le (a^j) d
    have hdiff : (a^j - a^j % d) - (a^i - a^i % d) = a^j - a^i := by omega
    rw [hdiff] at hs
    have he : j = i + (j-i) := by omega
    have heq : a^j - a^i = a^i * (a^(j-i)-1) := by
      calc
        a^j - a^i = a^(i+(j-i)) - a^i := by congr 2
        _ = a^i * (a^(j-i)-1) := by rw [Nat.pow_add, Nat.mul_sub, Nat.mul_one]
    rw [heq] at hs
    have hh := (hc.pow_right i).dvd_of_dvd_mul_left hs
    obtain ⟨b, hb⟩ := hh
    have hp : 0 < a^(j-i) := Nat.pow_pos ha
    have heq2 : a^(j-i) = d*b+1 := by omega
    have hrem : a^(j-i) % d = 1 := by
      rw [heq2, Nat.add_mod, Nat.mul_mod_right, Nat.zero_add, Nat.mod_eq_of_lt hd, Nat.mod_eq_of_lt hd]
    exact H ⟨j-i, by omega, hrem⟩
  have hnd : ((List.range (d+1)).map (fun i => a^i % d)).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    exact (List.pairwise_lt_range (n := d+1)).imp (fun h => distinct _ _ h)
  have hsub : ((List.range (d+1)).map (fun i => a^i % d)) ⊆ List.range d := by
    intro x hx
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (Nat.mod_lt _ (by omega))
  have hlen := hnd.length_le_of_subset hsub
  simp at hlen
  omega

theorem period_multiple (a d t u : Nat) (hd : 1 < d)
    (h : a^t % d = 1) : a^(t*u) % d = 1 := by
  rw [Nat.pow_mul, Nat.pow_mod, h, Nat.one_pow, Nat.mod_eq_of_lt hd]

def Prime (n : Nat) : Prop := 1 < n ∧ ∀ d : Nat, d ∣ n → d = 1 ∨ d = n

def Composite (n : Nat) : Prop := ∃ d : Nat, 1 < d ∧ d < n ∧ d ∣ n

def PrimePower (n : Nat) : Prop := ∃ p e : Nat, Prime p ∧ 0 < e ∧ n = p^e

theorem prime_two : Prime 2 := by
  refine ⟨by decide, ?_⟩
  intro d hd
  have hle := Nat.le_of_dvd (by decide : 0 < 2) hd
  have hp : 0 < d := by
    obtain ⟨q,hq⟩ := hd
    by_cases h : d = 0
    · simp [h] at hq
    · omega
  omega

theorem composite_not_prime {n : Nat} (h : Composite n) : ¬ Prime n := by
  intro hp
  obtain ⟨d,hd1,hd2,hd3⟩ := h
  have hh := hp.2 d hd3
  omega

-- Common period for every coprime modulus up to a finite bound.
theorem common_period_coprime (a N : Nat) (ha : 0 < a) : ∃ t : Nat, 0 < t ∧
    ∀ d : Nat, d ≤ N → 1 < d → Nat.Coprime d a → a^t % d = 1 := by
  induction N with
  | zero => exact ⟨1, by decide, fun d h hd _ => by omega⟩
  | succ N ih =>
    obtain ⟨t, ht, h⟩ := ih
    by_cases H : 1 < N+1 ∧ Nat.Coprime (N+1) a
    · obtain ⟨u, hu, hperiod⟩ := power_period a (N+1) ha H.1 H.2
      refine ⟨t*u, Nat.mul_pos ht hu, ?_⟩
      intro d hd hd1 hc
      by_cases hsmall : d ≤ N
      · exact period_multiple a d t u hd1 (h d hsmall hd1 hc)
      · have heq : d = N+1 := by omega
        subst d
        rw [Nat.mul_comm t u]
        exact period_multiple a (N+1) u t hd1 hperiod
    · refine ⟨t, ht, ?_⟩
      intro d hd hd1 hc
      apply h d _ hd1 hc
      by_cases hsmall : d ≤ N
      · exact hsmall
      · have heq : d = N+1 := by omega
        exact False.elim (H ⟨heq ▸ hd1, heq ▸ hc⟩)

theorem prime_coprime_or_dvd {p : Nat} (hp : Prime p) (a : Nat) :
    Nat.Coprime a p ∨ p ∣ a := by
  have h := hp.2 (a.gcd p) (Nat.gcd_dvd_right a p)
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (h ▸ Nat.gcd_dvd_left a p)

theorem coprime_of_prime_not_dvd {p a : Nat} (hp : Prime p) (h : ¬ p ∣ a) :
    Nat.Coprime a p := by
  rcases prime_coprime_or_dvd hp a with hc | hd
  · exact hc
  · exact False.elim (h hd)

theorem prime_dvd_prime_power {p q h : Nat} (hp : Prime p) (hq : Prime q)
    (hd : p ∣ q^h) : p = q := by
  rcases prime_coprime_or_dvd hq p with hc | hdq
  · have h1 := (hc.pow_right h).eq_one_of_dvd hd
    have := hp.1
    omega
  · rcases hp.2 q hdq with hh | hh
    · have := hq.1
      omega
    · exact hh.symm

theorem nonprimepower_of_coprime_factors {a b : Nat} (ha : 1 < a) (hb : 1 < b)
    (hc : Nat.Coprime a b) : ¬ PrimePower (a*b) := by
  intro H
  obtain ⟨p,h,hp,_,he⟩ := H
  have hda : a ∣ p^h := he ▸ Nat.dvd_mul_right a b
  have hdb : b ∣ p^h := he ▸ Nat.dvd_mul_left b a
  rcases prime_coprime_or_dvd hp a with hca | hpa
  · have := (hca.pow_right h).eq_one_of_dvd hda
    omega
  · rcases prime_coprime_or_dvd hp b with hcb | hpb
    · have := (hcb.pow_right h).eq_one_of_dvd hdb
      omega
    · exact Nat.not_coprime_of_dvd_of_dvd hp.1 hpa hpb hc

theorem composite_of_factors {a b : Nat} (ha : 1 < a) (hb : 1 < b) : Composite (a*b) := by
  refine ⟨a, ha, ?_, Nat.dvd_mul_right a b⟩
  have h := Nat.mul_lt_mul_of_pos_left hb (by omega : 0 < a)
  simpa using h

-- A positive multiple of d^2 added to d produces two coprime factors >1.
theorem nonprimepower_progression {d D : Nat} (hd : 1 < d) (hD : 0 < D)
    (hdiv : d*d ∣ D) : Composite (d+D) ∧ ¬ PrimePower (d+D) := by
  obtain ⟨b,hb⟩ := hdiv
  have hbpos : 0 < b := by
    by_cases h : b = 0
    · simp [h] at hb; omega
    · omega
  have hfac : d+D = d*(1+d*b) := by
    rw [hb, Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
  have hdb := Nat.mul_pos (by omega : 0<d) hbpos
  have hgt : 1 < 1+d*b := by omega
  have hc : Nat.Coprime d (1+d*b) := by
    change d.gcd (1+d*b) = 1
    simp
  rw [hfac]
  exact ⟨composite_of_factors hd hgt, nonprimepower_of_coprime_factors hd hgt hc⟩

-- If a^r is 1 mod d, then d divides a^r-1.
theorem dvd_pow_sub_one {a d r : Nat} (_ha : 0 < a) (h : a^r % d = 1) :
    d ∣ a^r-1 := by
  simpa [h] using (Nat.dvd_sub_mod (n := d) (a^r))

-- A neighboring number in the p-divisible case cannot be a power of another prime.
theorem nonprimepower_between_powers {p n m : Nat} (hp : Prime p) (hd : p ∣ n)
    (hlo : p^m < n) (hhi : n < p^(m+1)) : ¬ PrimePower n := by
  intro H
  obtain ⟨q,h,hq,_,he⟩ := H
  have hdq : p ∣ q^h := he ▸ hd
  have hqp := prime_dvd_prime_power hp hq hdq
  subst q
  by_cases Hm : h ≤ m
  · have hh := Nat.pow_le_pow_right (by have := hp.1; omega : 0 < p) Hm
    omega
  · have hh := Nat.pow_le_pow_right (by have := hp.1; omega : 0 < p) (by omega : m+1 ≤ h)
    omega

-- Stronger than the source problem: for every fixed prime base, every
-- symmetric finite neighborhood, and every lower exponent bound, the center
-- can be chosen a composite prime power and all other entries composite but
-- not prime powers.
theorem isolation_progression (p n : Nat) (hp : Prime p) : ∃ e t : Nat,
    0 < t ∧ ∀ u : Nat, 0 < u →
    1 < e+t*u ∧ n+1 < p^(e+t*u) ∧
    ∀ i : Nat, 0 < i → i ≤ n →
      (Composite (p^(e+t*u)+i) ∧ ¬ PrimePower (p^(e+t*u)+i)) ∧
      (Composite (p^(e+t*u)-i) ∧ ¬ PrimePower (p^(e+t*u)-i)) := by
  have hp1 := hp.1
  have hp0 : 0 < p := by omega
  let e := n+3
  let M := p^e+n
  obtain ⟨t, ht, H⟩ := common_period_coprime p (M*M) hp0
  refine ⟨e, t, ht, ?_⟩
  intro u hu
  let m := e+t*u
  have htu := Nat.mul_pos ht hu
  have hule : u ≤ t*u := Nat.le_mul_of_pos_left u ht
  have hem : e < m := by omega
  have hm : n+3 < m := by omega
  have hmprev : n+1 < m-1 := by omega
  have hebig : n+1 < p^e := by
    have H := Nat.lt_pow_self (n := e) hp1
    omega
  have hmbig : n+1 < p^m := by
    have H := Nat.lt_pow_self (n := m) hp1
    omega
  have hprebig : n < p^(m-1) := by
    have H := Nat.lt_pow_self (n := m-1) hp1
    omega
  have hpm : p^e < p^m := Nat.pow_lt_pow_right hp1 hem
  let D := p^m-p^e
  have hD : 0 < D := by omega
  have hDformula : D = p^e*(p^(t*u)-1) := by
    change p^(e+t*u)-p^e = p^e*(p^(t*u)-1)
    rw [Nat.pow_add, Nat.mul_sub, Nat.mul_one]
  have hdiv : ∀ d : Nat, 1 < d → d ≤ M → Nat.Coprime d p → d*d ∣ D := by
    intro d hd hle hc
    have hdd : 1 < d*d := by
      have H := Nat.mul_le_mul (by omega : 2 ≤ d) (by omega : 2 ≤ d)
      omega
    have hddle := Nat.mul_le_mul hle hle
    have hcc : Nat.Coprime (d*d) p := hc.mul_left hc
    have hper := H (d*d) hddle hdd hcc
    have hperu := period_multiple p (d*d) t u hdd hper
    have hdsub := dvd_pow_sub_one hp0 hperu
    rw [hDformula]
    exact Nat.dvd_trans hdsub (Nat.dvd_mul_left _ _)
  have hpedvd : p ∣ p^e := by simpa using Nat.pow_dvd_pow p (by omega : 1 ≤ e)
  have hpmdvd : p ∣ p^m := by simpa using Nat.pow_dvd_pow p (by omega : 1 ≤ m)
  change 1 < m ∧ n+1 < p^m ∧ _
  refine ⟨by omega, hmbig, ?_⟩
  intro i hi hin
  change (Composite (p^m+i) ∧ ¬ PrimePower (p^m+i)) ∧
      (Composite (p^m-i) ∧ ¬ PrimePower (p^m-i))
  by_cases hpi : p ∣ i
  · have hplus : p ∣ p^m+i := Nat.dvd_add hpmdvd hpi
    have hminus : p ∣ p^m-i := Nat.dvd_sub hpmdvd hpi
    have hgapup : p^m+i < p^(m+1) := by
      rw [Nat.pow_succ]
      have H := Nat.mul_le_mul_left (p^m) (by omega : 2 ≤ p)
      omega
    have hgapdown : p^(m-1) < p^m-i := by
      have heq : m-1+1=m := by omega
      have hpow : p^m = p^(m-1)*p := by
        rw [← Nat.pow_succ]
        congr 1
        omega
      have H := Nat.mul_le_mul_left (p^(m-1)) (by omega : 2 ≤ p)
      omega
    have hp_le_prev : p ≤ p^(m-1) := by
      have H := Nat.pow_le_pow_right hp0 (by omega : 1 ≤ m-1)
      simpa using H
    have hp_le_now : p ≤ p^m := by
      have H := Nat.pow_le_pow_right hp0 (by omega : 1 ≤ m)
      simpa using H
    have hnotplus := nonprimepower_between_powers hp hplus (by omega) hgapup
    have hnotminus : ¬ PrimePower (p^m-i) := by
      apply nonprimepower_between_powers (m := m-1) hp hminus hgapdown
      have heq : m-1+1=m := by omega
      rw [heq]
      omega
    exact ⟨⟨⟨p,hp1,by omega,hplus⟩,hnotplus⟩,
           ⟨⟨p,hp1,by omega,hminus⟩,hnotminus⟩⟩
  · let dp := p^e+i
    let dm := p^e-i
    have hpdp : ¬ p ∣ dp := by
      intro hd
      have h := (Nat.dvd_add_iff_right hpedvd).mpr hd
      exact hpi h
    have hpdm : ¬ p ∣ dm := by
      intro hd
      have h := Nat.dvd_sub hpedvd hd
      have heq : p^e-dm=i := by omega
      rw [heq] at h
      exact hpi h
    have hcp := coprime_of_prime_not_dvd hp hpdp
    have hcm := coprime_of_prime_not_dvd hp hpdm
    have hpp := hdiv dp (by omega) (by omega) hcp
    have hmm := hdiv dm (by omega) (by omega) hcm
    have hpResult := nonprimepower_progression (by omega : 1 < dp) hD hpp
    have hmResult := nonprimepower_progression (by omega : 1 < dm) hD hmm
    have hpeq : dp+D=p^m+i := by omega
    have hmeq : dm+D=p^m-i := by omega
    rw [hpeq] at hpResult
    rw [hmeq] at hmResult
    exact ⟨hpResult, hmResult⟩

-- In particular, the exponents are unbounded.
theorem isolated_prime_power (p n B : Nat) (hp : Prime p) : ∃ m : Nat,
    B < m ∧ 1 < m ∧ n+1 < p^m ∧
    ∀ i : Nat, 0 < i → i ≤ n →
      (Composite (p^m+i) ∧ ¬ PrimePower (p^m+i)) ∧
      (Composite (p^m-i) ∧ ¬ PrimePower (p^m-i)) := by
  obtain ⟨e,t,ht,H⟩ := isolation_progression p n hp
  have hh := Nat.le_mul_of_pos_left (B+1) ht
  exact ⟨e+t*(B+1), by omega, H (B+1) (by omega)⟩

-- A genuine prime power with exponent greater than 1 is composite.
theorem power_composite (p m : Nat) (hp : Prime p) (hm : 1 < m) : Composite (p^m) := by
  refine ⟨p, hp.1, ?_, ?_⟩
  · simpa using Nat.pow_lt_pow_right hp.1 hm
  · simpa using Nat.pow_dvd_pow p (Nat.le_of_lt hm)

-- The literal original is false, even when the omitted offset 1 is included.
theorem Lawson_024_05_counterexample : ∃ a : Nat → Nat,
    (∀ n, 0 < a n ∧ ∀ i : Nat, i ≤ n → ¬ Prime (a n+i)) ∧
    (∀ n, PrimePower (a n)) := by
  classical
  let e (n : Nat) := Classical.choose (isolated_prime_power 2 n 2 prime_two)
  have he (n : Nat) := Classical.choose_spec (isolated_prime_power 2 n 2 prime_two)
  refine ⟨fun n => 2^(e n), ?_, ?_⟩
  · intro n
    refine ⟨Nat.pow_pos (by decide), ?_⟩
    intro i hi
    by_cases hz : i = 0
    · subst i
      simp only [Nat.add_zero]
      exact composite_not_prime (power_composite 2 (e n) prime_two (he n).2.1)
    · exact composite_not_prime (((he n).2.2.2 i (by omega) hi).1.1)
  · intro n
    exact ⟨2, e n, prime_two, Nat.lt_trans (by decide : 0 < 1) (he n).2.1, rfl⟩

#print axioms Lawson_024_05_counterexample
#print axioms isolation_progression
#print axioms isolated_prime_power
end PrimePowerIsolation
