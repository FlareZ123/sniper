import Std

/-!
A finite obstruction to the literal divisibility-covariance problem MO 516934.

The matrix D represents TWICE the covariance. Thus D(i,i)=2 and the
prescribed entries at quotients 4 and 6 are 1. Unknown entries are completely
arbitrary elements of an ordered commutative ring; this is not limited to
rational completions. PositiveOnIntegerVectors is weaker than ordinary PSD,
and every real covariance matrix satisfies it.

The general soundness theorem, literal integer divisibility bridge, and all
finite coefficient checks are kernel proofs. No native_decide, sorry,
user axiom, probabilistic oracle, or numerical eigenvalue is used.
The all-chain positivity and probabilistic covariance-to-PSD arguments are
analytic obligations outside this file.

Frozen A41 manuscript: ecde405cba608286737eeb4302ab01c1fe88ed3b.
Frozen supplement: ed8406e766999246d66cbc209f6a125c449b000c.
The small twelve-variable certificate is a new Agent49 replacement, while
the original eight- and twelve-variable certificates are also checked.
-/

set_option maxRecDepth 1000000
set_option maxHeartbeats 10000000

namespace CovarianceObstruction49
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast

def sumList {A : Type u} [Add A] [OfNat A 0] : List A → A
  | [] => 0
  | a :: xs => a + sumList xs

def total {A : Type u} [Add A] [OfNat A 0] {n : Nat}
    (f : Fin n → A) : A := sumList ((List.finRange n).map f)

def comparable {n : Nat} (xs : Fin n → Nat) (i j : Fin n) : Prop :=
  min (xs i) (xs j) ∣ max (xs i) (xs j)

instance {n : Nat} (xs : Fin n → Nat) (i j : Fin n) :
    Decidable (comparable xs i j) :=
  inferInstanceAs (Decidable (min (xs i) (xs j) ∣ max (xs i) (xs j)))

def prescribed {n : Nat} (xs : Fin n → Nat) (c : Nat → Int)
    (i j : Fin n) : Int :=
  c (max (xs i) (xs j) / min (xs i) (xs j))

def combined {n : Nat} (a b : Fin n → Int) (i j : Fin n) : Int :=
  a i * a j + b i * b j

def knownTerm {n : Nat} (xs : Fin n → Nat) (c : Nat → Int)
    (w : Fin n → Fin n → Int) (i j : Fin n) : Int :=
  if comparable xs i j then w i j * prescribed xs c i j else 0

def certificateValue {n : Nat} (xs : Fin n → Nat) (c : Nat → Int)
    (a b : Fin n → Int) : Int :=
  total (fun i => total (fun j => knownTerm xs c (combined a b) i j))

section Algebra
variable {R : Type u} [CommRing R]

def pairing {n : Nat} (D : Fin n → Fin n → R)
    (w : Fin n → Fin n → Int) : R :=
  total (fun i => total (fun j => (w i j : R) * D i j))

def quadratic {n : Nat} (D : Fin n → Fin n → R) (a : Fin n → Int) : R :=
  pairing D (fun i j => a i * a j)

def IsCompletion {n : Nat} (xs : Fin n → Nat) (c : Nat → Int)
    (D : Fin n → Fin n → R) : Prop :=
  ∀ i j, comparable xs i j → D i j = (prescribed xs c i j : R)

private theorem sumList_map_add {A : Type v} (xs : List A) (f g : A → R) :
    sumList (xs.map (fun x => f x + g x)) =
      sumList (xs.map f) + sumList (xs.map g) := by
  induction xs with
  | nil => simp [sumList, Semiring.add_zero]
  | cons a xs ih =>
    simp only [List.map_cons, sumList, ih]
    rw [Semiring.add_assoc (f a) (g a)
          (sumList (xs.map f) + sumList (xs.map g)),
        ← Semiring.add_assoc (g a) (sumList (xs.map f)) (sumList (xs.map g)),
        Semiring.add_comm (g a) (sumList (xs.map f)),
        Semiring.add_assoc (sumList (xs.map f)) (g a) (sumList (xs.map g)),
        ← Semiring.add_assoc (f a) (sumList (xs.map f))
          (g a + sumList (xs.map g))]

theorem total_add {n : Nat} (f g : Fin n → R) :
    total (fun i => f i + g i) = total f + total g :=
  sumList_map_add _ _ _

