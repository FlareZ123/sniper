import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000
open Lean.Grind Std
namespace Laguerre77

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

-- Pascal coefficients in the ordered field, avoiding extra algebra libraries.
def binom : Nat → Nat → R
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => binom n k + binom n (k+1)

theorem binom_zero (n : Nat) : binom (R:=R) n 0 = 1 := by cases n <;> rfl

theorem binom_above (n k : Nat) (h : n < k) : binom (R:=R) n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [binom]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [binom]; rw [ih k (by omega),ih (k+1) (by omega)]; grind

theorem binom_diag (n : Nat) : binom (R:=R) n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [binom]; rw [ih,binom_above n (n+1) (by omega)]; grind

theorem binom_adj (n k : Nat) : ((k:R)+1) * binom n (k+1) = ((n:R)-(k:R)) * binom (R:=R) n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [binom,Semiring.natCast_zero] <;> grind
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [binom,binom_zero,Semiring.natCast_zero,Semiring.natCast_succ] at h ⊢
      grind
    | succ k =>
      have h := ih k
      have h' := ih (k+1)
      simp only [binom,Semiring.natCast_succ] at ⊢
      simp only [Semiring.natCast_succ] at h'
      grind

-- Product over j = k+1,...,n of -(alpha+j).
def tail (a : R) : Nat → Nat → R
  | 0, _ => 1
  | n+1,k => if k < n+1 then -(a+((n:R)+1))*tail a n k else 1

theorem tail_diag (a : R) (n : Nat) : tail a n n = 1 := by
  cases n with
  | zero => rfl
  | succ n => simp [tail]

theorem tail_factor (a : R) (n k : Nat) (hk : k < n) :
    tail a n k = -(a+((k:R)+1))*tail a n (k+1) := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    by_cases h : k < n
    · simp [tail,show k<n+1 by omega,show k+1<n+1 by omega,ih k h]
      grind
    · have h' : k=n := by omega
      subst k
      simp [tail,tail_diag]

def lag (a : R) (n : Nat) : Poly R := fun k => binom n k * tail a n k

theorem lag_above (a : R) (n k : Nat) (h : n < k) : lag a n k = 0 := by
  simp [lag,binom_above n k h]; grind

theorem lag_diag (a : R) (n : Nat) : lag a n n = 1 := by
  simp [lag,binom_diag,tail_diag]; grind

-- Literal coefficients of x(1-D)^2-(alpha+1)(1-D).
def lagStep (a : R) (p : Poly R) : Poly R
  | 0 => -(a+1)*p 0+(a+1)*p 1
  | k+1 => p k-(2*((k:R)+1)+a+1)*p (k+1)+((k:R)+2)*((k:R)+a+2)*p (k+2)

theorem lag_next (a : R) (n : Nat) : lagStep a (lag a n) = lag a (n+1) := by
  funext k
  cases k with
  | zero =>
    cases n with
    | zero => simp [lagStep,lag,tail,binom]; grind
    | succ n =>
      have ht := tail_factor a (n+1) 0 (by omega)
      have hb := binom_adj (R:=R) (n+1) 0
      simp [Semiring.natCast_zero,Semiring.natCast_succ,binom_zero] at ht hb
      simp only [lagStep,lag,binom_zero]
      rw [show tail a (n+2) 0 = -(a+((n:R)+1+1))*tail a (n+1) 0 by simp [tail,Semiring.natCast_succ]]
      grind
  | succ k =>
    by_cases h1 : n < k+1
    · by_cases h2 : n=k
      · subst n
        simp only [lagStep]
        rw [lag_diag,lag_above a k (k+1) (by omega),lag_above a k (k+2) (by omega),lag_diag]
        grind
      · have hk : n < k := by omega
        simp only [lagStep]
        rw [lag_above a n k hk,lag_above a n (k+1) (by omega),lag_above a n (k+2) (by omega),lag_above a (n+1) (k+1) (by omega)]
        grind
    · have hk : k<n := by omega
      have ht0 := tail_factor a n k hk
      have hb0 := binom_adj (R:=R) n k
      have hb1 := binom_adj (R:=R) n (k+1)
      simp only [Semiring.natCast_succ] at hb1
      have hnext : tail a (n+1) (k+1) = -(a+((n:R)+1))*tail a n (k+1) := by
        simp [tail,show k+1<n+1 by omega]
      simp only [lagStep,lag]
      rw [show binom (R:=R) (n+1) (k+1) = binom n k + binom n (k+1) by rfl,hnext,ht0]
      by_cases he : k+1=n
      · have hz := binom_above (R:=R) n (k+2) (by omega)
        have hcast : (n:R)=(k:R)+1 := by rw [←he,Semiring.natCast_succ]
        rw [hz]
        grind
      · have ht1 := tail_factor a n (k+1) (by omega)
        simp only [Semiring.natCast_succ] at ht1
        grind

