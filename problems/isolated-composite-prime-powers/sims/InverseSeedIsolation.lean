import Std

namespace InverseSeedIsolation

def Prime (q : Nat) : Prop := 1 < q ∧ ∀ d : Nat, d ∣ q → d = 1 ∨ d = q

def ExactVal (q v n : Nat) : Prop := q^v ∣ n ∧ ¬ q^(v+1) ∣ n

def PerfectPower (n : Nat) : Prop :=
  ∃ b e : Nat, 2 ≤ b ∧ 2 ≤ e ∧ n = b^e

theorem coprime_of_prime_not_dvd {q c : Nat} (hq : Prime q) (hc : ¬ q ∣ c) :
    Nat.Coprime q c := by
  have H := hq.2 (q.gcd c) (Nat.gcd_dvd_left q c)
  rcases H with h | h
  · exact h
  · exact False.elim (hc (h ▸ Nat.gcd_dvd_right q c))

theorem factor_off_prime_power (q n : Nat) (hq : 1 < q) (hn : 0 < n) :
    ∃ w c : Nat, n = q^w * c ∧ ¬ q ∣ c := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases H : q ∣ n
    · obtain ⟨c, hc⟩ := H
      have hcp : 0 < c := by
        cases c with
        | zero => simp at hc; omega
        | succ c => omega
      have hc_lt : c < n := by
        have : c < q * c := by
          calc
            c = 1*c := by simp
            _ < q*c := Nat.mul_lt_mul_of_pos_right hq hcp
        omega
      obtain ⟨w, d, he, hd⟩ := ih c hc_lt hcp
      refine ⟨w+1, d, ?_, hd⟩
      rw [hc, he, Nat.pow_succ]
      simp [Nat.mul_comm, Nat.mul_left_comm]
    · exact ⟨0,n,by simp,H⟩

theorem exact_val_unique {q w c v : Nat} (hq : 1 < q) (hc : ¬ q ∣ c)
    (hv : ExactVal q v (q^w*c)) : v = w := by
  have hqpos : 0 < q := by omega
  apply Classical.byContradiction
  intro h
  rcases Nat.lt_or_gt_of_ne h with hlt | hgt
  · apply hv.2
    exact Nat.dvd_trans (Nat.pow_dvd_pow q (by omega)) (Nat.dvd_mul_right _ _)
  · have H : q^(w+1) ∣ q^w*c :=
      Nat.dvd_trans (Nat.pow_dvd_pow q (by omega)) hv.1
    rw [Nat.pow_succ] at H
    exact hc (Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos hqpos) H)

theorem exact_val_power_exponent_dvd {q v b e : Nat}
    (hq : Prime q) (hb : 0 < b) (hv : ExactVal q v (b^e)) :
    e ∣ v := by
  obtain ⟨w,c,he,hc⟩ := factor_off_prime_power q b hq.1 hb
  have hcc : Nat.Coprime q c := coprime_of_prime_not_dvd hq hc
  have hn : ¬ q ∣ c^e := by
    intro hd
    have H := (hcc.pow_right e).eq_one_of_dvd hd
    have := hq.1
    omega
  have hv' : ExactVal q v (q^(w*e)*c^e) := by
    rw [Nat.pow_mul, ← Nat.mul_pow, ← he]
    exact hv
  have h := exact_val_unique hq.1 hn hv'
  rw [h]
  exact Nat.dvd_mul_left _ _

def valuationGcd : List (Nat × Nat) → Nat
  | [] => 0
  | (_, v) :: tail => Nat.gcd v (valuationGcd tail)