private theorem sumList_cast (xs : List Int) :
    sumList (xs.map (fun z : Int => (z : R))) = ((sumList xs : Int) : R) := by
  induction xs with
  | nil => simp [sumList, Ring.intCast_zero]
  | cons a xs ih =>
    simp only [List.map_cons, sumList, ih, Ring.intCast_add]

theorem total_cast {n : Nat} (f : Fin n → Int) :
    total (fun i => (f i : R)) = ((total f : Int) : R) := by
  unfold total
  simpa only [List.map_map, Function.comp_def] using
    (sumList_cast (R := R) ((List.finRange n).map f))

private theorem sumList_mul (xs : List R) (r : R) :
    sumList (xs.map (fun x => r * x)) = r * sumList xs := by
  induction xs with
  | nil => simp [sumList, Semiring.mul_zero]
  | cons a xs ih =>
    simp only [List.map_cons, sumList, ih, Semiring.left_distrib]

theorem total_mul {n : Nat} (f : Fin n → R) (r : R) :
    total (fun i => r * f i) = r * total f := by
  unfold total
  simpa only [List.map_map, Function.comp_def] using
    (sumList_mul ((List.finRange n).map f) r)

theorem quadratic_add_pairing {n : Nat} (D : Fin n → Fin n → R)
    (a b : Fin n → Int) :
    quadratic D a + quadratic D b = pairing D (combined a b) := by
  simp only [quadratic, pairing, combined, Ring.intCast_add,
    Semiring.right_distrib, total_add]

/-- Algebraic cancellation applies to every value of every unspecified entry. -/
theorem certificate_pairing {n : Nat} (xs : Fin n → Nat) (c : Nat → Int)
    (a b : Fin n → Int) (D : Fin n → Fin n → R)
    (hD : IsCompletion xs c D)
    (hz : ∀ i j, ¬ comparable xs i j → combined a b i j = 0) :
    quadratic D a + quadratic D b = (certificateValue xs c a b : R) := by
  rw [quadratic_add_pairing]
  have cell : ∀ i j, (combined a b i j : R) * D i j =
      (knownTerm xs c (combined a b) i j : R) := by
    intro i j
    by_cases h : comparable xs i j
    · rw [hD i j h]
      simp only [knownTerm, if_pos h, Ring.intCast_mul]
    · rw [hz i j h]
      simp only [knownTerm, if_neg h, Ring.intCast_zero, Semiring.zero_mul]
  calc
    pairing D (combined a b) =
        total (fun i => total (fun j =>
          (knownTerm xs c (combined a b) i j : R))) := by
      unfold pairing
      apply congrArg total
      funext i
      apply congrArg total
      funext j
      exact cell i j
    _ = (certificateValue xs c a b : R) := by
      simp only [certificateValue, total_cast]

theorem quadratic_scale {n : Nat} (D : Fin n → Fin n → R)
    (v : Fin n → Int) (r : R) :
    quadratic (fun i j => r * D i j) v = r * quadratic D v := by
  unfold quadratic pairing
  have cell : ∀ i j, ((v i * v j : Int) : R) * (r * D i j) =
      r * (((v i * v j : Int) : R) * D i j) := by
    intro i j
    calc
      ((v i * v j : Int) : R) * (r * D i j) =
          (((v i * v j : Int) : R) * r) * D i j :=
        (Semiring.mul_assoc _ _ _).symm
      _ = (r * ((v i * v j : Int) : R)) * D i j :=
        congrArg (fun z : R => z * D i j) (CommSemiring.mul_comm _ _)
      _ = r * (((v i * v j : Int) : R) * D i j) :=
        Semiring.mul_assoc _ _ _
  calc
    total (fun i => total (fun j => ((v i * v j : Int) : R) * (r * D i j))) =
        total (fun i => total (fun j => r * (((v i * v j : Int) : R) * D i j))) := by
      apply congrArg total
      funext i
      apply congrArg total
      funext j
      exact cell i j
    _ = r * total (fun i => total (fun j => ((v i * v j : Int) : R) * D i j)) := by
      simp only [total_mul]

