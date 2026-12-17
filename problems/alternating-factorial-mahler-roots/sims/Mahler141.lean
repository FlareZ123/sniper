import Lean

namespace Mahler141

-- Literal factorial quotient, with the factors divisible by p removed.
def fac : Nat -> Nat
  | 0 => 1
  | n+1 => fac n * (n+1)

def intervalProd (a : Nat) : Nat -> Nat
  | 0 => 1
  | n+1 => intervalProd a n * (a+n+1)

def unitProd (p : Nat) : Nat -> Nat
  | 0 => 1
  | k+1 => unitProd p k * intervalProd (p*k) (p-1)

theorem fac_add (a b : Nat) : fac (a+b) = fac a * intervalProd a b := by
  induction b with
  | zero => simp [intervalProd]
  | succ b ih =>
    rw [show a+b.succ = (a+b)+1 by omega, fac, ih, intervalProd]
    grind

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos ih (by omega)

theorem factorial_split (p k : Nat) (hp : 0 < p) :
    fac (p*k) = p^k * fac k * unitProd p k := by
  induction k with
  | zero => simp [fac, unitProd]
  | succ k ih =>
    rw [Nat.mul_succ, fac_add, ih]
    have hb : intervalProd (p*k) p = intervalProd (p*k) (p-1) * (p*k+p) := by
      conv => lhs; arg 2; rw [show p = (p-1)+1 by omega]
      rw [intervalProd]
      congr 1
      all_goals omega
    rw [hb, Nat.pow_succ, fac, unitProd]
    grind

theorem factorial_quotient (p k : Nat) (hp : 0 < p) :
    fac (p*k) / (p^k * fac k) = unitProd p k := by
  rw [factorial_split p k hp]
  have hh : 0 < p^k * fac k := Nat.mul_pos (Nat.pow_pos hp) (fac_pos k)
  exact Nat.mul_div_cancel_left _ hh

def term (p k : Nat) : Int :=
  if (k/p)%2 = 0 then (unitProd p k : Int) else -(unitProd p k : Int)

def sumTerms (p : Nat) : Nat -> Int
  | 0 => 0
  | n+1 => sumTerms p n + term p (n+1)

theorem literal_term (p k : Nat) (hp : 0 < p) :
    term p k = (-1 : Int)^(k/p) * (fac (p*k) / (p^k * fac k) : Nat) := by
  rw [factorial_quotient p k hp]
  unfold term
  have h : (-1 : Int)^(k/p) = if (k/p)%2 = 0 then 1 else -1 := by
    generalize k/p = n
    induction n with
    | zero => decide
    | succ n ih =>
      rw [Int.pow_succ, ih]
      split <;> split <;> simp_all <;> omega
  rw [h]
  split <;> simp

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binary_bases : sumTerms 2 32 % 512 = 256 ∧ sumTerms 2 16 % 256 = 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binary_root_screen : ∀ r : Fin 32, sumTerms 2 r.val % 64 = 0 ↔ r.val = 0 ∨ r.val = 16 := by decide

-- A one-step residue lift with arbitrary positive base, not merely primes.
theorem unique_digit (p M a : Int) (hp : 0 < p) (hM : 0 < M) :
    ∃ d : Int, 0 ≤ d ∧ d < p ∧ M*p ∣ M*(a+d) ∧
      ∀ e : Int, 0 ≤ e → e < p → M*p ∣ M*(a+e) → e = d := by
  let d := (-a) % p
  have hd0 : 0 ≤ d := Int.emod_nonneg _ (by omega)
  have hdp : d < p := Int.emod_lt_of_pos _ hp
  have hd : p ∣ a+d := by
    refine ⟨-((-a)/p), ?_⟩
    have he := Int.emod_add_mul_ediv (-a) p
    change d + p*((-a)/p) = -a at he
    grind
  refine ⟨d, hd0, hdp, Int.mul_dvd_mul_left M hd, ?_⟩
  intro e he0 hep he
  have he' := (Int.mul_dvd_mul_iff_left (by omega : M ≠ 0)).mp he
  have heq : p ∣ e-d := by
    have hh := Int.dvd_sub he' hd
    have h : a+e-(a+d) = e-d := by omega
    rwa [h] at hh
  have hmod := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr (Int.emod_eq_zero_of_dvd heq)
  rwa [Int.emod_eq_of_lt he0 hep, Int.emod_eq_of_lt hd0 hdp] at hmod

