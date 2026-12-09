import Std

namespace StrictReduction79

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def freeProd (p : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => if p ∣ n+1 then freeProd p n else (n+1)*freeProd p n

def IsPrime (p : Nat) : Prop := 1 < p ∧ ∀ d, d ∣ p → d=1 ∨ d=p

theorem prime_factor (d : Nat) (hd : 1 < d) : ∃ p, IsPrime p ∧ p ∣ d := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    by_cases h : IsPrime d
    · exact ⟨d,h,Nat.dvd_refl d⟩
    · have hnot : ¬ ∀ e, e ∣ d → e=1 ∨ e=d := by
        intro h'
        exact h ⟨hd,h'⟩
      have hex : ∃ e, e ∣ d ∧ e ≠ 1 ∧ e ≠ d := by
        classical
        apply Classical.byContradiction
        intro hn
        apply hnot
        intro e he
        by_cases he1 : e=1
        · exact Or.inl he1
        · exact Or.inr (Classical.byContradiction (fun hed => hn ⟨e,he,he1,hed⟩))
      obtain ⟨e,he,he1,hed⟩ := hex
      have hepos : 0 < e := Nat.pos_of_dvd_of_pos he (by omega)
      have hel : e < d := by
        have hle := Nat.le_of_dvd (by omega : 0 < d) he
        omega
      obtain ⟨p,hp,hpe⟩ := ih e hel (by omega)
      exact ⟨p,hp,Nat.dvd_trans hpe he⟩

theorem prime_coprime (hp : IsPrime p) (h : ¬p ∣ n) : Nat.Coprime p n := by
  unfold Nat.Coprime
  rcases hp.2 (Nat.gcd p n) (Nat.gcd_dvd_left p n) with he|he
  · exact he
  · exact False.elim (h (he ▸ Nat.gcd_dvd_right p n))

theorem free_coprime (hp : IsPrime p) (n : Nat) : Nat.Coprime p (freeProd p n) := by
  induction n with
  | zero => simp [freeProd]
  | succ n ih =>
    by_cases h : p ∣ n+1
    · simpa [freeProd,h] using ih
    · simpa [freeProd,h] using (prime_coprime hp h).mul_right ih

theorem fac_decomp (_hp : 0 < p) (n : Nat) :
    fac n = p^(n/p)*fac (n/p)*freeProd p n := by
  induction n with
  | zero => simp [fac,freeProd]
  | succ n ih =>
    by_cases h : p ∣ n+1
    · simp only [fac,freeProd,h,ite_true,Nat.succ_div_of_dvd h,Nat.pow_succ]
      rw [ih]
      have hn : n+1 = p*(n/p+1) := by
        calc
          n+1 = ((n+1)/p)*p := (Nat.div_mul_cancel h).symm
          _ = p*(n/p+1) := by rw [Nat.succ_div_of_dvd h,Nat.mul_comm]
      rw [hn]
      ac_rfl
    · simp only [fac,freeProd,h,ite_false,Nat.succ_div_of_not_dvd h]
      rw [ih]
      ac_rfl

theorem prime_pow_not_dvd_fac (hp : IsPrime p) (n : Nat) (hn : 0 < n) :
    ¬ p^n ∣ fac n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hd
    have hp2 := hp.1
    have hq : n/p < n := Nat.div_lt_self hn hp2
    have hq2 : 2*(n/p) ≤ n := by
      calc
        2*(n/p) ≤ p*(n/p) := Nat.mul_le_mul_right _ (by omega)
        _ = (n/p)*p := Nat.mul_comm _ _
        _ ≤ n := Nat.div_mul_le_self n p
    rw [fac_decomp (p:=p) (by omega) n] at hd
    have hcop := (free_coprime hp n).pow_left n
    have hdiv : p^n ∣ p^(n/p)*fac (n/p) := hcop.dvd_of_dvd_mul_right hd
    have hexp : n = n/p + (n-n/p) := by omega
    have hpadd : p^n = p^(n/p)*p^(n-n/p) := by
      rw [← Nat.pow_add, ← hexp]
    rw [hpadd] at hdiv
    have hpos : 0 < p^(n/p) := Nat.pow_pos (by omega)
    have hdiv' : p^(n-n/p) ∣ fac (n/p) := (Nat.mul_dvd_mul_iff_left hpos).mp hdiv
    by_cases h0 : n/p=0
    · have h1 : p ∣ 1 := by
        rw [h0,Nat.sub_zero,fac] at hdiv'
        exact Nat.dvd_of_pow_dvd (by omega) hdiv'
      exact (by omega : ¬ p ≤ 1) (Nat.le_of_dvd (by decide) h1)
    · exact ih (n/p) hq (by omega) (Nat.pow_dvd_of_le_of_pow_dvd (by omega) hdiv')

theorem pow_not_dvd_fac (d n : Nat) (hd : 1 < d) (hn : 0 < n) :
    ¬ d^n ∣ fac n := by
  intro h
  obtain ⟨p,hp,hpd⟩ := prime_factor d hd
  have hpow : p^n ∣ d^n := (Nat.pow_dvd_pow_iff (by omega)).2 hpd
  exact prime_pow_not_dvd_fac hp n hn (Nat.dvd_trans hpow h)

theorem large_power_not_dvd_fac (d n k : Nat) (hd : 1 < d) (hn : 0 < n) (hk : n ≤ k) :
    ¬ d^k ∣ fac n := by
  intro h
  exact pow_not_dvd_fac d n hd hn (Nat.pow_dvd_of_le_of_pow_dvd hk h)

#print axioms prime_factor
#print axioms fac_decomp
#print axioms pow_not_dvd_fac
#print axioms large_power_not_dvd_fac
end StrictReduction79
