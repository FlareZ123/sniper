import Std

set_option linter.unusedSectionVars false

namespace CovarianceFull6

open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

example (x y : R) (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x+y := by grind
example (x y : R) (h : x+y = -1) (hx : 0 ≤ x) (hy : 0 ≤ y) : False := by grind

def index : Fin 12 → Nat := fun i =>
  [2,3,12,18,72,108,432,648,2592,3888,15552,23328][i.val]!

def av : Fin 12 → Int := fun i =>
  [-2,2,1,-5,1,6,-4,-5,5,2,-3,0][i.val]!

def bv : Fin 12 → Int := fun i =>
  [-2,-2,5,1,-6,1,5,-4,-2,5,0,-3][i.val]!

def doubled (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def sum {α : Type u} [OfNat α 0] [Add α] (n : Nat) (f : Fin n → α) : α :=
  match n with
  | 0 => 0
  | n+1 => f 0 + sum n (fun i => f i.succ)

def quadratic {α : Type u} [OfNat α 0] [Add α] [Mul α]
    {n : Nat} (K : Fin n → Fin n → α) (v : Fin n → α) : α :=
  sum n fun i => sum n fun j => v i * v j * K i j

def IsPSD (K : Fin 12 → Fin 12 → R) : Prop :=
  ∀ v, 0 ≤ quadratic K v

def Prescribed (K : Fin 12 → Fin 12 → R) : Prop :=
  ∀ i j, index i ∣ index j → 2 * K i j = Int.cast (doubled (index j / index i))

theorem index_positive : ∀ i, 0 < index i := by decide

theorem cancel_incomparable : ∀ i j,
    ¬ index i ∣ index j → ¬ index j ∣ index i →
    av i * av j + bv i * bv j = 0 := by decide

def pairValue (i j : Fin 12) : Int :=
  if index i ∣ index j then
    (av i*av j+bv i*bv j)*doubled (index j/index i)
  else if index j ∣ index i then
    (av i*av j+bv i*bv j)*doubled (index i/index j)
  else 0

set_option maxRecDepth 10000 in
theorem certificate_value : sum 12 (fun i => sum 12 (fun j => pairValue i j)) = -2 := by decide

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

theorem pair_transfer (K : Fin 12 → Fin 12 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) (i j : Fin 12) :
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

theorem combined_identity (K : Fin 12 → Fin 12 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) :
    2 * (quadratic K (fun i => Int.cast (av i)) +
      quadratic K (fun i => Int.cast (bv i))) = -2 := by
  calc
    _ = sum 12 (fun i => sum 12 (fun j =>
        2 * (Int.cast (av i)*Int.cast (av j)*K i j +
          Int.cast (bv i)*Int.cast (bv j)*K i j))) := by
      simp only [quadratic, sum_add, sum_mul]
    _ = sum 12 (fun i => sum 12 (fun j =>
        2 * ((Int.cast (av i)*Int.cast (av j) +
          Int.cast (bv i)*Int.cast (bv j))*K i j))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      grind
    _ = sum 12 (fun i => sum 12 (fun j => (Int.cast (pairValue i j) : R))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer K hs hp i j
    _ = Int.cast (sum 12 (fun i => sum 12 (fun j => pairValue i j))) := by
      simp only [cast_sum]
    _ = -2 := by
      rw [certificate_value]
      grind

theorem no_psd_completion (K : Fin 12 → Fin 12 → R)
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
    or numerical computation is used. -/
theorem no_positive_integer_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : SourcePrescribed K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply no_psd_completion (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 12 index index_positive

#print no_psd_completion
#print axioms no_psd_completion
#print axioms certificate_value
#print axioms cancel_incomparable
#print no_positive_integer_kernel
#print axioms no_positive_integer_kernel

end CovarianceFull6
