import Std

/- Finite, arbitrary-order homogeneous jet obstruction. Each factor is
   represented by its homogeneous coefficients evaluated at a direction p.
   The analytic bridge supplies the polynomial identity principle on an
   open cone and the limiting Gram matrices. This file checks the exact
   convolution, vanishing-order induction, and even-degree obstruction. -/
namespace ScaledJets11
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

variable {P : Type}

def sumRange (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => sumRange f n + f n

theorem sumRange_congr (f g : Nat → R) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumRange f n = sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumRange, sumRange, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumRange_zero (n : Nat) : sumRange (fun _ => (0:R)) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumRange, ih]; grind

theorem sumRange_delta (n j : Nat) (a : R) :
    sumRange (fun i => if i = j then a else 0) n = if j < n then a else 0 := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
    rw [sumRange, ih]
    by_cases h : j < n
    · have hne : n ≠ j := by omega
      have hs : j < n+1 := by omega
      simp [h,hne,hs]; grind
    · by_cases he : n = j
      · have hs : j < n+1 := by omega
        simp [h,he,hs]; grind
      · have hs : ¬ j < n+1 := by omega
        simp [h,he,hs]; grind

def conv (a : Nat → R) (n : Nat) : R :=
  sumRange (fun i => a i * a (n-i)) (n+1)