/-- Bridge from the literal source rule on comparable positive integers. -/
theorem restriction_from_divisibility {n : Nat} (xs : Fin n → Nat)
    (hx : ∀ i, 0 < xs i) (c : Nat → Int) (K : Nat → Nat → R)
    (hs : ∀ m n, K m n = K n m)
    (hp : ∀ m n, 0 < m → 0 < n → m ∣ n →
      (2 : R) * K m n = (c (n / m) : R)) :
    IsCompletion xs c (fun i j => (2 : R) * K (xs i) (xs j)) := by
  intro i j h
  by_cases hij : xs i ≤ xs j
  · have hd : xs i ∣ xs j := by
      simpa only [comparable, Nat.min_eq_left hij, Nat.max_eq_right hij] using h
    simpa only [prescribed, Nat.min_eq_left hij, Nat.max_eq_right hij] using
      hp (xs i) (xs j) (hx i) (hx j) hd
  · have hji : xs j ≤ xs i := by omega
    have hd : xs j ∣ xs i := by
      simpa only [comparable, Nat.min_eq_right hji, Nat.max_eq_left hji] using h
    rw [hs (xs i) (xs j)]
    simpa only [prescribed, Nat.min_eq_right hji, Nat.max_eq_left hji] using
      hp (xs j) (xs i) (hx j) (hx i) hd

end Algebra

section Order
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

def PositiveOnIntegerVectors {n : Nat} (D : Fin n → Fin n → R) : Prop :=
  ∀ v : Fin n → Int, 0 ≤ quadratic D v

def PositiveKernel (K : Nat → Nat → R) : Prop :=
  ∀ (n : Nat) (xs : Fin n → Nat), (∀ i, 0 < xs i) →
    ∀ v : Fin n → Int, 0 ≤ quadratic (fun i j => K (xs i) (xs j)) v

/-- A negative certificate rules out even positivity on integer test vectors. -/
theorem generic_obstruction {n : Nat} (xs : Fin n → Nat) (c : Nat → Int)
    (a b : Fin n → Int)
    (hz : ∀ i j, ¬ comparable xs i j → combined a b i j = 0)
    (hn : certificateValue xs c a b < 0)
    (D : Fin n → Fin n → R) (hD : IsCompletion xs c D) :
    ¬ PositiveOnIntegerVectors D := by
  intro hpos
  have hh : (0 : R) ≤ quadratic D a + quadratic D b := by
    have h := OrderedAdd.add_le_add (hpos a) (hpos b)
    simpa only [Semiring.add_zero] using h
  rw [certificate_pairing xs c a b D hD hz] at hh
  have hi : (0 : Int) ≤ certificateValue xs c a b :=
    OrderedRing.le_of_intCast_le_intCast 0 (certificateValue xs c a b)
      (by simpa only [Ring.intCast_zero] using hh)
  omega

/-- Source-faithful universal version: there is no real covariance kernel
with the displayed doubled quotient values. No rational-entry assumption. -/
theorem generic_global_obstruction {n : Nat} (xs : Fin n → Nat)
    (hx : ∀ i, 0 < xs i) (c : Nat → Int) (a b : Fin n → Int)
    (hz : ∀ i j, ¬ comparable xs i j → combined a b i j = 0)
    (hn : certificateValue xs c a b < 0)
    (K : Nat → Nat → R)
    (hs : ∀ m n, K m n = K n m)
    (hp : ∀ m n, 0 < m → 0 < n → m ∣ n →
      (2 : R) * K m n = (c (n / m) : R)) :
    ¬ PositiveKernel K := by
  intro hpos
  apply generic_obstruction xs c a b hz hn
    (fun i j => (2 : R) * K (xs i) (xs j))
    (restriction_from_divisibility xs hx c K hs hp)
  intro v
  rw [quadratic_scale]
  have hv := hpos n xs hx v
  have hadd := OrderedAdd.add_le_add hv hv
  have htwo : (2 : R) = 1 + 1 := Semiring.ofNat_succ 1
  rw [htwo, Semiring.right_distrib, Semiring.one_mul, Semiring.one_mul]
  simpa only [Semiring.add_zero] using hadd

end Order

def indices12 (i : Fin 12) : Nat :=
  ([2,3,12,18,72,108,432,648,2592,3888,15552,23328] : List Nat).getD i.val 0

def indices8 (i : Fin 8) : Nat :=
  ([2,3,12,18,72,108,432,648] : List Nat).getD i.val 0