-- The congruence premise is the block-isometry arithmetic in the manuscript.
-- This theorem proves completeness and uniqueness of the next residue level.
theorem lift_root_residue (F : Int -> Int) (p M r : Int)
    (hp : 1 < p) (hM : 0 < M) (hr0 : 0 ≤ r) (hrM : r < M)
    (hr : M ∣ F r)
    (huniq : ∀ s : Int, 0 ≤ s → s < M → M ∣ F s → s = r)
    (hstep : ∀ x d : Int, 0 ≤ x → x < M → 0 ≤ d → d < p →
       M*p ∣ F (x+M*d) - (F x+M*d)) :
    ∃ x : Int, 0 ≤ x ∧ x < M*p ∧ M*p ∣ F x ∧ x%M = r ∧
      ∀ y : Int, 0 ≤ y → y < M*p → M*p ∣ F y → y = x := by
  obtain ⟨a, ha⟩ := hr
  obtain ⟨d, hd0, hdp, hd, hdu⟩ := unique_digit p M a (by omega) hM
  let x := r+M*d
  have hx0 : 0 ≤ x := by
    have h := Int.mul_nonneg (by omega : 0 ≤ M) hd0
    change 0 ≤ r+M*d
    omega
  have hxM : x < M*p := by
    have h := Int.mul_le_mul_of_nonneg_left (by omega : d+1 ≤ p) (by omega : 0 ≤ M)
    rw [Int.mul_add, Int.mul_one] at h
    change r+M*d < M*p
    omega
  have hxdiv : M*p ∣ F x := by
    have hs := hstep r d hr0 hrM hd0 hdp
    change M*p ∣ F x-(F r+M*d) at hs
    rw [ha] at hs
    have h := Int.dvd_add hs hd
    have he : F x-(M*a+M*d)+M*(a+d) = F x := by grind
    rwa [he] at h
  have hxmod : x%M = r := by
    change (r+M*d)%M = r
    rw [Int.add_mul_emod_self_left, Int.emod_eq_of_lt hr0 hrM]
  refine ⟨x, hx0, hxM, hxdiv, hxmod, ?_⟩
  intro y hy0 hyM hydiv
  let s := y%M
  let e := y/M
  have hs0 : 0 ≤ s := Int.emod_nonneg _ (by omega)
  have hsM : s < M := Int.emod_lt_of_pos _ hM
  have he0 : 0 ≤ e := Int.ediv_nonneg hy0 (by omega)
  have hep : e < p := by
    apply Int.ediv_lt_of_lt_mul hM
    rwa [Int.mul_comm]
  have hy : s+M*e = y := Int.emod_add_mul_ediv y M
  have hz := hstep s e hs0 hsM he0 hep
  rw [hy] at hz
  have hv : M*p ∣ F s+M*e := by
    have h := Int.dvd_sub hydiv hz
    have hh : F y-(F y-(F s+M*e)) = F s+M*e := by omega
    rwa [hh] at h
  have hsmall := Int.dvd_trans (Int.dvd_mul_right M p) hv
  have hsr : M ∣ F s := by
    have hh := Int.dvd_sub hsmall (Int.dvd_mul_right M e)
    have h : F s+M*e-M*e = F s := by omega
    rwa [h] at hh
  have hsr' := huniq s hs0 hsM hsr
  rw [hsr', ha, ← Int.mul_add] at hv
  have hed := hdu e he0 hep hv
  change y = r+M*d
  rw [← hy, hsr', hed]

-- Complete inverse-limit residue system: the continuous extension is treated
-- in the accompanying prose proof, rather than assumed in the Lean theorem.
theorem unique_roots_all_levels (F : Int -> Int) (p : Int) (hp : 1 < p)
    (hstep : ∀ j : Nat, ∀ x d : Int, 0 ≤ x → x < p^j → 0 ≤ d → d < p →
       p^(j+1) ∣ F (x+p^j*d) - (F x+p^j*d)) :
    ∀ j : Nat, ∃ r : Int, 0 ≤ r ∧ r < p^j ∧ p^j ∣ F r ∧
      ∀ s : Int, 0 ≤ s → s < p^j → p^j ∣ F s → s = r := by
  intro j
  induction j with
  | zero =>
    refine ⟨0, by decide, by simp, by simp, ?_⟩
    intro s hs0 hs _
    simp at hs
    omega
  | succ j ih =>
    obtain ⟨r, hr0, hrM, hr, huniq⟩ := ih
    have hm : 0 < p^j := Int.pow_pos (by omega)
    have hs : ∀ x d : Int, 0 ≤ x → x < p^j → 0 ≤ d → d < p →
       p^j*p ∣ F (x+p^j*d) - (F x+p^j*d) := by
      intro x d hx0 hxm hd0 hdp
      simpa [Int.pow_succ] using hstep j x d hx0 hxm hd0 hdp
    obtain ⟨x, hx0, hxM, hx, _, hu⟩ :=
      lift_root_residue F p (p^j) r hp hm hr0 hrM hr huniq hs
    rw [Int.pow_succ]
    exact ⟨x, hx0, hxM, hx, hu⟩

-- Classify the only possible costly reduction paths at leading precision.
theorem path_defect (p q s : Int) :
    (p-1)*(5*q+2*s)-p*(3*q+s) = (2*p-5)*q+(p-2)*s := by grind

theorem large_prime_path (p q s r : Int) (hp : 5 ≤ p) (hq : 0 ≤ q)
    (hs : 0 ≤ s) (hs' : s ≤ 2) (hr : 1 ≤ r)
    (h : (2*p-5)*q+(p-2)*s ≤ p-1-r) :
    q = 0 ∧ (s = 0 ∨ s = 1 ∧ r = 1) := by
  have hpos := Int.mul_nonneg (by omega : 0 ≤ p-2) hs
  have hq0 : q = 0 := by
    by_cases hn : q = 0
    · exact hn
    have h1 := Int.mul_le_mul_of_nonneg_left (by omega : 1 ≤ q) (by omega : 0 ≤ 2*p-5)
    rw [Int.mul_one] at h1
    omega
  subst q
  simp at h
  constructor
  · rfl
  · by_cases h0 : s = 0
    · exact Or.inl h0
    · have h1 := Int.mul_le_mul_of_nonneg_left (by omega : 1 ≤ s) (by omega : 0 ≤ p-2)
      rw [Int.mul_one] at h1
      have hs1 : s = 1 := by
        by_cases hn : s = 1
        · exact hn
        have h2 := Int.mul_le_mul_of_nonneg_left (by omega : 2 ≤ s) (by omega : 0 ≤ p-2)
        omega
      exact Or.inr ⟨hs1, by omega⟩

theorem exceptional_three_path (q s : Int) (hq : 0 ≤ q) (hs : 0 ≤ s)
    (h : q+s ≤ 1) : 3*q+s = 0 ∨ 3*q+s = 1 ∨ 3*q+s = 3 := by omega

#print axioms literal_term
#print axioms binary_bases
#print axioms binary_root_screen
#print axioms unique_roots_all_levels
#print axioms path_defect
#print axioms large_prime_path
#print axioms exceptional_three_path

end Mahler141
