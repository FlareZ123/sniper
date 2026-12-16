import Std

/-!
Agent 6: exact eleven-variable obstruction, with literal covariance bridge.
The eleven indices and two integer vectors are from Agent 41's frozen
eleven-variable-obstruction.md (Git blob dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff).
The proof architecture is adapted from Agent 6 CovarianceFull6.lean.

This file proves the eleven-variable obstruction and hence the upper bound
on the minimum obstruction size. It does NOT formalize the separate exhaustive
completion result for matrices of order at most ten.
-/

set_option linter.unusedSectionVars false

namespace CovarianceEleven6

open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

def index : Fin 11 → Nat := fun i =>
  [3,18,72,108,432,648,2592,3888,15552,93312,559872][i.val]!

def av : Fin 11 → Int := fun i =>
  [-185,370,-240,-315,500,0,-448,192,192,-128,64][i.val]!

def bv : Fin 11 → Int := fun i =>
  [-80,160,180,-420,0,500,-336,-256,444,-296,148][i.val]!

def doubled (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def sum {α : Type u} [OfNat α 0] [Add α] (n : Nat) (f : Fin n → α) : α :=
  match n with
  | 0 => 0
  | n+1 => f 0 + sum n (fun i => f i.succ)

def quadratic {α : Type u} [OfNat α 0] [Add α] [Mul α]
    {n : Nat} (K : Fin n → Fin n → α) (v : Fin n → α) : α :=
  sum n fun i => sum n fun j => v i * v j * K i j

def IsPSD (K : Fin 11 → Fin 11 → R) : Prop :=
  ∀ v, 0 ≤ quadratic K v

def Prescribed (K : Fin 11 → Fin 11 → R) : Prop :=
  ∀ i j, index i ∣ index j → 2 * K i j = Int.cast (doubled (index j / index i))

theorem index_positive : ∀ i, 0 < index i := by decide

theorem index_strictly_increasing : ∀ i j, i < j → index i < index j := by decide

theorem unordered_incomparable_exact : ∀ i j,
    (i < j ∧ ¬ index i ∣ index j ∧ ¬ index j ∣ index i) ↔
      (i.val = 2 ∧ j.val = 3) ∨ (i.val = 4 ∧ j.val = 5) ∨
        (i.val = 6 ∧ j.val = 7) := by decide

theorem cancel_incomparable : ∀ i j,
    ¬ index i ∣ index j → ¬ index j ∣ index i →
    av i * av j + bv i * bv j = 0 := by decide

def pairValue (i j : Fin 11) : Int :=
  if index i ∣ index j then
    (av i*av j+bv i*bv j)*doubled (index j/index i)
  else if index j ∣ index i then
    (av i*av j+bv i*bv j)*doubled (index i/index j)
  else 0

set_option maxRecDepth 10000 in
theorem certificate_value : sum 11 (fun i => sum 11 (fun j => pairValue i j)) = -7500 := by decide

theorem sum_congr {n : Nat} (f g : Fin n → R) (h : ∀ i, f i = g i) :
    sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [h 0, ih _ _ (fun i => h i.succ)]

theorem sum_add {n : Nat} (f g : Fin n → R) :
    sum n (fun i => f i + g i) = sum n f + sum n g := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem sum_mul {n : Nat} (a : R) (f : Fin n → R) :
    sum n (fun i => a * f i) = a * sum n f := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem cast_sum {n : Nat} (f : Fin n → Int) :
    sum n (fun i => (Int.cast (f i) : R)) = Int.cast (sum n f) := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem pair_transfer (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) (i j : Fin 11) :
    2 * ((Int.cast (av i)*Int.cast (av j) +
      Int.cast (bv i)*Int.cast (bv j)) * K i j) = Int.cast (pairValue i j) := by
  unfold pairValue
  split
  next h =>
    have hv := hp i j h
    grind
  next h =>
    split
    next h' =>
      have hv := hp j i h'
      have hs' := hs i j
      grind
    next h' =>
      have hz := cancel_incomparable i j h h'
      have hc := congrArg (fun z : Int => (Int.cast z : R)) hz
      grind

theorem combined_identity (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) :
    2 * (quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i))) = -7500 := by
  calc
    _ = sum 11 (fun i => sum 11 (fun j =>
        2 * (Int.cast (av i)*Int.cast (av j)*K i j +
          Int.cast (bv i)*Int.cast (bv j)*K i j))) := by
      simp only [quadratic, sum_add, sum_mul]
    _ = sum 11 (fun i => sum 11 (fun j =>
        2 * ((Int.cast (av i)*Int.cast (av j) +
          Int.cast (bv i)*Int.cast (bv j))*K i j))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      grind
    _ = sum 11 (fun i => sum 11 (fun j => (Int.cast (pairValue i j) : R))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer K hs hp i j
    _ = Int.cast (sum 11 (fun i => sum 11 (fun j => pairValue i j))) := by
      simp only [cast_sum]
    _ = -7500 := by
      rw [certificate_value]
      grind

theorem no_psd_completion (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) : ¬ IsPSD K := by
  intro hpsd
  have ha := hpsd (fun i => Int.cast (av i))
  have hb := hpsd (fun i => Int.cast (bv i))
  have hc := combined_identity K hs hp
  grind

def PositiveKernelPSD (K : Nat → Nat → R) : Prop :=
  ∀ n (s : Fin n → Nat), (∀ i, 0 < s i) →
    ∀ v, 0 ≤ quadratic (fun i j => K (s i) (s j)) v

def SourcePrescribed (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n →
    2 * K m n = Int.cast (doubled (n / m))

/-- No covariance kernel on all positive integers can have the source data
    c(1)=1, c(4)=c(6)=1/2, c(q)=0 otherwise.  The scalar is arbitrary:
    in particular the statement specializes to the ordered field of reals.
    Every PSD and divisibility hypothesis is explicit; no spectral assumption
    or floating-point computation is used. -/
theorem no_positive_integer_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : SourcePrescribed K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply no_psd_completion (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 11 index index_positive

/- Literal normalized source data; the bridge below checks the scaling used
   by the finite integer certificate rather than assuming it. -/
def covariance (half : R) (q : Nat) : R :=
  if q = 1 then 1 else if q = 4 ∨ q = 6 then half else 0

theorem covariance_one (half : R) : covariance half 1 = 1 := by
  simp [covariance]

theorem covariance_four (half : R) : covariance half 4 = half := by
  simp [covariance]

theorem covariance_six (half : R) : covariance half 6 = half := by
  simp [covariance]

theorem covariance_elsewhere (half : R) (q : Nat)
    (h1 : q ≠ 1) (h4 : q ≠ 4) (h6 : q ≠ 6) : covariance half q = 0 := by
  simp [covariance, h1, h4, h6]

theorem covariance_nonnegative (half : R) (hhalf : 2*half = 1) (q : Nat) :
    0 ≤ covariance half q := by
  have ho : (0 : R) < 1 := OrderedRing.zero_lt_one
  have hh : 0 ≤ half := by grind
  unfold covariance
  by_cases h1 : q = 1 <;> by_cases he : q = 4 ∨ q = 6 <;>
    simp only [h1, he, ↓reduceIte] <;> grind

theorem covariance_doubled (half : R) (hhalf : 2*half = 1) (q : Nat) :
    2 * covariance half q = (Int.cast (doubled q) : R) := by
  unfold covariance doubled
  by_cases h1 : q = 1 <;> by_cases he : q = 4 ∨ q = 6 <;>
    simp only [h1, he, ↓reduceIte] <;> grind

def LiteralPrescribed (half : R) (K : Fin 11 → Fin 11 → R) : Prop :=
  ∀ i j, index i ∣ index j → K i j = covariance half (index j / index i)

theorem literal_prescription_implies_doubled (half : R) (hhalf : 2*half = 1)
    (K : Fin 11 → Fin 11 → R) (hp : LiteralPrescribed half K) : Prescribed K := by
  intro i j hij
  rw [hp i j hij]
  exact covariance_doubled half hhalf _

theorem literal_variance_sum (half : R) (hhalf : 2*half = 1)
    (K : Fin 11 → Fin 11 → R) (hs : ∀ i j, K i j = K j i)
    (hp : LiteralPrescribed half K) :
    quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i)) = -3750 := by
  have hh := combined_identity K hs (literal_prescription_implies_doubled half hhalf K hp)
  grind

/-- Source-faithful eleven-variable obstruction, with all three free
    incomparable pairs quantified inside the arbitrary matrix `K`. -/
theorem eleven_variable_obstruction (half : R) (hhalf : 2*half = 1)
    (K : Fin 11 → Fin 11 → R) (hs : ∀ i j, K i j = K j i)
    (hp : LiteralPrescribed half K) : ¬ IsPSD K := by
  exact no_psd_completion K hs (literal_prescription_implies_doubled half hhalf K hp)

def LiteralSourcePrescribed (half : R) (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n → K m n = covariance half (n/m)

theorem literal_source_implies_doubled (half : R) (hhalf : 2*half = 1)
    (K : Nat → Nat → R) (hp : LiteralSourcePrescribed half K) : SourcePrescribed K := by
  intro m n hm hn hd
  rw [hp m n hm hn hd]
  exact covariance_doubled half hhalf _

theorem no_literal_positive_integer_kernel (half : R) (hhalf : 2*half = 1)
    (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : LiteralSourcePrescribed half K) : ¬ PositiveKernelPSD K := by
  exact no_positive_integer_kernel K hs (literal_source_implies_doubled half hhalf K hp)

theorem no_literal_completion (half : R) (hhalf : 2*half = 1) :
    ¬ ∃ K : Nat → Nat → R,
      (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
      LiteralSourcePrescribed half K ∧ PositiveKernelPSD K := by
  intro h
  rcases h with ⟨K, hs, hp, hpsd⟩
  exact no_literal_positive_integer_kernel half hhalf K hs hp hpsd

#print no_psd_completion
#print axioms no_psd_completion
#print axioms certificate_value
#print axioms cancel_incomparable
#print no_positive_integer_kernel
#print axioms no_positive_integer_kernel
#print eleven_variable_obstruction
#print literal_variance_sum
#print no_literal_completion
#print axioms unordered_incomparable_exact
#print axioms literal_prescription_implies_doubled
#print axioms eleven_variable_obstruction
#print axioms literal_variance_sum
#print axioms no_literal_completion

end CovarianceEleven6

/-! Symbolic-ray extension. The eleven-variable source above is copied
verbatim; no coefficient parameter is approximated or sampled.
The separate exhaustive lower bound through order ten is not formalized here. -/

namespace CovarianceElevenRay6

open Lean.Grind CovarianceEleven6

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

def pairConstant (i j : Fin 11) : Int :=
  if index i ∣ index j then
    if index j / index i = 1 then av i*av j+bv i*bv j else 0
  else if index j ∣ index i then
    if index i / index j = 1 then av i*av j+bv i*bv j else 0
  else 0

set_option maxRecDepth 10000 in
theorem pair_constant_sum :
    sum 11 (fun i => sum 11 (fun j => pairConstant i j)) = 1848750 := by decide

theorem sum_sub {n : Nat} (f g : Fin n → R) :
    sum n (fun i => f i - g i) = sum n f - sum n g := by
  induction n with
  | zero => simp only [sum]; grind
  | succ n ih => simp only [sum, ih]; grind

/-- Exact symbolic entry identity.  The integer `pairValue` is the frozen
    doubled certificate, while `pairConstant` extracts its diagonal part. -/
theorem pair_transfer_ray (τ : R) (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : LiteralPrescribed τ K) (i j : Fin 11) :
    (Int.cast (av i)*Int.cast (av j) + Int.cast (bv i)*Int.cast (bv j)) * K i j
      = Int.cast (pairConstant i j)
        + τ * (Int.cast (pairValue i j) - 2*Int.cast (pairConstant i j)) := by
  by_cases hd : index i ∣ index j
  · simp only [pairConstant, pairValue, hd, ↓reduceIte]
    rw [hp i j hd]
    unfold covariance doubled
    by_cases h1 : index j / index i = 1 <;>
      by_cases he : index j / index i = 4 ∨ index j / index i = 6 <;>
      simp only [h1, he, ↓reduceIte] <;> grind
  · by_cases hd' : index j ∣ index i
    · simp only [pairConstant, pairValue, hd, hd', ↓reduceIte]
      rw [hs i j, hp j i hd']
      unfold covariance doubled
      by_cases h1 : index i / index j = 1 <;>
        by_cases he : index i / index j = 4 ∨ index i / index j = 6 <;>
        simp only [h1, he, ↓reduceIte] <;> grind
    · simp only [pairConstant, pairValue, hd, hd', ↓reduceIte]
      have hz := cancel_incomparable i j hd hd'
      have hc := congrArg (fun z : Int => (Int.cast z : R)) hz
      grind

/-- For arbitrary scalar τ, the same two integer vectors have this exact
    affine sum of quadratic forms. No bounded parameter range is assumed. -/
theorem literal_ray_variance_sum (τ : R) (K : Fin 11 → Fin 11 → R)
    (hs : ∀ i j, K i j = K j i) (hp : LiteralPrescribed τ K) :
    quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i)) = 1848750 - 3705000*τ := by
  calc
    _ = sum 11 (fun i => sum 11 (fun j =>
        (Int.cast (av i)*Int.cast (av j) + Int.cast (bv i)*Int.cast (bv j))*K i j)) := by
      have he :
          sum 11 (fun i => sum 11 (fun j =>
            (Int.cast (av i)*Int.cast (av j) + Int.cast (bv i)*Int.cast (bv j))*K i j))
          = sum 11 (fun i => sum 11 (fun j =>
            Int.cast (av i)*Int.cast (av j)*K i j +
              Int.cast (bv i)*Int.cast (bv j)*K i j)) := by
        apply sum_congr
        intro i
        apply sum_congr
        intro j
        grind
      rw [he]
      simp only [sum_add, quadratic]
    _ = sum 11 (fun i => sum 11 (fun j =>
        Int.cast (pairConstant i j)
          + τ * (Int.cast (pairValue i j) - 2*Int.cast (pairConstant i j)))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer_ray τ K hs hp i j
    _ = (Int.cast (sum 11 (fun i => sum 11 (fun j => pairConstant i j))) : R)
        + τ * (Int.cast (sum 11 (fun i => sum 11 (fun j => pairValue i j)))
          - 2*Int.cast (sum 11 (fun i => sum 11 (fun j => pairConstant i j)))) := by
      simp only [sum_add, sum_mul, sum_sub, cast_sum]
    _ = 1848750 - 3705000*τ := by
      rw [pair_constant_sum, certificate_value]
      grind

/-- Exact ray obstruction: `988*τ > 493`, without division or floating point. -/
theorem eleven_variable_ray_obstruction (τ : R) (hτ : 493 < 988*τ)
    (K : Fin 11 → Fin 11 → R) (hs : ∀ i j, K i j = K j i)
    (hp : LiteralPrescribed τ K) : ¬ IsPSD K := by
  intro hpsd
  have ha := hpsd (fun i => Int.cast (av i))
  have hb := hpsd (fun i => Int.cast (bv i))
  have hc := literal_ray_variance_sum τ K hs hp
  grind

theorem no_positive_integer_kernel_on_ray (τ : R) (hτ : 493 < 988*τ)
    (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : LiteralSourcePrescribed τ K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply eleven_variable_ray_obstruction τ hτ (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 11 index index_positive

theorem no_completion_on_ray (τ : R) (hτ : 493 < 988*τ) :
    ¬ ∃ K : Nat → Nat → R,
      (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
      LiteralSourcePrescribed τ K ∧ PositiveKernelPSD K := by
  intro h
  rcases h with ⟨K, hs, hp, hpsd⟩
  exact no_positive_integer_kernel_on_ray τ hτ K hs hp hpsd

#print literal_ray_variance_sum
#print eleven_variable_ray_obstruction
#print no_completion_on_ray
#print axioms pair_constant_sum
#print axioms literal_ray_variance_sum
#print axioms eleven_variable_ray_obstruction
#print axioms no_completion_on_ray

end CovarianceElevenRay6