theorem lag_iter (a : R) (n : Nat) : iterate (lagStep a) n (constant 1) = lag a n := by
  induction n with
  | zero =>
    funext k
    cases k <;> simp [iterate,constant,lag,binom,tail] <;> grind
  | succ n ih => rw [iterate,ih,lag_next]

theorem tail_nonzero (a : R) (h : ∀ j : Nat, 0<j → a+(j:R)≠0) (n k : Nat) : tail a n k ≠ 0 := by
  induction n with
  | zero => simp [tail]; exact fun hh => Field.zero_ne_one hh.symm
  | succ n ih =>
    have h' := h (n+1) (by omega)
    simp only [Semiring.natCast_succ] at h'
    by_cases hk : k<n+1
    · simp [tail,hk]; grind
    · simp [tail,hk]; exact fun hh => Field.zero_ne_one hh.symm

theorem lag_low (a : R) (n : Nat) (hn : 2≤n) :
    let t := tail a n 2
    lag a n 0 = (a+1)*(a+2)*t ∧
    lag a n 1 = -(n:R)*(a+2)*t ∧
    2*lag a n 2 = (n:R)*((n:R)-1)*t := by
  have ht0 := tail_factor a n 0 (by omega)
  have ht1 := tail_factor a n 1 (by omega)
  have hb0 := binom_adj (R:=R) n 0
  have hb1 := binom_adj (R:=R) n 1
  simp [Semiring.natCast_zero,Semiring.natCast_one,binom_zero] at ht0 ht1 hb0 hb1
  simp only [lag,binom_zero]
  grind

theorem lag_jet (a : R) (n : Nat) (hn : 2≤n) :
    jet (iterate (lagStep a) n (constant 1)) = (n:R)*(a+2)*((n:R)+a+1)*(tail a n 2)^2 := by
  rw [lag_iter]
  have h := lag_low a n hn
  dsimp at h
  simp only [jet]
  grind

theorem lag_bad (a : R) (ha : a < -2)
    (hne : ∀ j : Nat, 0<j → a+(j:R)≠0)
    (n : Nat) (hn : 2≤n) (hn' : 0<(n:R)+a+1) :
    ¬realRooted (iterate (lagStep a) n (constant 1)) := by
  intro h
  have hj := root_jet _ h
  rw [lag_jet a n hn] at hj
  have ht := tail_nonzero a hne n 2
  have htpos : 0<(tail a n 2)^2 := by
    have h0 := OrderedRing.sq_nonneg (a:=tail a n 2)
    grind
  have hnpos : 0<(n:R) := by grind
  have hapos : 0< -(a+2) := by grind
  have hm := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos hnpos hapos) hn') htpos
  grind

-- The only Archimedean input is explicit: enough large integer casts exist.
theorem not_converter_negative (a : R) (ha : a < -2)
    (hne : ∀ j : Nat, 0<j → a+(j:R)≠0)
    (harch : ∀ N : Nat, ∃ n : Nat, N≤n ∧ 0<(n:R)+a+1) :
    ¬converter (lagStep a) := by
  intro h
  have hf : finite (constant (R:=R) 1) := by
    refine ⟨0,?_⟩
    intro k hk
    cases k <;> simp_all [constant]
  have hz : nonzero (constant (R:=R) 1) := ⟨0,fun h => Field.zero_ne_one h.symm⟩
  obtain ⟨N,hN⟩ := h _ hf hz
  obtain ⟨n,hn,hn'⟩ := harch (max N 2)
  exact lag_bad a ha hne n (by omega) hn' (hN n (by omega))

#print axioms lag_next
#print axioms lag_iter
#print axioms lag_jet
#print axioms not_converter_negative
end Laguerre77
