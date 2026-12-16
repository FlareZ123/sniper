import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000
open Lean.Grind Std
namespace Converters77

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

abbrev Poly (R : Type) := Nat → R

def constant (c : R) : Poly R
  | 0 => c
  | _+1 => 0

def mulLinear (r : R) (p : Poly R) : Poly R
  | 0 => -r * p 0
  | k+1 => p k - r * p (k+1)

def roots (c : R) : List R → Poly R
  | [] => constant c
  | r::rs => mulLinear r (roots c rs)

def realRooted (p : Poly R) : Prop :=
  ∃ (c : R) (rs : List R), c ≠ 0 ∧ p = roots c rs

def finite (p : Poly R) : Prop := ∃ N : Nat, ∀ k > N, p k = 0

def nonzero (p : Poly R) : Prop := ∃ k : Nat, p k ≠ 0

def iterate (T : Poly R → Poly R) : Nat → Poly R → Poly R
  | 0, p => p
  | n+1, p => T (iterate T n p)

-- Literal eventual quantifier; zero polynomials excluded exactly as in the source.
def converter (T : Poly R → Poly R) : Prop :=
  ∀ p : Poly R, finite p → nonzero p → ∃ N : Nat, ∀ n ≥ N, realRooted (iterate T n p)

-- Coefficient of x^k in (a0+a1*x+a2*x^2)*p' + (b0+b1*x)*p.
def step (a0 a1 a2 b0 b1 : R) (p : Poly R) : Poly R
  | 0 => a0 * p 1 + b0 * p 0
  | k+1 => a0 * ((k : R)+2) * p (k+2) +
            (a1*((k : R)+1)+b0)*p (k+1) + (a2*(k : R)+b1)*p k

def jet (p : Poly R) : R := p 1 ^ 2 - 2 * p 0 * p 2

theorem jet_linear (r : R) (p : Poly R) :
    jet (mulLinear r p) = p 0 ^ 2 + r^2 * jet p := by
  simp [jet, mulLinear]
  grind

theorem jet_roots (c : R) (rs : List R) : 0 ≤ jet (roots c rs) := by
  induction rs with
  | nil => simp [jet, roots, constant]; grind
  | cons r rs ih =>
    rw [roots, jet_linear]
    have h1 : 0 ≤ roots c rs 0 ^ 2 := OrderedRing.sq_nonneg
    have h2 : 0 ≤ r^2 := OrderedRing.sq_nonneg
    have h3 := OrderedRing.mul_nonneg h2 ih
    grind

theorem root_jet (p : Poly R) (h : realRooted p) : 0 ≤ jet p := by
  obtain ⟨c,rs,_,rfl⟩ := h
  exact jet_roots c rs

def shiftOne (p : Poly R) : Poly R
  | 0 => 0
  | k+1 => p k

def shift : Nat → Poly R → Poly R
  | 0,p => p
  | m+1,p => shiftOne (shift m p)

theorem shiftOne_inj {p q : Poly R} (h : shiftOne p = shiftOne q) : p = q := by
  funext k
  exact congrFun h (k+1)

theorem shiftOne_linear (r : R) (p : Poly R) :
    mulLinear r (shiftOne p) = shiftOne (mulLinear r p) := by
  funext k
  cases k with
  | zero => simp [mulLinear,shiftOne]; grind
  | succ k =>
    cases k <;> simp [mulLinear,shiftOne] <;> grind

theorem mulLinear_zero (p : Poly R) : mulLinear (0:R) p = shiftOne p := by
  funext k
  cases k <;> simp [mulLinear,shiftOne] <;> grind

theorem remove_zero (c : R) (rs : List R) (hc : c ≠ 0)
    (h : roots c rs 0 = 0) : ∃ ss, roots c rs = shiftOne (roots c ss) := by
  induction rs with
  | nil => simp [roots,constant] at h; contradiction
  | cons r rs ih =>
    by_cases hr : r = 0
    · subst r
      exact ⟨rs, by simp only [roots, mulLinear_zero]⟩
    · have hq : roots c rs 0 = 0 := by
        simp [roots,mulLinear] at h
        grind
      obtain ⟨ss,heq⟩ := ih hq
      refine ⟨r::ss, ?_⟩
      simp only [roots]
      rw [heq,shiftOne_linear]

