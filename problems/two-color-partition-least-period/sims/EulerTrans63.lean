import Std

namespace EulerTrans63

-- A finite list of all positive divisors, with no repeated entries.
def divisors (n : Nat) : List Nat :=
  (List.range (n+1)).filter (fun d => decide (0 < d ∧ d ∣ n))

theorem mem_divisors {d n : Nat} (hn : 0 < n) :
    d ∈ divisors n ↔ 0 < d ∧ d ∣ n := by
  simp only [divisors, List.mem_filter, List.mem_range, decide_eq_true_eq]
  constructor
  · intro h
    exact h.2
  · intro h
    exact ⟨by have := Nat.le_of_dvd hn h.2; omega, h⟩

theorem divisors_nodup (n : Nat) : (divisors n).Nodup := by
  exact List.Pairwise.filter _ List.nodup_range

-- Genuine divisor splitting and uniqueness, not a prime-factorization axiom.
theorem coprime_divisor_factorization {a b d : Nat} (ha : 0 < a) (hb : 0 < b)
    (hc : Nat.Coprime a b) (hd : d ∣ a*b) :
    ∃ x y, x ∈ divisors a ∧ y ∈ divisors b ∧ x*y = d ∧
      (∀ u v, u ∈ divisors a → v ∈ divisors b → u*v = d → u = x ∧ v = y) := by
  obtain ⟨x,y,hx,hy,hxy⟩ := Nat.dvd_mul.mp hd
  have hx0 : 0 < x := by
    by_cases h : x = 0
    · subst x
      have := Nat.eq_zero_of_zero_dvd hx
      omega
    · omega
  have hy0 : 0 < y := by
    by_cases h : y = 0
    · subst y
      have := Nat.eq_zero_of_zero_dvd hy
      omega
    · omega
  refine ⟨x,y,(mem_divisors ha).2 ⟨hx0,hx⟩,(mem_divisors hb).2 ⟨hy0,hy⟩,hxy,?_⟩
  intro u v hu hv huv
  have hu' := (mem_divisors ha).1 hu
  have hv' := (mem_divisors hb).1 hv
  have hvco := (hc.coprime_dvd_right hv'.2).symm
  have hyco := (hc.coprime_dvd_right hy).symm
  have e1 : Nat.gcd (u*v) a = u := by
    rw [hvco.gcd_mul_right_cancel u, Nat.gcd_eq_left hu'.2]
  have e2 : Nat.gcd (x*y) a = x := by
    rw [hyco.gcd_mul_right_cancel x, Nat.gcd_eq_left hx]
  have he : u = x := by rw [huv] at e1; rw [hxy] at e2; exact e1.symm.trans e2
  subst u
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hx0 (huv.trans hxy.symm)⟩

-- The actual prime-step partition used in the translate extraction argument.
def IsPrime (l : Nat) : Prop := 1 < l ∧ ∀ d : Nat, d ∣ l → d = 1 ∨ d = l

theorem prime_divisor_partition {l n d : Nat} (hl : IsPrime l) (hn : 0 < n)
    (hc : Nat.Coprime l n) :
    d ∈ divisors (l*n) ↔ d ∈ divisors n ∨ ∃ e, e ∈ divisors n ∧ d = l*e := by
  have hl0 : 0 < l := by have := hl.1; omega
  rw [mem_divisors (Nat.mul_pos hl0 hn)]
  constructor
  · intro hd
    obtain ⟨x,y,hx,hy,hxy,_⟩ := coprime_divisor_factorization hl0 hn hc hd.2
    rcases hl.2 x ((mem_divisors hl0).1 hx).2 with h | h
    · left
      have hdy : y = d := by simpa [h] using hxy
      rwa [← hdy]
    · right
      exact ⟨y,hy,by simpa [h] using hxy.symm⟩
  · intro hd
    rcases hd with hd | ⟨e,he,hde⟩
    · have h := (mem_divisors hn).1 hd
      exact ⟨h.1,Nat.dvd_mul_left_of_dvd h.2 l⟩
    · have h := (mem_divisors hn).1 he
      subst d
      exact ⟨Nat.mul_pos hl0 h.1,Nat.mul_dvd_mul_left l h.2⟩

theorem prime_step_disjoint {l n d e : Nat} (hl : IsPrime l) (hn : 0 < n)
    (hc : Nat.Coprime l n) (hd : d ∈ divisors n) (_he : e ∈ divisors n) : d ≠ l*e := by
  intro h
  have hl_d : l ∣ d := by rw [h]; exact Nat.dvd_mul_right l e
  have hl_n : l ∣ n := Nat.dvd_trans hl_d ((mem_divisors hn).1 hd).2
  have h1 := hc.eq_one_of_dvd hl_n
  have := hl.1
  omega

-- Summing over the prime-step partition is a checked finite equality.
theorem prime_step_perm {l n : Nat} (hl : IsPrime l) (hn : 0 < n)
    (hc : Nat.Coprime l n) :
    (divisors (l*n)).Perm (divisors n ++ (divisors n).map (fun d => l*d)) := by
  have hl0 : 0 < l := by have := hl.1; omega
  apply (List.perm_ext_iff_of_nodup (divisors_nodup _) ?_).2
  · intro d
    rw [prime_divisor_partition hl hn hc]
    simp only [List.mem_append,List.mem_map]
    constructor
    · intro h
      rcases h with h | ⟨e,he,hde⟩
      · exact Or.inl h
      · exact Or.inr ⟨e,he,hde.symm⟩
    · intro h
      rcases h with h | ⟨e,he,hde⟩
      · exact Or.inl h
      · exact Or.inr ⟨e,he,hde.symm⟩
  · rw [List.nodup_append]
    refine ⟨divisors_nodup _,?_,?_⟩
    · exact List.Pairwise.map _ (fun a b h he => h (Nat.eq_of_mul_eq_mul_left hl0 he)) (divisors_nodup _)
    · intro d hd x hmem
      obtain ⟨e,he,hde⟩ := List.mem_map.1 hmem
      subst x
      exact prime_step_disjoint hl hn hc hd he

theorem sum_perm_int {xs ys : List Int} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b l => simp [Int.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

def divisorSum (w : Nat → Int) (n : Nat) : Int := ((divisors n).map w).sum

theorem translate_identity {l n : Nat} (hl : IsPrime l) (hn : 0 < n)
    (hc : Nat.Coprime l n) (w : Nat → Int) :
    divisorSum w (l*n) - divisorSum w n = divisorSum (fun d => w (l*d)) n := by
  have h := sum_perm_int ((prime_step_perm hl hn hc).map w)
  simp only [List.map_append,List.map_map,List.sum_append_int,Function.comp_def] at h
  unfold divisorSum
  omega

-- Periodicity of exponent orbit sums and of the logarithmic weights.
def PeriodicMod (a : Nat → Int) (M : Nat) : Prop :=
  ∀ x y, x % M = y % M → a x = a y

def orbitSum (a : Nat → Int) (p d : Nat) : Nat → Int
  | 0 => 0
  | k+1 => orbitSum a p d k + (p:Int)^k * a (d*p^k)

theorem orbitSum_periodic {a : Nat → Int} {M : Nat} (h : PeriodicMod a M)
    (p x y K : Nat) (hxy : x % M = y % M) :
    orbitSum a p x K = orbitSum a p y K := by
  induction K with
  | zero => rfl
  | succ k ih =>
    have he : (x*p^k)%M = (y*p^k)%M := by rw [Nat.mul_mod, Nat.mul_mod y, hxy]
    simp only [orbitSum,ih,h _ _ he]

-- Unique minimal nonzero coefficient in a divisor sum.
theorem smallest_support_survives (w : Nat → Int) {d : Nat} (hd : 0 < d)
    (hmin : ∀ i, 0 < i → i < d → w i = 0) : divisorSum w d = w d := by
  have hm : d ∈ divisors d := (mem_divisors hd).2 ⟨hd,Nat.dvd_refl _⟩
  have hz : ∀ i, i ∈ divisors d → i ≠ d → w i = 0 := by
    intro i hi hne
    have h := (mem_divisors hd).1 hi
    exact hmin i h.1 (by have := Nat.le_of_dvd hd h.2; omega)
  unfold divisorSum
  generalize he : divisors d = xs at hm hz
  have hnd : xs.Nodup := he ▸ divisors_nodup d
  clear he
  induction xs with
  | nil => simp at hm
  | cons a xs ih =>
    rw [List.nodup_cons] at hnd
    by_cases h : a = d
    · subst a
      have hzero : (xs.map w).sum = 0 := by
        have he : ∀ i, i ∈ xs → w i = 0 := by
          intro i hi
          exact hz i (by simp [hi]) (by intro h; subst i; exact hnd.1 hi)
        clear ih hm hz hnd
        induction xs with
        | nil => rfl
        | cons a xs ih =>
          simp only [List.map_cons,List.sum_cons]
          rw [he a (by simp), ih (by intro i hi; exact he i (by simp [hi]))]
          simp
      simp [hzero]
    · have ha : w a = 0 := hz a (by simp) h
      have hmem : d ∈ xs := by simpa [h, Ne.symm h] using hm
      simp [ha,ih hmem (fun i hi hne => hz i (by simp [hi]) hne) hnd.2]

-- An eventual-periodic function cannot have the prime-power values a+1
-- in positive characteristic when the prime is 1 modulo its period.
theorem pow_residue_one (l T : Nat) (h : l % T = 1 % T) (a : Nat) :
    l^a % T = 1 % T := by
  induction a with
  | zero => rfl
  | succ a ih =>
    rw [Nat.pow_succ, Nat.mul_mod, ih, h, ← Nat.mul_mod, Nat.one_mul]

theorem power_ge_succ {l : Nat} (h : 1 < l) (a : Nat) : a+1 ≤ l^a := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Nat.pow_succ]
    have he := Nat.mul_le_mul_left (l^a) (show 2 ≤ l by omega)
    omega

theorem prime_power_period_contradiction (p l T N : Nat) (hp : 1 < p) (hl : 1 < l)
    (hres : l % T = 1 % T) (f : Nat → Nat)
    (hperiod : ∀ m n, N ≤ m → N ≤ n → m % T = n % T → f m = f n)
    (hpow : ∀ a, f (l^a) = (a+1)%p) : False := by
  have h1 := power_ge_succ hl N
  have h2 := power_ge_succ hl (N+1)
  have he := hperiod (l^N) (l^(N+1)) (by omega) (by omega)
    ((pow_residue_one l T hres N).trans (pow_residue_one l T hres (N+1)).symm)
  rw [hpow,hpow] at he
  have hs : (N+1+1)%p = ((N+1)%p+1)%p := by
    rw [Nat.add_mod, Nat.mod_eq_of_lt hp]
  rw [hs] at he
  have hr := Nat.mod_lt (N+1) (by omega : 0 < p)
  by_cases hlt : (N+1)%p+1 < p
  · rw [Nat.mod_eq_of_lt hlt] at he
    omega
  · have hEq : (N+1)%p+1=p := by omega
    rw [hEq,Nat.mod_self] at he
    omega

-- The finite weighted sums over p-power orbits split at any index.
theorem orbitSum_append (w : Nat → Int) (p d i j : Nat) :
    orbitSum w p d (i+j) = orbitSum w p d i + (p:Int)^i * orbitSum w p (d*p^i) j := by
  induction j with
  | zero => simp [orbitSum]
  | succ j ih =>
    rw [Nat.add_succ, orbitSum, ih, orbitSum, Int.mul_add, Int.pow_add,
      Nat.pow_add, ← Nat.mul_assoc, ← Int.mul_assoc, Int.add_assoc]

#print axioms coprime_divisor_factorization
#print axioms prime_divisor_partition
#print axioms prime_step_disjoint
#print axioms prime_step_perm
#print axioms translate_identity
#print axioms orbitSum_periodic
#print axioms smallest_support_survives
#print axioms prime_power_period_contradiction
#print axioms orbitSum_append
end EulerTrans63