def twiceTwo (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def twiceThree (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 then -1 else if q = 6 ∨ q = 9 then 1 else 0

def smallA (i : Fin 12) : Int :=
  ([-1,2,1,-4,1,5,-3,-4,4,2,-3,0] : List Int).getD i.val 0

def smallB (i : Fin 12) : Int :=
  ([-1,-2,4,1,-5,1,4,-3,-2,4,0,-2] : List Int).getD i.val 0

def frozenA (i : Fin 12) : Int :=
  ([2839714,0,-3758445,2004504,3163972,-4716480,-572220,5650528,
    -1615629,-3941280,2186850,1811536] : List Int).getD i.val 0

def frozenB (i : Fin 12) : Int :=
  ([0,2839714,-2004504,-3758445,4716480,3163972,-5650528,-572220,
    3941280,-1615629,-1811536,2186850] : List Int).getD i.val 0

def threeA (i : Fin 8) : Int :=
  ([1,0,-1,-1,0,2,1,-1] : List Int).getD i.val 0

def threeB (i : Fin 8) : Int :=
  ([0,1,1,-1,-2,0,1,1] : List Int).getD i.val 0

theorem indices12_positive : ∀ i, 0 < indices12 i := by decide
theorem indices8_positive : ∀ i, 0 < indices8 i := by decide

theorem small_unknowns : ∀ i j, ¬ comparable indices12 i j →
    combined smallA smallB i j = 0 := by decide

theorem small_value : certificateValue indices12 twiceTwo smallA smallB = -4 := by decide

theorem frozen_unknowns : ∀ i j, ¬ comparable indices12 i j →
    combined frozenA frozenB i j = 0 := by decide

theorem frozen_value : certificateValue indices12 twiceTwo frozenA frozenB =
    -948703011976 := by decide

theorem three_unknowns : ∀ i j, ¬ comparable indices8 i j →
    combined threeA threeB i j = 0 := by decide

theorem three_value : certificateValue indices8 twiceThree threeA threeB = -4 := by decide

section Conclusions
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem two_support_no_completion (D : Fin 12 → Fin 12 → R)
    (hD : IsCompletion indices12 twiceTwo D) : ¬ PositiveOnIntegerVectors D :=
  generic_obstruction indices12 twiceTwo smallA smallB small_unknowns
    (by rw [small_value]; decide) D hD

theorem frozen_two_support_no_completion (D : Fin 12 → Fin 12 → R)
    (hD : IsCompletion indices12 twiceTwo D) : ¬ PositiveOnIntegerVectors D :=
  generic_obstruction indices12 twiceTwo frozenA frozenB frozen_unknowns
    (by rw [frozen_value]; decide) D hD

theorem three_support_no_completion (D : Fin 8 → Fin 8 → R)
    (hD : IsCompletion indices8 twiceThree D) : ¬ PositiveOnIntegerVectors D :=
  generic_obstruction indices8 twiceThree threeA threeB three_unknowns
    (by rw [three_value]; decide) D hD

theorem two_support_no_positive_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, K m n = K n m)
    (hp : ∀ m n, 0 < m → 0 < n → m ∣ n →
      (2 : R) * K m n = (twiceTwo (n / m) : R)) : ¬ PositiveKernel K :=
  generic_global_obstruction indices12 indices12_positive twiceTwo
    smallA smallB small_unknowns (by rw [small_value]; decide) K hs hp

theorem three_support_no_positive_kernel (K : Nat → Nat → R)
    (hs : ∀ m n, K m n = K n m)
    (hp : ∀ m n, 0 < m → 0 < n → m ∣ n →
      (2 : R) * K m n = (twiceThree (n / m) : R)) : ¬ PositiveKernel K :=
  generic_global_obstruction indices8 indices8_positive twiceThree
    threeA threeB three_unknowns (by rw [three_value]; decide) K hs hp

end Conclusions

#print axioms certificate_pairing
#print axioms generic_obstruction
#print axioms restriction_from_divisibility
#print axioms generic_global_obstruction
#print axioms small_unknowns
#print axioms small_value
#print axioms frozen_value
#print axioms three_value
#print axioms two_support_no_completion
#print axioms frozen_two_support_no_completion
#print axioms three_support_no_completion
#print axioms two_support_no_positive_kernel
#print axioms three_support_no_positive_kernel

end CovarianceObstruction49