theorem dvd_valuationGcd (e : Nat) (L : List (Nat × Nat))
    (h : ∀ x ∈ L, e ∣ x.2) : e ∣ valuationGcd L := by
  induction L with
  | nil => simp [valuationGcd]
  | cons x xs ih =>
    exact Nat.dvd_gcd (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem not_perfect_power_of_exact_valuations (n : Nat) (L : List (Nat × Nat))
    (hcert : ∀ x ∈ L, Prime x.1 ∧ ExactVal x.1 x.2 n)
    (hgcd : valuationGcd L = 1) : ¬ PerfectPower n := by
  rintro ⟨b,e,hb,he,rfl⟩
  have hd : e ∣ valuationGcd L := dvd_valuationGcd e L (by
    intro x hx
    exact exact_val_power_exponent_dvd (hcert x hx).1 (by omega) (hcert x hx).2)
  rw [hgcd, Nat.dvd_one] at hd
  omega

theorem inverse_seed_dvd_iff (a b i d : Int) (h : d ∣ a*b - 1) :
    d ∣ b+i ↔ d ∣ 1+a*i := by
  constructor
  · intro hn
    have hd : d ∣ a*(b+i) := Int.dvd_trans hn (Int.dvd_mul_left _ _)
    have hs := Int.dvd_sub hd h
    have eq : a*(b+i)-(a*b-1) = 1+a*i := by
      simp only [Int.mul_add]
      omega
    rw [eq] at hs
    exact hs
  · intro hs
    have hd : d ∣ b*(1+a*i) := Int.dvd_trans hs (Int.dvd_mul_left _ _)
    have hdi : d ∣ (a*b-1)*i := Int.dvd_trans h (Int.dvd_mul_right _ _)
    have hn := Int.dvd_sub hd hdi
    have eq : b*(1+a*i)-(a*b-1)*i = b+i := by
      simp only [Int.mul_add, Int.mul_one, Int.sub_mul, Int.one_mul,
        ← Int.mul_assoc, Int.mul_comm b a]
      omega
    rw [eq] at hn
    exact hn

theorem natAbs_pow_dvd_iff (q v : Nat) (z : Int) :
    q^v ∣ z.natAbs ↔ (q:Int)^v ∣ z := by
  rw [← Int.natCast_pow, ← Int.dvd_natAbs]
  exact Int.natCast_dvd_natCast.symm

theorem inverse_seed_exact_val (a b i : Int) (q v : Nat)
    (h : (q:Int)^(v+1) ∣ a*b - 1) :
    ExactVal q v (b+i).natAbs ↔ ExactVal q v (1+a*i).natAbs := by
  have hd : (q:Int)^v ∣ a*b-1 := Int.dvd_trans (by
    rw [Int.pow_succ]
    exact Int.dvd_mul_right _ _) h
  simp only [ExactVal, natAbs_pow_dvd_iff]
  rw [inverse_seed_dvd_iff a b i _ hd, inverse_seed_dvd_iff a b i _ h]

theorem inverse_seed_no_perfect_power (a b i : Int) (L : List (Nat × Nat))
    (hperiod : ∀ x ∈ L, (x.1:Int)^(x.2+1) ∣ a*b-1)
    (hcert : ∀ x ∈ L, Prime x.1 ∧ ExactVal x.1 x.2 (1+a*i).natAbs)
    (hgcd : valuationGcd L = 1) : ¬ PerfectPower (b+i).natAbs := by
  apply not_perfect_power_of_exact_valuations _ L _ hgcd
  intro x hx
  exact ⟨(hcert x hx).1,
    (inverse_seed_exact_val a b i x.1 x.2 (hperiod x hx)).mpr (hcert x hx).2⟩


def Composite (n : Nat) : Prop := ∃ q : Nat, 1 < q ∧ q < n ∧ q ∣ n

theorem inverse_seed_power_certificate (A i : Int) (a m : Nat)
    (L : List (Nat × Nat))
    (hperiod : ∀ x ∈ L, (x.1:Int)^(x.2+1) ∣ A^(a+m)-1)
    (hcert : ∀ x ∈ L, Prime x.1 ∧ ExactVal x.1 x.2 (1+A^a*i).natAbs)
    (hgcd : valuationGcd L = 1)
    (hwitness : ∃ x ∈ L, 0 < x.2 ∧ x.1 < (A^m+i).natAbs) :
    Composite (A^m+i).natAbs ∧ ¬ PerfectPower (A^m+i).natAbs := by
  have hp : ∀ x ∈ L, (x.1:Int)^(x.2+1) ∣ A^a*A^m-1 := by
    intro x hx
    rw [← Int.pow_add]
    exact hperiod x hx
  refine ⟨?_, inverse_seed_no_perfect_power (A^a) (A^m) i L hp hcert hgcd⟩
  obtain ⟨x,hx,hv,hlt⟩ := hwitness
  have H := (inverse_seed_exact_val (A^a) (A^m) i x.1 x.2 (hp x hx)).mpr
    (hcert x hx).2
  have hdiv : x.1^1 ∣ x.1^x.2 := Nat.pow_dvd_pow _ (by omega)
  refine ⟨x.1,(hcert x hx).1.1,hlt,?_⟩
  simpa using Nat.dvd_trans hdiv H.1

#print axioms factor_off_prime_power
#print axioms exact_val_power_exponent_dvd
#print axioms not_perfect_power_of_exact_valuations
#print axioms inverse_seed_exact_val
#print axioms inverse_seed_no_perfect_power
#print axioms inverse_seed_power_certificate

end InverseSeedIsolation
