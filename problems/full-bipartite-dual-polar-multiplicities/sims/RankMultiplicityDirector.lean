import Std

namespace RankMultiplicityDirector

/-- Coefficients on the nonnegative half of a symmetric Laurent polynomial.
    a is the weight of the monomer's central term, b the dimer weight. -/
def step (a b : Nat) (f h : Nat → Nat) : Nat → Nat
  | 0 => a * f 0 + 2 * f 1 + b * h 0
  | k+1 => f k + a * f (k+1) + f (k+2) + b * h (k+1)

def decreasing (f : Nat → Nat) : Prop := ∀ k, f (k+1) ≤ f k

def strictThrough (d : Nat) (f : Nat → Nat) : Prop :=
  ∀ k, k < d → f (k+1) < f k

theorem step_decreasing (a b : Nat) (f h : Nat → Nat)
    (ha : 1 ≤ a) (hf : decreasing f) (hh : decreasing h) :
    decreasing (step a b f h) := by
  intro k
  cases k with
  | zero =>
    obtain ⟨c, hc⟩ : ∃ c, a = c+1 := ⟨a-1, by omega⟩
    subst a
    simp only [step, Nat.add_mul, Nat.one_mul]
    have h1 := Nat.mul_le_mul_left c (hf 0)
    have h2 := hf 1
    have h3 := Nat.mul_le_mul_left b (hh 0)
    simp only [Nat.zero_add, Nat.reduceAdd] at *
    omega
  | succ k =>
    simp only [step]
    have h1 := hf k
    have h2 := Nat.mul_le_mul_left a (hf (k+1))
    have h3 := hf (k+2)
    have h4 := Nat.mul_le_mul_left b (hh (k+1))
    simp only [Nat.add_assoc, Nat.reduceAdd] at *
    omega

theorem step_strict (a b d : Nat) (f h : Nat → Nat)
    (ha : 2 ≤ a) (hd : 1 ≤ d) (hf : decreasing f) (hh : decreasing h)
    (hs : strictThrough d f) : strictThrough (d+1) (step a b f h) := by
  intro k hk
  cases k with
  | zero =>
    obtain ⟨c, hc⟩ : ∃ c, a = c+2 := ⟨a-2, by omega⟩
    subst a
    simp only [step, Nat.add_mul]
    have h1 := Nat.mul_le_mul_left c (hf 0)
    have h2 := hs 0 (by omega)
    have h3 := hf 1
    have h4 := Nat.mul_le_mul_left b (hh 0)
    simp only [Nat.zero_add, Nat.reduceAdd] at *
    omega
  | succ k =>
    simp only [step]
    have h1 := hs k (by omega)
    have h2 := Nat.mul_le_mul_left a (hf (k+1))
    have h3 := hf (k+2)
    have h4 := Nat.mul_le_mul_left b (hh (k+1))
    simp only [Nat.add_assoc, Nat.reduceAdd] at *
    omega

def delta (k : Nat) : Nat := if k = 0 then 1 else 0

def rankOne (E k : Nat) : Nat := if k = 0 then E-1 else if k = 1 then 1 else 0

theorem delta_decreasing : decreasing delta := by
  intro k; cases k <;> simp [delta]

theorem rankOne_decreasing (E : Nat) (hE : 2 ≤ E) : decreasing (rankOne E) := by
  intro k; cases k with
  | zero => simp [rankOne]; omega
  | succ k => cases k <;> simp [rankOne]

theorem rankTwo_strict (a b E : Nat) (ha : 2 ≤ a) (hb : 1 ≤ b) (hE : 2 ≤ E) :
    strictThrough 2 (step a b (rankOne E) delta) := by
  intro k hk
  have hcase : k = 0 ∨ k = 1 := by omega
  rcases hcase with rfl | rfl
  · simp [step, rankOne, delta]
    obtain ⟨c, hc⟩ : ∃ c, a = c+2 := ⟨a-2, by omega⟩
    subst a
    have hm : c ≤ c*(E-1) := by
      simpa using Nat.mul_le_mul_left c (show 1 ≤ E-1 by omega)
    simp only [Nat.add_mul]
    omega
  · simp [step, rankOne, delta]
    omega

/-- The nonnegative-half recurrence, valid for every integer q,E >= 2. -/
def coeff (q E : Nat) : Nat → Nat → Nat
  | 0 => delta
  | 1 => rankOne E
  | n+2 => step ((E-1)*q^(n+1)) ((q^(n+1)-1)*(1+E*q^n))
      (coeff q E (n+1)) (coeff q E n)

theorem pow_ge_two (q n : Nat) (hq : 2 ≤ q) : 2 ≤ q^(n+1) := by
  rw [Nat.pow_succ]
  have hp : 1 ≤ q^n := Nat.one_le_pow n q (by omega)
  have hm := Nat.mul_le_mul_right q hp
  simp at hm
  omega

theorem a_ge_two (q E n : Nat) (hq : 2 ≤ q) (hE : 2 ≤ E) :
    2 ≤ (E-1)*q^(n+1) := by
  have hm := Nat.mul_le_mul_right (q^(n+1)) (show 1 ≤ E-1 by omega)
  simp at hm
  have hp := pow_ge_two q n hq
  omega

theorem b_pos (q E n : Nat) (hq : 2 ≤ q) :
    1 ≤ (q^(n+1)-1)*(1+E*q^n) := by
  have h1 := pow_ge_two q n hq
  have h2 := Nat.mul_le_mul (show 1 ≤ q^(n+1)-1 by omega) (show 1 ≤ 1+E*q^n by omega)
  simpa using h2

theorem coeff_decreasing (q E : Nat) (hq : 2 ≤ q) (hE : 2 ≤ E) (d : Nat) :
    decreasing (coeff q E d) := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    match d with
    | 0 => exact delta_decreasing
    | 1 => exact rankOne_decreasing E hE
    | n+2 =>
      simp only [coeff]
      exact step_decreasing _ _ _ _ (by have := a_ge_two q E n hq hE; omega)
        (ih (n+1) (by omega)) (ih n (by omega))

theorem coeff_strict (q E : Nat) (hq : 2 ≤ q) (hE : 2 ≤ E) (d : Nat) :
    2 ≤ d → strictThrough d (coeff q E d) := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    intro hd
    match d with
    | 0 => omega
    | 1 => omega
    | 2 => exact rankTwo_strict _ _ E (a_ge_two q E 0 hq hE) (b_pos q E 0 hq) hE
    | n+3 =>
      simp only [coeff]
      exact step_strict _ _ (n+2) _ _ (a_ge_two q E (n+1) hq hE) (by omega)
        (coeff_decreasing q E hq hE (n+2)) (coeff_decreasing q E hq hE (n+1))
        (ih (n+2) (by omega) (by omega))

#print axioms step_decreasing
#print axioms step_strict
#print axioms coeff_strict
end RankMultiplicityDirector
