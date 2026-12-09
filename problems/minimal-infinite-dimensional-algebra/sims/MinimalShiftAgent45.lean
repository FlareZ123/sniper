import Std
set_option linter.unusedSimpArgs false

/-! Agent45: a symbolic, all-field formalization of the adjacent-shift algebra.
This uses the standard Lean.Grind.Field class, not a finite field enumeration.
The parameter r is the reverse adjacent coefficient; r = -1 recovers Agent60,
and r = 1 gives the stronger commutative example in every characteristic. -/
namespace MinimalShiftAgent45
open Lean.Grind
universe u

structure Vec (K : Type u) [Field K] where
  coeff : Nat → K
  finite : ∃ n, ∀ i ≥ n, coeff i = 0

namespace Vec
variable {K : Type u} [Field K]
instance : CoeFun (Vec K) (fun _ => Nat → K) := ⟨Vec.coeff⟩

@[ext] theorem ext {x y : Vec K} (h : ∀ i, x i = y i) : x = y := by
  cases x with
  | mk x hx =>
    cases y with
    | mk y hy =>
      have e : x = y := funext h
      cases e
      rfl

def zero : Vec K := ⟨fun _ => 0, ⟨0, by simp⟩⟩

def plus (x y : Vec K) : Vec K := ⟨fun i => x i + y i, by
  obtain ⟨n, hn⟩ := x.finite
  obtain ⟨m, hm⟩ := y.finite
  refine ⟨max n m, ?_⟩
  intro i hi
  rw [hn i (by omega), hm i (by omega)]
  exact AddCommMonoid.add_zero 0⟩

def scale (a : K) (x : Vec K) : Vec K := ⟨fun i => a * x i, by
  obtain ⟨n, hn⟩ := x.finite
  exact ⟨n, fun i hi => by rw [hn i hi, Semiring.mul_zero]⟩⟩

def minus (x y : Vec K) : Vec K := plus x (scale (-1) y)

def basis (n : Nat) : Vec K := ⟨fun i => if i = n then 1 else 0, by
  refine ⟨n+1, ?_⟩
  intro i hi
  simp [show i ≠ n by omega]⟩

@[simp] theorem zero_at (i : Nat) : (zero : Vec K) i = 0 := rfl
@[simp] theorem plus_at (x y : Vec K) (i : Nat) : plus x y i = x i + y i := rfl
@[simp] theorem scale_at (a : K) (x : Vec K) (i : Nat) : scale a x i = a * x i := rfl
@[simp] theorem minus_at (x y : Vec K) (i : Nat) : minus x y i = x i - y i := by
  change x i + (-1 : K) * y i = x i - y i
  grind
@[simp] theorem basis_at (n i : Nat) : (basis n : Vec K) i = if i = n then 1 else 0 := rfl

theorem vector_space_laws :
    (∀ x y z : Vec K, plus (plus x y) z = plus x (plus y z)) ∧
    (∀ x y : Vec K, plus x y = plus y x) ∧
    (∀ x : Vec K, plus x zero = x) ∧
    (∀ x : Vec K, plus x (scale (-1) x) = zero) ∧
    (∀ x : Vec K, scale 1 x = x) ∧
    (∀ a b : K, ∀ x : Vec K, scale (a*b) x = scale a (scale b x)) ∧
    (∀ a b : K, ∀ x : Vec K, scale (a+b) x = plus (scale a x) (scale b x)) ∧
    (∀ a : K, ∀ x y : Vec K, scale a (plus x y) = plus (scale a x) (scale a y)) ∧
    (∀ x : Vec K, scale 0 x = zero) := by
  repeat' constructor
  all_goals intros; ext i; simp only [plus_at, zero_at, scale_at]; grind

-- Finite summation is independent of the selected eventual-zero bound.
def sumTo (f : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => sumTo f n + f n

theorem sumTo_congr {f g : Nat → K} {n : Nat} (h : ∀ i < n, f i = g i) :
    sumTo f n = sumTo g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumTo, sumTo, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumTo_zero_below {f : Nat → K} {n : Nat} (h : ∀ i < n, f i = 0) :
    sumTo f n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumTo, ih (fun i hi => h i (by omega)), h n (by omega)]
    exact AddCommMonoid.add_zero 0

