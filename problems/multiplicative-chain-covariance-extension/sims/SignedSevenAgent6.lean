import Std

set_option linter.unusedSectionVars false

namespace SignedSevenAgent6

open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

local instance : IntCast R := Ring.intCast

def index : Fin 7 → Nat := fun i =>
  [3,2,18,12,108,72,648][i.val]!

def vectors : Fin 7 → Fin 7 → Int := fun k i =>
  ([[500,0,-700,700,0,-980,343],
    [0,500,-700,-700,980,0,-343],
    [0,0,10,0,-7,7,0],
    [0,0,0,100,-70,-70,49],
    [0,0,0,0,20,0,-7],
    [0,0,0,0,0,20,-7],
    [0,0,0,0,0,0,1]] : List (List Int))[k.val]![i.val]!

def weights : Fin 7 → Int := fun k =>
  [1,1,200,2,50,50,5000][k.val]!

def doubled (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 then -1 else if q = 6 ∨ q = 9 then 1 else 0

def sum {α : Type u} [OfNat α 0] [Add α] (n : Nat) (f : Fin n → α) : α :=
  match n with
  | 0 => 0
  | n+1 => f 0 + sum n (fun i => f i.succ)

def quadratic {α : Type u} [OfNat α 0] [Add α] [Mul α]
    {n : Nat} (K : Fin n → Fin n → α) (v : Fin n → α) : α :=
  sum n fun i => sum n fun j => v i * v j * K i j

def coeff (i j : Fin 7) : Int :=
  sum 7 (fun k => weights k * vectors k i * vectors k j)

def pairValue (i j : Fin 7) : Int :=
  if index i ∣ index j then coeff i j * doubled (index j/index i)
  else if index j ∣ index i then coeff i j * doubled (index i/index j)
  else 0

def IsPSD (K : Fin 7 → Fin 7 → R) : Prop :=
  ∀ v, 0 ≤ quadratic K v

def Prescribed (K : Fin 7 → Fin 7 → R) : Prop :=
  ∀ i j, index i ∣ index j → 2 * K i j = Int.cast (doubled (index j / index i))

theorem index_positive : ∀ i, 0 < index i := by decide

theorem index_injective : ∀ i j, index i = index j → i = j := by decide

theorem weights_nonnegative : ∀ k, 0 ≤ weights k := by decide

theorem weights_values : ∀ k, weights k = 1 ∨ weights k = 2 ∨
    weights k = 50 ∨ weights k = 200 ∨ weights k = 5000 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cancel_incomparable : ∀ i j,
    ¬ index i ∣ index j → ¬ index j ∣ index i → coeff i j = 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem certificate_value :
    sum 7 (fun i => sum 7 (fun j => pairValue i j)) = -300000 := by decide

theorem sum_congr {n : Nat} (f g : Fin n → R) (h : ∀ i, f i = g i) :
    sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [h 0, ih _ _ (fun i => h i.succ)]

theorem sum_zero (n : Nat) : sum n (fun _ => (0 : R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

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

theorem sum_mul_right {n : Nat} (a : R) (f : Fin n → R) :
    sum n (fun i => f i * a) = sum n f * a := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem sum_swap {n m : Nat} (f : Fin n → Fin m → R) :
    sum n (fun i => sum m (fun j => f i j)) =
    sum m (fun j => sum n (fun i => f i j)) := by
  induction n with
  | zero =>
    change 0 = sum m (fun _ => (0 : R))
    rw [sum_zero]
  | succ n ih =>
    change sum m (f 0) + sum n (fun i => sum m (fun j => f i.succ j)) =
      sum m (fun j => f 0 j + sum n (fun i => f i.succ j))
    rw [ih, sum_add]

theorem cast_sum {n : Nat} (f : Fin n → Int) :
    sum n (fun i => (Int.cast (f i) : R)) = Int.cast (sum n f) := by
  induction n with
  | zero => simp [sum]; grind
  | succ n ih =>
    simp only [sum]
    rw [ih]
    grind

theorem sum_nonneg {n : Nat} (f : Fin n → R) (h : ∀ i, 0 ≤ f i) :
    0 ≤ sum n f := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    simp only [sum]
    have h0 := h 0
    have hr := ih (fun i => f i.succ) (fun i => h i.succ)
    grind

theorem weighted_identity (K : Fin 7 → Fin 7 → R) :
    sum 7 (fun k => Int.cast (weights k) *
      quadratic K (fun i => Int.cast (vectors k i))) =
    sum 7 (fun i => sum 7 (fun j => Int.cast (coeff i j)*K i j)) := by
  calc
    _ = sum 7 (fun k => sum 7 (fun i => sum 7 (fun j =>
        Int.cast (weights k * vectors k i * vectors k j) * K i j))) := by
      simp only [quadratic, ← sum_mul]
      apply sum_congr
      intro k
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      grind
    _ = sum 7 (fun i => sum 7 (fun k => sum 7 (fun j =>
        Int.cast (weights k * vectors k i * vectors k j) * K i j))) := by
      apply sum_swap
    _ = sum 7 (fun i => sum 7 (fun j => sum 7 (fun k =>
        Int.cast (weights k * vectors k i * vectors k j) * K i j))) := by
      apply sum_congr
      intro i
      apply sum_swap
    _ = _ := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      rw [sum_mul_right, cast_sum]
      rfl

theorem pair_transfer (K : Fin 7 → Fin 7 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) (i j : Fin 7) :
    2 * (Int.cast (coeff i j) * K i j) = Int.cast (pairValue i j) := by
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

theorem combined_identity (K : Fin 7 → Fin 7 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) :
    2 * sum 7 (fun k => Int.cast (weights k) *
      quadratic K (fun i => Int.cast (vectors k i))) = -300000 := by
  rw [weighted_identity]
  calc
    _ = sum 7 (fun i => sum 7 (fun j =>
        2 * (Int.cast (coeff i j) * K i j))) := by
      simp only [sum_mul]
    _ = sum 7 (fun i => sum 7 (fun j => (Int.cast (pairValue i j) : R))) := by
      apply sum_congr
      intro i
      apply sum_congr
      intro j
      exact pair_transfer K hs hp i j
    _ = Int.cast (sum 7 (fun i => sum 7 (fun j => pairValue i j))) := by
      simp only [cast_sum]
    _ = -300000 := by
      rw [certificate_value]
      grind

theorem no_psd_completion (K : Fin 7 → Fin 7 → R)
    (hs : ∀ i j, K i j = K j i) (hp : Prescribed K) : ¬ IsPSD K := by
  intro hpsd
  have hn : ∀ k, 0 ≤ (Int.cast (weights k) : R) *
      quadratic K (fun i => Int.cast (vectors k i)) := by
    intro k
    have hwc : (0 : R) ≤ Int.cast (weights k) := by
      rcases weights_values k with h|h|h|h|h <;> rw [h] <;> grind
    have hv := hpsd (fun i => Int.cast (vectors k i))
    exact OrderedRing.mul_nonneg hwc hv
  have hsum := sum_nonneg _ hn
  have hid := combined_identity K hs hp
  grind

def PositiveKernelPSD (K : Nat → Nat → R) : Prop :=
  ∀ n (s : Fin n → Nat), (∀ i, 0 < s i) →
    ∀ v, 0 ≤ quadratic (fun i j => K (s i) (s j)) v

def SourcePrescribed (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n →
    2 * K m n = Int.cast (doubled (n / m))

theorem no_positive_integer_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m)
    (hp : SourcePrescribed K) : ¬ PositiveKernelPSD K := by
  intro hpsd
  apply no_psd_completion (fun i j => K (index i) (index j))
  · intro i j
    exact hs _ _ (index_positive i) (index_positive j)
  · intro i j hij
    exact hp _ _ (index_positive i) (index_positive j) hij
  · exact hpsd 7 index index_positive

#print axioms index_injective
#print axioms cancel_incomparable
#print axioms certificate_value
#print axioms no_psd_completion
#print axioms no_positive_integer_kernel

end SignedSevenAgent6