-- If all coefficients of weighted square-degree below n vanish, only
-- the central diagonal of the convolution can survive at n.
theorem conv_diagonal (a : Nat → R) (n : Nat)
    (h : ∀ i, 2*i < n → a i = 0) :
    conv a n = if n % 2 = 0 then a (n/2)*a (n/2) else 0 := by
  unfold conv
  by_cases he : n % 2 = 0
  · rw [if_pos he]
    have hx : ∀ i, i < n+1 → a i*a (n-i) =
        if i=n/2 then a (n/2)*a (n/2) else 0 := by
      intro i hi
      by_cases hm : i=n/2
      · have hh : n-i=n/2 := by omega
        have hh' : n - n/2 = n/2 := by omega
        simp [hm,hh']
      · rw [if_neg hm]
        by_cases hl : 2*i<n
        · rw [h i hl]; grind
        · have hr : 2*(n-i)<n := by omega
          rw [h (n-i) hr]; grind
    rw [sumRange_congr _ _ _ hx, sumRange_delta]
    have hlt : n/2<n+1 := by omega
    rw [if_pos hlt]
  · rw [if_neg he]
    have hx : ∀ i, i<n+1 → a i*a (n-i)=0 := by
      intro i hi
      by_cases hl : 2*i<n
      · rw [h i hl]; grind
      · have hr : 2*(n-i)<n := by omega
        rw [h (n-i) hr]; grind
    rw [sumRange_congr _ (fun _ => 0) _ hx, sumRange_zero]

structure Term (R P : Type) where
  shift : Nat
  weight : P → R
  factor : Nat → P → R

def coeff (t : Term R P) (p : P) (n : Nat) : R :=
  if t.shift ≤ n then t.weight p * conv (fun i => t.factor i p) (n-t.shift) else 0

def diag (t : Term R P) (p : P) (n : Nat) : R :=
  if t.shift ≤ n ∧ (n-t.shift)%2=0 then
    t.weight p * (t.factor ((n-t.shift)/2) p * t.factor ((n-t.shift)/2) p) else 0

theorem coeff_diagonal (t : Term R P) (p : P) (n : Nat)
    (h : ∀ i, 2*i+t.shift<n → t.factor i p=0) :
    coeff t p n=diag t p n := by
  unfold coeff diag
  by_cases hs : t.shift≤n
  · rw [if_pos hs]
    have hv : ∀ i, 2*i<n-t.shift → t.factor i p=0 := by
      intro i hi; exact h i (by omega)
    rw [conv_diagonal _ _ hv]
    by_cases he : (n-t.shift)%2=0
    · simp [hs,he]
    · simp [hs,he]; grind
  · simp [hs]

theorem sq_nonneg (a : R) : 0≤a*a := by
  by_cases ha : 0≤a
  · exact OrderedRing.mul_nonneg ha ha
  · have hh : 0≤ -a := by grind
    have hp := OrderedRing.mul_nonneg hh hh
    grind

theorem sq_pos (a : R) (ha : a≠0) : 0<a*a := by
  by_cases hh : 0<a
  · exact OrderedRing.mul_pos hh hh
  · have hh' : 0< -a := by grind
    have hp := OrderedRing.mul_pos hh' hh'
    grind

theorem diag_nonneg (t : Term R P) (p : P) (n : Nat)
    (hw : 0≤t.weight p) : 0≤diag t p n := by
  unfold diag
  split
  · exact OrderedRing.mul_nonneg hw (sq_nonneg _)
  · grind

def total (ts : List (Term R P)) (p : P) (n : Nat) : R :=
  match ts with
  | [] => 0
  | t::rest => coeff t p n + total rest p n

def diagTotal (ts : List (Term R P)) (p : P) (n : Nat) : R :=
  match ts with
  | [] => 0
  | t::rest => diag t p n + diagTotal rest p n

theorem total_diagonal (ts : List (Term R P)) (p : P) (n : Nat)
    (h : ∀ t ∈ ts, ∀ i, 2*i+t.shift<n → t.factor i p=0) :
    total ts p n=diagTotal ts p n := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rw [total,diagTotal,coeff_diagonal t p n (h t (by simp)),
        ih (fun u hu => h u (by simp [hu]))]

theorem diagTotal_nonneg (ts : List (Term R P)) (p : P) (n : Nat)
    (hw : ∀ t ∈ ts, 0≤diag t p n) : 0≤diagTotal ts p n := by
  induction ts with
  | nil => simp [diagTotal]
  | cons t ts ih =>
    have h1 := hw t (by simp)
    have h2 := ih (fun u hu => hw u (by simp [hu]))
    rw [diagTotal]; grind

theorem diagTotal_zero_each (ts : List (Term R P)) (p : P) (n : Nat)
    (hw : ∀ t ∈ ts, 0≤diag t p n) (hz : diagTotal ts p n=0) :
    ∀ t ∈ ts, diag t p n=0 := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have h1 := hw t (by simp)
    have h2 := diagTotal_nonneg ts p n (fun u hu => hw u (by simp [hu]))
    rw [diagTotal] at hz
    have hzt : diag t p n=0 := by grind
    have hzs : diagTotal ts p n=0 := by grind
    intro u hu
    simp only [List.mem_cons] at hu
    rcases hu with he | hm
    · subst u; exact hzt
    · exact ih (fun u hu => hw u (by simp [hu])) hzs u hm

theorem diag_zero_factor (t : Term R P) (p : P) (i : Nat)
    (hw : 0<t.weight p) (hz : diag t p (2*i+t.shift)=0) :
    t.factor i p=0 := by
  have hs : t.shift≤2*i+t.shift := by omega
  have he : (2*i+t.shift-t.shift)%2=0 := by omega
  have hi : (2*i+t.shift-t.shift)/2=i := by omega
  simp [diag,hs,he,hi] at hz
  by_cases hn : t.factor i p=0
  · exact hn
  · have hp := OrderedRing.mul_pos hw (sq_pos _ hn)
    grind

-- At any direction in the strictly feasible cone, exact vanishing of the
-- sum below order k forces all individual low homogeneous coefficients out.
theorem vanish_below (ts : List (Term R P)) (p : P) (k : Nat)
    (hw : ∀ t ∈ ts, 0<t.weight p)
    (hz : ∀ n, n<k → total ts p n=0) :
    ∀ t ∈ ts, ∀ i, 2*i+t.shift<k → t.factor i p=0 := by
  induction k with
  | zero => intro t ht i hi; omega
  | succ k ih =>
    have low := ih (fun n hn => hz n (by omega))
    have hdiag : diagTotal ts p k=0 := by
      rw [← total_diagonal ts p k low]
      exact hz k (by omega)
    have each := diagTotal_zero_each ts p k
      (fun t ht => diag_nonneg t p k (by have h := hw t ht; grind)) hdiag
    intro t ht i hi
    by_cases hlt : 2*i+t.shift<k
    · exact low t ht i hlt
    · have he : 2*i+t.shift=k := by omega
      exact diag_zero_factor t p i (hw t ht) (by rw [he]; exact each t ht)

-- Polynomial identity principle is isolated explicitly: a homogeneous
-- coefficient vanishing on the open cone vanishes in every direction.
theorem global_vanish (ts : List (Term R P)) (good : P → Prop) (k : Nat)
    (hw : ∀ p, good p → ∀ t ∈ ts, 0<t.weight p)
    (hz : ∀ p, good p → ∀ n, n<k → total ts p n=0)
    (identity : ∀ t ∈ ts, ∀ i, (∀ p, good p → t.factor i p=0) → ∀ p, t.factor i p=0) :
    ∀ p, ∀ t ∈ ts, ∀ i, 2*i+t.shift<k → t.factor i p=0 := by
  intro p t ht i hi
  exact identity t ht i (fun q hq => vanish_below ts q k (hw q hq) (hz q hq) t ht i hi) p

-- At even degree k, linear weights (shift=1) cannot contribute; every
-- surviving constant weight is nonnegative in every direction.
theorem even_nonnegative (ts : List (Term R P)) (good : P → Prop) (k : Nat)
    (he : k%2=0)
    (hw : ∀ p, good p → ∀ t ∈ ts, 0<t.weight p)
    (hz : ∀ p, good p → ∀ n, n<k → total ts p n=0)
    (identity : ∀ t ∈ ts, ∀ i, (∀ p, good p → t.factor i p=0) → ∀ p, t.factor i p=0)
    (hs : ∀ t ∈ ts, t.shift≤1)
    (hc : ∀ t ∈ ts, t.shift=0 → ∀ p, 0≤t.weight p) :
    ∀ p, 0≤total ts p k := by
  intro p
  rw [total_diagonal ts p k (global_vanish ts good k hw hz identity p)]
  apply diagTotal_nonneg
  intro t ht
  by_cases h0 : t.shift=0
  · exact diag_nonneg t p k (hc t ht h0 p)
  · have h1 : t.shift=1 := by have h := hs t ht; omega
    have hnot : ¬ (t.shift≤k ∧ (k-t.shift)%2=0) := by omega
    simp [diag,hnot]

-- Unequal residual shifts: lambda^2=c_b/c_a, mu=1/lambda.
theorem unequal_product_identity (a b p q ca cb l u : R)
    (hlu : l*u=1) (hca : l*l*ca*ca=ca*cb) (hcb : u*u*cb*cb=ca*cb) :
    let r := a-p*p
    let s := b-q*q
    a*b+ca*cb = a*q*q+p*p*s+(l*r+u*s)*(l*r+u*s)/2+
      l*l*(ca*ca-r*r)/2+u*u*(cb*cb-s*s)/2 := by
  dsimp
  grind

#print axioms conv_diagonal
#print axioms coeff_diagonal
#print axioms diagTotal_zero_each
#print axioms vanish_below
#print axioms global_vanish
#print axioms even_nonnegative
#print axioms unequal_product_identity
end ScaledJets11