theorem sumTo_add (f g : Nat → K) (n : Nat) :
    sumTo (fun i => f i + g i) n = sumTo f n + sumTo g n := by
  induction n with
  | zero => simp [sumTo, AddCommMonoid.add_zero]
  | succ n ih => simp only [sumTo, ih]; grind

theorem sumTo_scale (a : K) (f : Nat → K) (n : Nat) :
    sumTo (fun i => a * f i) n = a * sumTo f n := by
  induction n with
  | zero => simp [sumTo, Semiring.mul_zero]
  | succ n ih => simp only [sumTo, ih]; grind

theorem sumTo_pad {f : Nat → K} {n : Nat} (h : ∀ i ≥ n, f i = 0) (t : Nat) :
    sumTo f (n+t) = sumTo f n := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Nat.add_succ, sumTo, ih, h (n+t) (by omega), AddCommMonoid.add_zero]

theorem sumTo_eq_of_tail {f : Nat → K} {m n : Nat}
    (hm : ∀ i ≥ m, f i = 0) (hn : ∀ i ≥ n, f i = 0) : sumTo f m = sumTo f n := by
  by_cases h : m ≤ n
  · have e : n = m + (n-m) := by omega
    calc
      sumTo f m = sumTo f (m+(n-m)) := (sumTo_pad hm _).symm
      _ = sumTo f n := congrArg (sumTo f) e.symm
  · have e : m = n + (m-n) := by omega
    calc
      sumTo f m = sumTo f (n+(m-n)) := congrArg (sumTo f) e
      _ = sumTo f n := sumTo_pad hn _

noncomputable def bound (x : Vec K) : Nat := Classical.choose x.finite

theorem bound_spec (x : Vec K) : ∀ i ≥ bound x, x i = 0 := Classical.choose_spec x.finite

noncomputable def total (x : Vec K) : K := sumTo x (bound x)

theorem total_eq_sum (x : Vec K) (n : Nat) (h : ∀ i ≥ n, x i = 0) :
    total x = sumTo x n := sumTo_eq_of_tail (bound_spec x) h

theorem total_plus (x y : Vec K) : total (plus x y) = total x + total y := by
  let n := max (bound x) (bound y)
  have hx : ∀ i ≥ n, x i = 0 := fun i hi => bound_spec x i (by dsimp [n] at hi; omega)
  have hy : ∀ i ≥ n, y i = 0 := fun i hi => bound_spec y i (by dsimp [n] at hi; omega)
  have hz : ∀ i ≥ n, plus x y i = 0 := by
    intro i hi
    rw [plus_at, hx i hi, hy i hi, AddCommMonoid.add_zero]
  rw [total_eq_sum _ n hz, total_eq_sum x n hx, total_eq_sum y n hy]
  exact sumTo_add x y n

theorem total_scale (a : K) (x : Vec K) : total (scale a x) = a * total x := by
  let n := bound x
  have hz : ∀ i ≥ n, scale a x i = 0 := by
    intro i hi
    rw [scale_at, bound_spec x i hi, Semiring.mul_zero]
  rw [total_eq_sum _ n hz]
  exact sumTo_scale a x n

theorem total_zero : total (zero : Vec K) = 0 := total_eq_sum zero 0 (by simp)

theorem total_single (x : Vec K) (j : Nat) (h : ∀ i, i ≠ j → x i = 0) :
    total x = x j := by
  rw [total_eq_sum x (j+1) (fun i hi => h i (by omega)), sumTo,
      sumTo_zero_below (fun i hi => h i (by omega)), AddCommMonoid.zero_add]

theorem total_basis (j : Nat) : total (basis j : Vec K) = 1 := by
  rw [total_single _ j (by intro i hi; simp [hi]), basis_at, ite_eq_left rfl]

-- Diagonal terms go up by one; forward and reverse adjacent terms go to zero.
def adj (r : K) (x y : Vec K) : Vec K := ⟨fun i => x i * y (i+1) + r * (x (i+1) * y i), by
  obtain ⟨n, hn⟩ := x.finite
  refine ⟨n, ?_⟩
  intro i hi
  rw [hn i hi, hn (i+1) (by omega)]
  grind⟩

@[simp] theorem adj_at (r : K) (x y : Vec K) (i : Nat) :
    adj r x y i = x i * y (i+1) + r * (x (i+1) * y i) := rfl