theorem cancel_shiftOne {p : Poly R} (h : realRooted (shiftOne p)) : realRooted p := by
  obtain ⟨c,rs,hc,heq⟩ := h
  have hz : roots c rs 0 = 0 := by rw [← heq]; rfl
  obtain ⟨ss,hs⟩ := remove_zero c rs hc hz
  exact ⟨c,ss,hc,shiftOne_inj (heq.trans hs)⟩

theorem cancel_shift (m : Nat) (p : Poly R) (h : realRooted (shift m p)) : realRooted p := by
  induction m with
  | zero => exact h
  | succ m ih => exact ih (cancel_shiftOne h)

theorem shiftOne_finite {p : Poly R} (h : finite p) : finite (shiftOne p) := by
  obtain ⟨N,hN⟩ := h
  refine ⟨N+1,?_⟩
  intro k hk
  cases k with
  | zero => omega
  | succ k => exact hN k (by omega)

theorem shift_finite (m : Nat) {p : Poly R} (h : finite p) : finite (shift m p) := by
  induction m with
  | zero => exact h
  | succ m ih => exact shiftOne_finite ih

theorem shiftOne_nonzero {p : Poly R} (h : nonzero p) : nonzero (shiftOne p) := by
  obtain ⟨k,hk⟩ := h
  exact ⟨k+1,hk⟩

theorem shift_nonzero (m : Nat) {p : Poly R} (h : nonzero p) : nonzero (shift m p) := by
  induction m with
  | zero => exact h
  | succ m ih => exact shiftOne_nonzero ih

-- Multiplying the input by x shifts the two lower coefficients of the operator.
theorem step_shiftOne (a u b v : R) (p : Poly R) :
    step 0 a u b v (shiftOne p) = shiftOne (step 0 a u (b+a) (v+u) p) := by
  funext k
  cases k with
  | zero => simp [step,shiftOne]; grind
  | succ k =>
    cases k <;> simp [step,shiftOne,Semiring.natCast_succ] <;> grind

theorem step_shift (m : Nat) (a u b v : R) (p : Poly R) :
    step 0 a u b v (shift m p) =
      shift m (step 0 a u (b+(m:R)*a) (v+(m:R)*u) p) := by
  induction m generalizing b v with
  | zero => simp [shift,Semiring.natCast_zero]; grind
  | succ m ih =>
    rw [shift,step_shiftOne,ih,shift]
    congr 2 <;> simp [Semiring.natCast_succ] <;> grind

theorem iter_shift (m n : Nat) (a u b v : R) (p : Poly R) :
    iterate (step 0 a u b v) n (shift m p) =
      shift m (iterate (step 0 a u (b+(m:R)*a) (v+(m:R)*u)) n p) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate,ih,step_shift,iterate]

-- The quadratic witness at a simple real zero of the derivative coefficient.
def quadratic (r s : R) : Poly R
  | 0 => 1
  | 1 => r
  | 2 => s
  | _+3 => 0

theorem quadratic_finite (r s : R) : finite (quadratic r s) := by
  refine ⟨2,?_⟩
  intro k hk
  cases k <;> try omega
  rename_i k
  cases k <;> try omega
  rename_i k
  cases k <;> try omega
  rfl

theorem quadratic_nonzero (r s : R) : nonzero (quadratic r s) := by
  exact ⟨0,fun h => Field.zero_ne_one h.symm⟩

theorem simple_jets (a u b v r s d : R) (hr : a*r+v=0)
    (hs : 2*a*s+(u+v)*r=0) (n : Nat) :
    let p := iterate (step 0 a u b v) n (quadratic r (s+d))
    p 0 = b^n ∧ p 1 = r*b^n ∧ p 2 = s*b^n+d*(b+2*a)^n := by
  induction n with
  | zero => simp [iterate,quadratic,Semiring.pow_zero]; grind
  | succ n ih =>
    dsimp at ih ⊢
    obtain ⟨h0,h1,h2⟩ := ih
    simp only [iterate,step,Semiring.pow_succ]
    simp [Semiring.natCast_zero,Semiring.natCast_one,h0,h1,h2]
    grind