noncomputable def mul (r : K) (x y : Vec K) : Vec K := ⟨fun i => match i with
  | 0 => total (adj r x y)
  | n+1 => x n * y n, by
  obtain ⟨n, hn⟩ := x.finite
  refine ⟨n+1, ?_⟩
  intro i hi
  cases i with
  | zero => omega
  | succ i =>
    change x i * y i = 0
    rw [hn i (by omega), Semiring.zero_mul]⟩

@[simp] theorem mul_zero_at (r : K) (x y : Vec K) : mul r x y 0 = total (adj r x y) := rfl
@[simp] theorem mul_succ_at (r : K) (x y : Vec K) (i : Nat) : mul r x y (i+1) = x i * y i := rfl

theorem adj_plus_left (r : K) (x y z : Vec K) : adj r (plus x y) z = plus (adj r x z) (adj r y z) := by
  ext i; simp only [adj_at, plus_at]; grind

theorem adj_plus_right (r : K) (x y z : Vec K) : adj r x (plus y z) = plus (adj r x y) (adj r x z) := by
  ext i; simp only [adj_at, plus_at]; grind

theorem adj_scale_left (r a : K) (x y : Vec K) : adj r (scale a x) y = scale a (adj r x y) := by
  ext i; simp only [adj_at, scale_at]; grind

theorem adj_scale_right (r a : K) (x y : Vec K) : adj r x (scale a y) = scale a (adj r x y) := by
  ext i; simp only [adj_at, scale_at]; grind

theorem mul_bilinear (r : K) :
    (∀ x y z : Vec K, mul r (plus x y) z = plus (mul r x z) (mul r y z)) ∧
    (∀ x y z : Vec K, mul r x (plus y z) = plus (mul r x y) (mul r x z)) ∧
    (∀ a : K, ∀ x y : Vec K, mul r (scale a x) y = scale a (mul r x y)) ∧
    (∀ a : K, ∀ x y : Vec K, mul r x (scale a y) = scale a (mul r x y)) := by
  repeat' constructor
  all_goals intros; ext i; cases i with
    | zero => simp [adj_plus_left, adj_plus_right, adj_scale_left, adj_scale_right, total_plus, total_scale]
    | succ i => simp only [mul_succ_at, plus_at, scale_at]; grind

theorem mul_commutative (x y : Vec K) : mul 1 x y = mul 1 y x := by
  have h : adj (1 : K) x y = adj 1 y x := by ext i; simp only [adj_at]; grind
  ext i; cases i with
  | zero => simp [h]
  | succ i => simp only [mul_succ_at]; grind