theorem power_monotone_nonneg (b c : R) (hb : 0 ≤ b) (hbc : b ≤ c) (n : Nat) :
    0 ≤ b^n ∧ b^n ≤ c^n := by
  induction n with
  | zero => simp [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ,Semiring.pow_succ]
    obtain ⟨hn,hle⟩ := ih
    have hc : 0 ≤ c := by grind
    have hcn : 0 ≤ c^n := by grind
    constructor
    · exact OrderedRing.mul_nonneg hn hb
    · have h₁ : b^n*b ≤ c^n*b := by
        exact OrderedRing.mul_le_mul_of_nonneg_right hle hb
      have h₂ : c^n*b ≤ c^n*c := by
        exact OrderedRing.mul_le_mul_of_nonneg_left hbc hcn
      grind

theorem power_pos (b : R) (hb : 0 < b) (n : Nat) : 0 < b^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact OrderedRing.zero_lt_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih hb

theorem simple_bad_all (a u b v r s d : R)
    (ha : 0 < a) (hb : 0 < b) (hr : a*r+v=0)
    (hs : 2*a*s+(u+v)*r=0) (hd : 0 < d)
    (hbad : r^2 < 2*(s+d)) (n : Nat) :
    ¬ realRooted (iterate (step 0 a u b v) n (quadratic r (s+d))) := by
  intro h
  have hj := root_jet _ h
  obtain ⟨h0,h1,h2⟩ := simple_jets a u b v r s d hr hs n
  have hp := power_pos b hb n
  have hcmp := (power_monotone_nonneg b (b+2*a) (by grind) (by grind) n).2
  simp only [jet,h0,h1,h2] at hj
  have hmul : 0 ≤ d*b^n*((b+2*a)^n-b^n) := by
    apply OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (by grind) (by grind))
    grind
  have hsq : 0 < b^n*b^n := OrderedRing.mul_pos hp hp
  have hneg : 0 < (2*(s+d)-r^2)*(b^n*b^n) := OrderedRing.mul_pos (by grind) hsq
  grind

theorem witness_parameters (a u v : R) (ha : 0 < a) :
    ∃ r s d : R, a*r+v=0 ∧ 2*a*s+(u+v)*r=0 ∧ 0<d ∧ r^2<2*(s+d) := by
  let r := -v/a
  let s := -(u+v)*r/(2*a)
  let d := r^2+s^2+1
  refine ⟨r,s,d,?_,?_,?_,?_⟩
  · dsimp [r]; grind
  · dsimp [s]; grind
  · change 0 < r^2+s^2+1
    have hr : 0 ≤ r^2 := OrderedRing.sq_nonneg
    have hs : 0 ≤ s^2 := OrderedRing.sq_nonneg
    grind
  · have hs : 0 ≤ (s+1/2)^2 := OrderedRing.sq_nonneg
    have hr : 0 ≤ r^2 := OrderedRing.sq_nonneg
    dsimp [d]
    grind

-- Normalization by a positive scalar makes a = A'(0)>0; the integer shift
-- is possible over the real field by Archimedeanness.
theorem not_converter_simple (a u b v : R) (ha : 0 < a) (m : Nat)
    (hb : 0 < b+(m:R)*a) : ¬ converter (step 0 a u b v) := by
  intro h
  let b' := b+(m:R)*a
  let v' := v+(m:R)*u
  obtain ⟨r,s,d,hr,hs,hd,hbad⟩ := witness_parameters a u v' ha
  let p := shift m (quadratic r (s+d))
  obtain ⟨N,hN⟩ := h p (shift_finite m (quadratic_finite r (s+d)))
    (shift_nonzero m (quadratic_nonzero r (s+d)))
  have hreal := hN N (Nat.le_refl N)
  change realRooted (iterate (step 0 a u b v) N (shift m (quadratic r (s+d)))) at hreal
  rw [iter_shift] at hreal
  exact simple_bad_all a u b' v' r s d ha hb hr hs hd hbad N (cancel_shift m _ hreal)

#print axioms jet_roots
#print axioms cancel_shift
#print axioms step_shift
#print axioms simple_jets
#print axioms not_converter_simple
end Converters77