-- Check the actual basis multiplication, not merely a postulated square law.
theorem adj_basis_formula (r : K) (i j : Nat) :
    adj r (basis i) (basis j) =
      if j = i+1 then basis i else if i = j+1 then scale r (basis j) else zero := by
  ext k
  simp only [adj_at, basis_at]
  by_cases h₁ : j = i+1
  · subst j
    simp only [ite_eq_left rfl, basis_at]
    by_cases h : k = i
    · subst k
      simp [show i+1 ≠ i by omega, Semiring.one_mul, Semiring.zero_mul,
        Semiring.mul_zero, AddCommMonoid.add_zero]
    · have h' : k+1 ≠ i+1 := by omega
      simp [h, h', Semiring.zero_mul, Semiring.mul_zero, AddCommMonoid.add_zero]
      grind
  · simp only [ite_eq_right h₁]
    by_cases h₂ : i = j+1
    · subst i
      simp only [ite_eq_left rfl, scale_at, basis_at]
      by_cases h : k = j
      · subst k
        simp [show j+1 ≠ j by omega, Semiring.one_mul, Semiring.zero_mul,
          Semiring.mul_zero, AddCommMonoid.zero_add]
      · have h' : k+1 ≠ j+1 := by omega
        simp [h, h', Semiring.zero_mul, Semiring.mul_zero, AddCommMonoid.add_zero]
        grind
    · simp only [ite_eq_right h₂, zero_at]
      by_cases h : k = i
      · subst k
        have h' : i+1 ≠ j := by omega
        simp [h', show i+1 ≠ i by omega, Semiring.zero_mul, Semiring.mul_zero, AddCommMonoid.add_zero]
      · by_cases h' : k = j
        · subst k
          have h'' : j+1 ≠ i := by omega
          simp [h, h'', Semiring.zero_mul, Semiring.mul_zero, AddCommMonoid.add_zero]
        · simp [h, h', Semiring.zero_mul, Semiring.mul_zero, AddCommMonoid.add_zero]

theorem mul_basis_table (r : K) (i j : Nat) :
    mul r (basis i) (basis j) =
      if i = j then basis (i+1)
      else if j = i+1 then basis 0
      else if i = j+1 then scale r (basis 0) else zero := by
  ext k
  cases k with
  | zero =>
    rw [mul_zero_at, adj_basis_formula]
    by_cases h : i = j
    · subst j
      simp [show i ≠ i+1 by omega, show 0 ≠ i+1 by omega, total_zero]
    · by_cases h₁ : j = i+1
      · simp [h, h₁, total_basis]
      · by_cases h₂ : i = j+1
        · simp only [ite_eq_right h, ite_eq_right h₁, ite_eq_left h₂, total_scale, total_basis, scale_at, basis_at, ite_eq_left rfl, Semiring.mul_one]
          simp [Semiring.mul_one]
        · simp [h, h₁, h₂, total_zero]
  | succ k =>
    simp only [mul_succ_at, basis_at]
    by_cases h : i = j
    · subst j
      simp only [ite_eq_left rfl, basis_at]
      by_cases hk : k = i
      · subst k; simp [Semiring.one_mul]
      · have hk' : k+1 ≠ i+1 := by omega
        simp [hk, hk', Semiring.zero_mul]
    · simp only [ite_eq_right h]
      have hz : (if k = i then (1:K) else 0) * (if k = j then 1 else 0) = 0 := by
        by_cases hk : k = i
        · have hk' : k ≠ j := by omega
          simp [hk, h, Semiring.mul_zero]
        · simp [hk, Semiring.zero_mul]
      rw [hz]
      by_cases h₁ : j = i+1
      · simp [h₁, basis_at]
      · by_cases h₂ : i = j+1
        · simp only [ite_eq_right h₁, ite_eq_left h₂, scale_at, basis_at]; simp [Semiring.mul_zero]
        · simp [h₁, h₂]

theorem basis_square (r : K) (n : Nat) : mul r (basis n) (basis n) = basis (n+1) := by
  simp [mul_basis_table]

-- A subspace and subalgebra are represented by their predicates and closure laws.
structure LinearClosed (S : Vec K → Prop) : Prop where
  zero_mem : S zero
  plus_mem : ∀ {x y}, S x → S y → S (plus x y)
  scale_mem : ∀ (a : K) {x}, S x → S (scale a x)

structure AlgebraClosed (r : K) (S : Vec K → Prop) : Prop extends LinearClosed S where
  mul_mem : ∀ {x y}, S x → S y → S (mul r x y)

theorem LinearClosed.minus_mem {S : Vec K → Prop} (h : LinearClosed S) {x y : Vec K}
    (hx : S x) (hy : S y) : S (minus x y) := h.plus_mem hx (h.scale_mem (-1) hy)

def Top (x : Vec K) (n : Nat) : Prop := x n ≠ 0 ∧ ∀ i > n, x i = 0

def Pivot (x : Vec K) (m n : Nat) : Prop := x n = 1 ∧ ∀ i ≥ m, i ≠ n → x i = 0

theorem exists_top_aux (x : Vec K) (hne : ∃ i, x i ≠ 0) (n : Nat)
    (h : ∀ i ≥ n, x i = 0) : ∃ m, Top x m := by
  induction n with
  | zero => obtain ⟨i, hi⟩ := hne; exact False.elim (hi (h i (by omega)))
  | succ n ih =>
    by_cases hn : x n = 0
    · apply ih
      intro i hi
      by_cases he : i = n
      · simpa [he] using hn
      · exact h i (by omega)
    · exact ⟨n, hn, fun i hi => h i (by omega)⟩

theorem exists_top (x : Vec K) (hne : x ≠ zero) : ∃ m, Top x m := by
  have hw : ∃ i, x i ≠ 0 := by
    classical
    apply Classical.byContradiction
    intro h
    apply hne
    ext i
    have hi : x i = 0 := by
      apply Classical.byContradiction
      intro hi
      exact h ⟨i, hi⟩
    exact hi
  obtain ⟨n, hn⟩ := x.finite
  exact exists_top_aux x hw n hn

theorem pivot_from_top {x : Vec K} {m : Nat} (h : Top x m) :
    Pivot (scale (x m)⁻¹ x) m m := by
  constructor
  · exact Field.inv_mul_cancel h.1
  · intro i hi hne
    rw [scale_at, h.2 i (by omega), Semiring.mul_zero]

theorem pivot_top {x : Vec K} {m n : Nat} (h : Pivot x m n) (hm : m ≤ n) : Top x n := by
  constructor
  · rw [h.1]; exact Ne.symm Field.zero_ne_one
  · intro i hi; exact h.2 i (by omega) (by omega)

theorem pivot_step (r : K) {b x : Vec K} {m n : Nat} (hm : m ≤ n)
    (hb : Pivot b m m) (hx : Pivot x m n) :
    Pivot (minus (mul r x x) (scale (mul r x x m) b)) m (n+1) := by
  constructor
  · rw [minus_at, mul_succ_at, hx.1, scale_at, hb.2 (n+1) (by omega) (by omega)]
    grind
  · intro i hi hne
    by_cases he : i = m
    · subst i
      rw [minus_at, scale_at, hb.1]
      grind
    · cases i with
      | zero => omega
      | succ j =>
        rw [minus_at, mul_succ_at, hx.2 j (by omega) (by omega), scale_at, hb.2 (j+1) hi he]
        grind

theorem all_pivots (r : K) {S : Vec K → Prop} (hS : AlgebraClosed r S)
    {b : Vec K} {m : Nat} (hbS : S b) (hb : Pivot b m m) (t : Nat) :
    ∃ x, S x ∧ Pivot x m (m+t) := by
  induction t with
  | zero => exact ⟨b, hbS, by simpa using hb⟩
  | succ t ih =>
    obtain ⟨x, hxS, hx⟩ := ih
    let z := minus (mul r x x) (scale (mul r x x m) b)
    have hzS : S z := hS.toLinearClosed.minus_mem (hS.mul_mem hxS hxS) (hS.scale_mem _ hbS)
    have hz : Pivot z m ((m+t)+1) := pivot_step r (by omega) hb hx
    exact ⟨z, hzS, hz⟩

-- This constructive Gaussian-elimination argument avoids a dimension/rank axiom.
-- At any finite cutoff there are vectors in the subspace zero below that cutoff
-- but with arbitrarily high nonzero last coordinates.
def High (S : Vec K → Prop) (k : Nat) : Prop :=
  ∀ L, ∃ n, L ≤ n ∧ ∃ x, S x ∧ Top x n ∧ ∀ i < k, x i = 0

theorem high_zero (r : K) {S : Vec K → Prop} (hS : AlgebraClosed r S)
    {b : Vec K} {m : Nat} (hbS : S b) (hb : Pivot b m m) : High S 0 := by
  intro L
  obtain ⟨x, hxS, hx⟩ := all_pivots r hS hbS hb L
  exact ⟨m+L, by omega, x, hxS, pivot_top hx (by omega), fun i hi => False.elim (by omega)⟩

theorem high_step {S : Vec K → Prop} (hS : LinearClosed S) {k : Nat} (h : High S k) : High S (k+1) := by
  classical
  by_cases hp : ∃ b, S b ∧ (∀ i < k, b i = 0) ∧ b k ≠ 0
  · obtain ⟨b, hbS, hbpre, hbk⟩ := hp
    obtain ⟨B, hB⟩ := b.finite
    intro L
    obtain ⟨n, hn, x, hxS, hxtop, hxpre⟩ := h (max L B)
    let c := x k * (b k)⁻¹
    let z := minus x (scale c b)
    have hzS : S z := hS.minus_mem hxS (hS.scale_mem c hbS)
    have hz_eq : ∀ i ≥ n, z i = x i := by
      intro i hi
      change minus x (scale c b) i = x i
      rw [minus_at, scale_at, hB i (by omega)]
      grind
    have hztop : Top z n := ⟨by rw [hz_eq n (by omega)]; exact hxtop.1,
      fun i hi => by rw [hz_eq i (by omega)]; exact hxtop.2 i hi⟩
    refine ⟨n, by omega, z, hzS, hztop, ?_⟩
    intro i hi
    change minus x (scale c b) i = 0
    rw [minus_at, scale_at]
    by_cases he : i = k
    · subst i
      dsimp [c]
      have hc := Field.inv_mul_cancel hbk
      rw [Semiring.mul_assoc, hc, Semiring.mul_one]
      grind
    · rw [hxpre i (by omega), hbpre i (by omega)]
      grind
  · intro L
    obtain ⟨n, hn, x, hxS, hxtop, hxpre⟩ := h L
    refine ⟨n, hn, x, hxS, hxtop, ?_⟩
    intro i hi
    by_cases he : i = k
    · subst i
      apply Classical.byContradiction
      intro hnz
      exact hp ⟨x, hxS, hxpre, hnz⟩
    · exact hxpre i (by omega)

theorem high_all {S : Vec K → Prop} (hS : LinearClosed S) (h : High S 0) (k : Nat) : High S k := by
  induction k with
  | zero => exact h
  | succ k ih => exact high_step hS ih

-- A high-support vector and the next pivot touch at exactly one ordered pair.
theorem contact (r : K) {z y : Vec K} {m n : Nat} (_hm : m ≤ n)
    (hz : Top z n) (hpre : ∀ i < m+1, z i = 0) (hy : Pivot y m (n+1)) :
    mul r z y = scale (z n) (basis 0) := by
  have hforward : ∀ i, i ≠ n → z i * y (i+1) = 0 := by
    intro i hi
    by_cases h : i < m+1
    · rw [hpre i h, Semiring.zero_mul]
    · rw [hy.2 (i+1) (by omega) (by omega), Semiring.mul_zero]
  have hreverse : ∀ i, z (i+1) * y i = 0 := by
    intro i
    by_cases h : i < m
    · rw [hpre (i+1) (by omega), Semiring.zero_mul]
    · by_cases he : i = n+1
      · rw [hz.2 (i+1) (by omega), Semiring.zero_mul]
      · rw [hy.2 i (by omega) he, Semiring.mul_zero]
  have hdiag : ∀ i, z i * y i = 0 := by
    intro i
    by_cases h : i < m+1
    · rw [hpre i h, Semiring.zero_mul]
    · by_cases he : i = n+1
      · rw [hz.2 i (by omega), Semiring.zero_mul]
      · rw [hy.2 i (by omega) he, Semiring.mul_zero]
  have hadj : ∀ i, i ≠ n → adj r z y i = 0 := by
    intro i hi
    rw [adj_at, hforward i hi, hreverse i]
    grind
  have hn : adj r z y n = z n := by
    rw [adj_at, hy.1, hreverse n]
    grind
  ext i
  cases i with
  | zero => rw [mul_zero_at, total_single _ n hadj, hn, scale_at, basis_at, ite_eq_left rfl, Semiring.mul_one]
  | succ i => rw [mul_succ_at, hdiag i, scale_at, basis_at]; simp [Semiring.mul_zero]

-- The basis spans, proved by finite elimination with no Finsupp library.
theorem LinearClosed.all_if_basis {S : Vec K → Prop} (hS : LinearClosed S)
    (hb : ∀ n, S (basis n)) : ∀ x, S x := by
  have aux : ∀ n (x : Vec K), (∀ i ≥ n, x i = 0) → S x := by
    intro n
    induction n with
    | zero =>
      intro x hx
      have he : x = zero := by ext i; exact hx i (by omega)
      rw [he]
      exact hS.zero_mem
    | succ n ih =>
      intro x hx
      let y := minus x (scale (x n) (basis n))
      have hy : ∀ i ≥ n, y i = 0 := by
        intro i hi
        change minus x (scale (x n) (basis n)) i = 0
        rw [minus_at, scale_at, basis_at]
        by_cases he : i = n
        · subst i; simp only [ite_eq_left rfl]; grind
        · rw [ite_eq_right he, hx i (by omega)]
          grind
      have hyS := ih y hy
      have he : x = plus y (scale (x n) (basis n)) := by
        ext i; change x i = plus (minus x (scale (x n) (basis n))) (scale (x n) (basis n)) i
        simp only [plus_at, minus_at]; grind
      rw [he]
      exact hS.plus_mem hyS (hS.scale_mem _ (hb n))
  intro x
  obtain ⟨n, hn⟩ := x.finite
  exact aux n x hn

-- Main theorem: every nonzero vector generates the entire algebra, for arbitrary r.
theorem minimal (r : K) (S : Vec K → Prop) (hS : AlgebraClosed r S)
    (hne : ∃ x, S x ∧ x ≠ zero) : ∀ x, S x := by
  obtain ⟨x, hxS, hxne⟩ := hne
  obtain ⟨m, hm⟩ := exists_top x hxne
  let b := scale (x m)⁻¹ x
  have hbS : S b := hS.scale_mem _ hxS
  have hb : Pivot b m m := pivot_from_top hm
  have hhigh := high_all hS.toLinearClosed (high_zero r hS hbS hb) (m+1)
  obtain ⟨n, hn, z, hzS, hz, hpre⟩ := hhigh (m+1)
  obtain ⟨y, hyS, hy⟩ := all_pivots r hS hbS hb (n+1-m)
  have he : m + (n+1-m) = n+1 := by omega
  rw [he] at hy
  have hc := contact r (by omega) hz hpre hy
  have hp := hS.mul_mem hzS hyS
  rw [hc] at hp
  have hp' := hS.scale_mem (z n)⁻¹ hp
  have h₀ : scale (z n)⁻¹ (scale (z n) (basis 0)) = basis 0 := by
    ext i; simp only [scale_at]; rw [← Semiring.mul_assoc, Field.inv_mul_cancel hz.1, Semiring.one_mul]
  rw [h₀] at hp'
  have hall : ∀ j, S (basis j) := by
    intro j
    induction j with
    | zero => exact hp'
    | succ j ih =>
      have h := hS.mul_mem ih ih
      rw [basis_square] at h
      exact h
  exact hS.toLinearClosed.all_if_basis hall

-- Infinite dimension: no finite list spans, witnessed by an omitted coordinate.
theorem common_bound (xs : List (Vec K)) : ∃ n, ∀ x ∈ xs, ∀ i ≥ n, x i = 0 := by
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨m, hm⟩ := x.finite
    refine ⟨max m n, ?_⟩
    intro y hy i hi
    rcases List.mem_cons.mp hy with he | hs
    · subst y; exact hm i (by omega)
    · exact hn y hs i (by omega)

theorem no_finite_spanning_list (xs : List (Vec K)) :
    ∃ (S : Vec K → Prop), LinearClosed S ∧ (∀ x ∈ xs, S x) ∧ ∃ x, ¬ S x := by
  obtain ⟨n, hn⟩ := common_bound xs
  let S : Vec K → Prop := fun x => x n = 0
  have hS : LinearClosed S := by
    constructor
    · rfl
    · intro x y hx hy
      change plus x y n = 0
      rw [plus_at, hx, hy, AddCommMonoid.add_zero]
    · intro a x hx
      change scale a x n = 0
      rw [scale_at, hx, Semiring.mul_zero]
  refine ⟨S, hS, fun x hx => hn x hx n (by omega), basis n, ?_⟩
  change (basis n : Vec K) n ≠ 0
  rw [basis_at, ite_eq_left rfl]
  exact Ne.symm Field.zero_ne_one

-- The literal original and commutative extension are both direct instances.
theorem original_minimal (S : Vec K → Prop) (hS : AlgebraClosed (-1 : K) S)
    (hne : ∃ x, S x ∧ x ≠ zero) : ∀ x, S x := minimal (-1) S hS hne

theorem commutative_minimal (S : Vec K → Prop) (hS : AlgebraClosed (1 : K) S)
    (hne : ∃ x, S x ∧ x ≠ zero) : ∀ x, S x := minimal 1 S hS hne

end Vec

#print axioms Vec.vector_space_laws
#print axioms Vec.mul_bilinear
#print axioms Vec.mul_basis_table
#print axioms Vec.mul_commutative
#print axioms Vec.minimal
#print axioms Vec.original_minimal
#print axioms Vec.commutative_minimal
#print axioms Vec.no_finite_spanning_list
end MinimalShiftAgent45
