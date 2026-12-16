import Std

/-!
Standalone combined replay artifact. The two core namespaces below preserve all
proof declarations of the independently replayed sources. Comments are
adapted to this combined artifact, and the second redundant "import Std"
line is removed:
  CovarianceObstruction49.lean Git blob e44bb607565754a0a5b9c6e092cd29d9a5057791
  DivisibilityChain49.lean Git blob 6379e2c773e92db791a0f9fe188bb4ce5bfe9cc3
The short final namespace supplies normalization and the full-PSD bridge.
The existing replay runner accepts one standalone file and intentionally
does not inherit a repository import path, so this concatenation is the
portable checked artifact rather than a second implementation of either core.
-/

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
The all-chain positivity argument, including repeated indices, is proved
in the later DivisibilityChain49 namespace of this combined artifact.
The probabilistic covariance-to-PSD implication is an ordinary analytic
bridge outside the Lean formalization.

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
      simp only [knownTerm, ite_eq_left h, Ring.intCast_mul]
    · rw [hz i j h]
      simp only [knownTerm, ite_eq_right h, Ring.intCast_zero, Semiring.zero_mul]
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
  change (2 : R) * K (xs i) (xs j) = (prescribed xs c i j : R)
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
  change (0 : R) ≤ quadratic (fun i j => (2 : R) * K (xs i) (xs j)) v
  rw [quadratic_scale]
  have hv := hpos n xs hx v
  have hadd := OrderedAdd.add_le_add hv hv
  have htwo : (2 : R) = 1 + 1 := Semiring.ofNat_succ 1
  rw [htwo, Semiring.right_distrib, Semiring.one_mul]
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


end CovarianceObstruction49


/-!
Unbounded divisibility-chain positivity for the literal two-support example:
c(1)=1, c(4)=c(6)=1/2, and c(q)=0 otherwise.

All finite chain lengths and all coefficient vectors over an arbitrary
linearly ordered commutative ring are quantified. No finite search,
rational-vector restriction, assumed PSD, or assumed graph-degree bound
stands in for the source problem. The degree bound is proved from positive
integer divisibility and the literal antichain {4,6}.

Matrices here are doubled. The last theorem explicitly transfers positivity
to every matrix C with twice C equal to the displayed literal matrix.
The final all_chain theorems cover repeated indices and arbitrary ordering;
coefficient aggregation and the representative construction are proved here.
-/

set_option maxRecDepth 1000000
set_option maxHeartbeats 10000000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

namespace DivisibilityChain49
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast

def sumOn {A : Type u} {R : Type v} [Add R] [OfNat R 0] :
    List A → (A → R) → R
  | [], _ => 0
  | a :: xs, f => f a + sumOn xs f

def total {R : Type u} [Add R] [OfNat R 0] {n : Nat}
    (f : Fin n → R) : R := sumOn (List.finRange n) f

def doubleTotal {R : Type u} [Add R] [OfNat R 0] {n : Nat}
    (f : Fin n → Fin n → R) : R := total (fun i => total (f i))

section Sums
variable {R : Type u} [CommRing R]

theorem sumOn_congr {A : Type v} (xs : List A) (f g : A → R)
    (h : ∀ a, f a = g a) : sumOn xs f = sumOn xs g := by
  exact congrArg (sumOn xs) (funext h)

theorem sumOn_zero {A : Type v} (xs : List A) :
    sumOn xs (fun _ => (0 : R)) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumOn, ih, Semiring.add_zero]

theorem sumOn_add {A : Type v} (xs : List A) (f g : A → R) :
    sumOn xs (fun a => f a + g a) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp only [sumOn, Semiring.add_zero]
  | cons a xs ih =>
    simp only [sumOn, ih]
    grind

theorem sumOn_mul {A : Type v} (xs : List A) (f : A → R) (r : R) :
    sumOn xs (fun a => r * f a) = r * sumOn xs f := by
  induction xs with
  | nil => simp only [sumOn, Semiring.mul_zero]
  | cons a xs ih => simp only [sumOn, ih, Semiring.left_distrib]

theorem sumOn_swap {A : Type v} {B : Type w} (xs : List A) (ys : List B)
    (f : A → B → R) :
    sumOn xs (fun i => sumOn ys (f i)) =
      sumOn ys (fun j => sumOn xs (fun i => f i j)) := by
  induction xs with
  | nil => simp only [sumOn, sumOn_zero]
  | cons a xs ih => simp only [sumOn, sumOn_add, ih]

theorem sumOn_single {A : Type v} [DecidableEq A] (xs : List A)
    (j : A) (a : R) : xs.Nodup →
    sumOn xs (fun i => if i = j then a else 0) =
      if j ∈ xs then a else 0 := by
  induction xs with
  | nil => intro _; simp [sumOn]
  | cons k ks ih =>
    intro hnd
    have hk : k ∉ ks := (List.nodup_cons.mp hnd).1
    have hks : ks.Nodup := (List.nodup_cons.mp hnd).2
    by_cases hj : k = j
    · subst k
      simp [sumOn, ih hks, hk, Semiring.add_zero]
    · simp [sumOn, ih hks, hj, Ne.symm hj, AddCommMonoid.zero_add]

theorem total_congr {n : Nat} (f g : Fin n → R)
    (h : ∀ i, f i = g i) : total f = total g :=
  sumOn_congr _ _ _ h

theorem total_add {n : Nat} (f g : Fin n → R) :
    total (fun i => f i + g i) = total f + total g :=
  sumOn_add _ _ _

theorem total_zero {n : Nat} : total (fun _ : Fin n => (0 : R)) = 0 :=
  sumOn_zero _

theorem total_mul {n : Nat} (f : Fin n → R) (r : R) :
    total (fun i => r * f i) = r * total f :=
  sumOn_mul _ _ _

theorem total_single {n : Nat} (j : Fin n) (a : R) :
    total (fun i => if i = j then a else 0) = a := by
  unfold total
  simpa only [List.mem_finRange, ite_true] using
    sumOn_single (List.finRange n) j a (List.nodup_finRange n)

theorem doubleTotal_congr {n : Nat} (f g : Fin n → Fin n → R)
    (h : ∀ i j, f i j = g i j) : doubleTotal f = doubleTotal g := by
  apply total_congr
  intro i
  exact total_congr _ _ (h i)

theorem doubleTotal_add {n : Nat} (f g : Fin n → Fin n → R) :
    doubleTotal (fun i j => f i j + g i j) =
      doubleTotal f + doubleTotal g := by
  simp only [doubleTotal, total_add]

theorem doubleTotal_mul {n : Nat} (f : Fin n → Fin n → R) (r : R) :
    doubleTotal (fun i j => r * f i j) = r * doubleTotal f := by
  simp only [doubleTotal, total_mul]

theorem doubleTotal_swap {n : Nat} (f : Fin n → Fin n → R) :
    doubleTotal f = doubleTotal (fun i j => f j i) :=
  sumOn_swap _ _ _

end Sums

section OrderedSums
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem sumOn_nonneg {A : Type v} (xs : List A) (f : A → R)
    (h : ∀ a, (0 : R) ≤ f a) : (0 : R) ≤ sumOn xs f := by
  induction xs with
  | nil => exact Std.le_refl _
  | cons a xs ih =>
    simpa only [sumOn, Semiring.add_zero] using OrderedAdd.add_le_add (h a) ih

theorem sumOn_le {A : Type v} (xs : List A) (f g : A → R)
    (h : ∀ a, f a ≤ g a) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => exact Std.le_refl _
  | cons a xs ih => exact OrderedAdd.add_le_add (h a) ih

theorem total_nonneg {n : Nat} (f : Fin n → R) (h : ∀ i, 0 ≤ f i) :
    (0 : R) ≤ total f := sumOn_nonneg _ _ h

theorem total_le {n : Nat} (f g : Fin n → R) (h : ∀ i, f i ≤ g i) :
    total f ≤ total g := sumOn_le _ _ _ h

theorem doubleTotal_nonneg {n : Nat} (f : Fin n → Fin n → R)
    (h : ∀ i j, 0 ≤ f i j) : (0 : R) ≤ doubleTotal f :=
  total_nonneg _ (fun i => total_nonneg _ (h i))

theorem square_nonneg (a : R) : (0 : R) ≤ a * a := by
  simpa only [Semiring.pow_two] using (OrderedRing.sq_nonneg (a := a))

theorem total_partial_single {n : Nat} (p : Fin n → Prop) [DecidablePred p]
    (hu : ∀ i j, p i → p j → i = j) (a : R) (ha : 0 ≤ a) :
    total (fun i => if p i then a else 0) ≤ a := by
  classical
  by_cases hex : ∃ j, p j
  · obtain ⟨j, hj⟩ := hex
    have hc : ∀ i, (if p i then a else 0) =
        (if i = j then a else 0) := by
      intro i
      have hp : p i ↔ i = j := by
        constructor
        · intro hi; exact hu i j hi hj
        · intro hi; subst i; exact hj
      simp only [hp]
    rw [total_congr _ _ hc, total_single]
    exact Std.le_refl _
  · have hc : ∀ i, (if p i then a else 0) = (0 : R) := by
      intro i
      have hi : ¬ p i := fun h => hex ⟨i, h⟩
      simp only [ite_eq_right hi]
    rw [total_congr _ _ hc, total_zero]
    exact ha

def squareTotal {n : Nat} (x : Fin n → R) : R :=
  total (fun i => x i * x i)

def edgeTotal {n : Nat} (E : Fin n → Fin n → Prop) [DecidableRel E]
    (f : Fin n → Fin n → R) : R :=
  doubleTotal (fun i j => if E i j then f i j else 0)

def partialMatrix {n : Nat} (E : Fin n → Fin n → Prop) [DecidableRel E]
    (i j : Fin n) : R :=
  (if i = j then 2 else 0) +
  (if E i j then 1 else 0) + (if E j i then 1 else 0)

def quadratic {n : Nat} (M : Fin n → Fin n → R) (x : Fin n → R) : R :=
  doubleTotal (fun i j => x i * x j * M i j)

theorem partialMatrix_quadratic {n : Nat}
    (E : Fin n → Fin n → Prop) [DecidableRel E] (x : Fin n → R) :
    quadratic (partialMatrix E) x =
      (squareTotal x + squareTotal x) +
        (edgeTotal E (fun i j => x i * x j) +
         edgeTotal E (fun i j => x i * x j)) := by
  have hc : ∀ i j, x i * x j * partialMatrix E i j =
      ((if i = j then x i * x i + x i * x i else 0) +
       (if E i j then x i * x j else 0)) +
       (if E j i then x i * x j else 0) := by
    intro i j
    by_cases h : i = j
    · subst j
      by_cases he : E i i <;>
        simp only [partialMatrix, ite_eq_left (rfl : i = i), he, ite_true, ite_false] <;> grind
    · by_cases he : E i j <;> by_cases he' : E j i <;>
        simp only [partialMatrix, h, he, he', ite_false, ite_true] <;> grind
  have hdiag :
      doubleTotal (fun i j => if i = j then x i * x i + x i * x i else 0) =
        squareTotal x + squareTotal x := by
    unfold doubleTotal
    have hi : ∀ i, total (fun j => if i = j then x i * x i + x i * x i else 0) =
        x i * x i + x i * x i := by
      intro i
      simpa only [eq_comm] using total_single i (x i * x i + x i * x i)
    rw [total_congr _ _ hi, total_add] <;> rfl
  have htranspose :
      doubleTotal (fun i j => if E j i then x i * x j else 0) =
        edgeTotal E (fun i j => x i * x j) := by
    rw [doubleTotal_swap]
    apply doubleTotal_congr
    intro i j
    simp only [CommSemiring.mul_comm]
  unfold quadratic
  rw [doubleTotal_congr _ _ hc, doubleTotal_add, doubleTotal_add, hdiag, htranspose]
  change ((squareTotal x + squareTotal x) +
      edgeTotal E (fun i j => x i * x j)) +
      edgeTotal E (fun i j => x i * x j) = _
  exact Semiring.add_assoc _ _ _

/-- A partial permutation and its transpose have operator lower bound -2. -/
theorem partialMatrix_psd {n : Nat}
    (E : Fin n → Fin n → Prop) [DecidableRel E]
    (hrow : ∀ i j k, E i j → E i k → j = k)
    (hcol : ∀ i j k, E i k → E j k → i = j)
    (x : Fin n → R) : (0 : R) ≤ quadratic (partialMatrix E) x := by
  let L : R := edgeTotal E (fun i _ => x i * x i)
  let T : R := edgeTotal E (fun _ j => x j * x j)
  let B : R := edgeTotal E (fun i j => x i * x j)
  let S : R := squareTotal x
  have hL : L ≤ S := by
    apply total_le
    intro i
    exact total_partial_single (E i) (hrow i) (x i * x i) (square_nonneg _)
  have hT : T ≤ S := by
    change doubleTotal (fun i j => if E i j then x j * x j else 0) ≤ S
    rw [doubleTotal_swap]
    apply total_le
    intro j
    exact total_partial_single (fun i => E i j)
      (fun i k hi hk => hcol i k j hi hk) (x j * x j) (square_nonneg _)
  have hsquare : (0 : R) ≤
      edgeTotal E (fun i j => (x i + x j) * (x i + x j)) := by
    apply doubleTotal_nonneg
    intro i j
    by_cases h : E i j
    · simpa only [ite_eq_left h] using square_nonneg (x i + x j)
    · simpa only [ite_eq_right h] using (Std.le_refl (0 : R))
  have hexpand :
      edgeTotal E (fun i j => (x i + x j) * (x i + x j)) =
        (L + T) + (B + B) := by
    have hc : ∀ i j,
        (if E i j then (x i + x j) * (x i + x j) else 0) =
        ((if E i j then x i * x i else 0) +
         (if E i j then x j * x j else 0)) +
        ((if E i j then x i * x j else 0) +
         (if E i j then x i * x j else 0)) := by
      intro i j
      by_cases h : E i j <;> simp only [h, ite_true, ite_false] <;> grind
    unfold edgeTotal
    rw [doubleTotal_congr _ _ hc]
    simp only [doubleTotal_add] <;> rfl
  rw [hexpand] at hsquare
  have hbound : (L + T) + (B + B) ≤ (S + S) + (B + B) :=
    OrderedAdd.add_le_left (OrderedAdd.add_le_add hL hT) (B + B)
  rw [partialMatrix_quadratic]
  exact Std.IsPreorder.le_trans _ _ _ hsquare hbound

theorem quadratic_twice {n : Nat} (M : Fin n → Fin n → R) (x : Fin n → R) :
    quadratic (fun i j => (2 : R) * M i j) x =
      (2 : R) * quadratic M x := by
  unfold quadratic
  have hc : ∀ i j, x i * x j * ((2 : R) * M i j) =
      (2 : R) * (x i * x j * M i j) := by
    intro i j
    grind
  rw [doubleTotal_congr _ _ hc, doubleTotal_mul]

theorem nonneg_of_twice_nonneg (a : R) (h : (0 : R) ≤ (2 : R) * a) :
    (0 : R) ≤ a := by
  have htwo : (2 : R) = 1 + 1 := Semiring.ofNat_succ 1
  rw [htwo, Semiring.right_distrib, Semiring.one_mul] at h
  rcases LinearOrder.trichotomy 0 a with ha | ha | ha
  · exact Preorder.le_of_lt ha
  · rw [← ha]; exact Std.le_refl _
  · have hh : a + a < (0 : R) := by
      simpa only [Semiring.add_zero] using OrderedAdd.add_lt_add ha ha
    exact False.elim (Preorder.not_ge_of_lt hh h)

end OrderedSums

def StrictChain {n : Nat} (xs : Fin n → Nat) : Prop :=
  (∀ i, 0 < xs i) ∧
  (∀ i j, i.val < j.val → xs i ∣ xs j ∧ xs i < xs j)

def edge {n : Nat} (xs : Fin n → Nat) (i j : Fin n) : Prop :=
  i.val < j.val ∧ (xs j = 4 * xs i ∨ xs j = 6 * xs i)

instance {n : Nat} (xs : Fin n → Nat) (i j : Fin n) :
    Decidable (edge xs i j) :=
  inferInstanceAs (Decidable
    (i.val < j.val ∧ (xs j = 4 * xs i ∨ xs j = 6 * xs i)))

theorem chain_injective {n : Nat} (xs : Fin n → Nat) (h : StrictChain xs)
    (i j : Fin n) (he : xs i = xs j) : i = j := by
  apply Fin.ext
  by_cases hij : i.val < j.val
  · have hc := (h.2 i j hij).2; omega
  · by_cases hji : j.val < i.val
    · have hc := (h.2 j i hji).2; omega
    · omega

theorem chain_divides {n : Nat} (xs : Fin n → Nat) (h : StrictChain xs)
    (i j : Fin n) (hij : i.val ≤ j.val) : xs i ∣ xs j := by
  by_cases he : i.val = j.val
  · have hi : i = j := Fin.ext he
    subst j
    exact Nat.dvd_refl _
  · exact (h.2 i j (by omega)).1

theorem upper_antichain {a b c : Nat} (ha : 0 < a)
    (hb : b = 4 * a ∨ b = 6 * a)
    (hc : c = 4 * a ∨ c = 6 * a) (hd : b ∣ c) : b = c := by
  rcases hb with hb | hb <;> rcases hc with hc | hc
  · omega
  · rw [hb, hc] at hd
    exact False.elim ((by decide : ¬ (4 ∣ 6))
      (Nat.dvd_of_mul_dvd_mul_right ha hd))
  · rw [hb, hc] at hd
    exact False.elim ((by decide : ¬ (6 ∣ 4))
      (Nat.dvd_of_mul_dvd_mul_right ha hd))
  · omega

theorem lower_antichain {a b c : Nat} (ha : 0 < a) (hd : a ∣ b)
    (hc : c = 4 * a ∨ c = 6 * a)
    (hc' : c = 4 * b ∨ c = 6 * b) : a = b := by
  rcases hc with hc | hc <;> rcases hc' with hc' | hc'
  · omega
  · obtain ⟨t, ht⟩ := hd
    have hm : 4 * a = (6 * t) * a := by
      rw [← hc, hc', ht, Nat.mul_comm a t, Nat.mul_assoc]
    have hn := Nat.mul_right_cancel ha hm
    omega
  · obtain ⟨t, ht⟩ := hd
    have hm : 6 * a = (4 * t) * a := by
      rw [← hc, hc', ht, Nat.mul_comm a t, Nat.mul_assoc]
    have hn := Nat.mul_right_cancel ha hm
    omega
  · omega

theorem edge_row_unique {n : Nat} (xs : Fin n → Nat) (h : StrictChain xs) :
    ∀ i j k, edge xs i j → edge xs i k → j = k := by
  intro i j k hj hk
  by_cases hjk : j.val ≤ k.val
  · exact chain_injective xs h j k
      (upper_antichain (h.1 i) hj.2 hk.2 (chain_divides xs h j k hjk))
  · exact (chain_injective xs h k j
      (upper_antichain (h.1 i) hk.2 hj.2
        (chain_divides xs h k j (by omega)))).symm

theorem edge_col_unique {n : Nat} (xs : Fin n → Nat) (h : StrictChain xs) :
    ∀ i j k, edge xs i k → edge xs j k → i = j := by
  intro i j k hi hj
  by_cases hij : i.val ≤ j.val
  · exact chain_injective xs h i j
      (lower_antichain (h.1 i) (chain_divides xs h i j hij) hi.2 hj.2)
  · exact (chain_injective xs h j i
      (lower_antichain (h.1 j) (chain_divides xs h j i (by omega)) hj.2 hi.2)).symm

section LiteralMatrix
variable {R : Type u} [CommRing R]

def twiceValue (q : Nat) : R :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def literalMatrix {n : Nat} (xs : Fin n → Nat) (i j : Fin n) : R :=
  twiceValue (max (xs i) (xs j) / min (xs i) (xs j))

theorem quotient_support {a b : Nat} (ha : 0 < a) (hd : a ∣ b) :
    (b / a = 4 ∨ b / a = 6) ↔ (b = 4 * a ∨ b = 6 * a) := by
  have hm := Nat.div_mul_cancel hd
  constructor
  · intro h
    rcases h with h | h
    · left; rw [h] at hm; exact hm.symm
    · right; rw [h] at hm; exact hm.symm
  · intro h
    rcases h with h | h
    · left; exact Nat.div_eq_of_eq_mul_left ha h
    · right; exact Nat.div_eq_of_eq_mul_left ha h

theorem literal_forward {n : Nat} (xs : Fin n → Nat) (h : StrictChain xs)
    (i j : Fin n) (hij : i.val < j.val) :
    literalMatrix (R := R) xs i j = if edge xs i j then 1 else 0 := by
  have hd := (h.2 i j hij).1
  have hlt := (h.2 i j hij).2
  have hle : xs i ≤ xs j := by omega
  have hq : xs j / xs i ≠ 1 := by
    intro he
    have hm := Nat.div_mul_cancel hd
    rw [he, Nat.one_mul] at hm
    omega
  simp only [literalMatrix, Nat.min_eq_left hle, Nat.max_eq_right hle,
    twiceValue, ite_eq_right hq, quotient_support (h.1 i) hd,
    edge, hij, true_and]

theorem literal_symmetric {n : Nat} (xs : Fin n → Nat) (i j : Fin n) :
    literalMatrix (R := R) xs i j = literalMatrix xs j i := by
  simp only [literalMatrix, Nat.min_comm, Nat.max_comm]

theorem literal_as_partial {n : Nat} (xs : Fin n → Nat) (h : StrictChain xs) :
    literalMatrix (R := R) xs = partialMatrix (R := R) (edge xs) := by
  funext i j
  by_cases he : i = j
  · subst j
    have hd := Nat.div_self (h.1 i)
    simp [literalMatrix, twiceValue, partialMatrix, edge, hd, Semiring.add_zero]
  · by_cases hij : i.val < j.val
    · rw [literal_forward xs h i j hij]
      have hrev : ¬ edge xs j i := by intro hr; have := hr.1; omega
      simp only [partialMatrix, ite_eq_right he, ite_eq_right hrev,
        AddCommMonoid.zero_add, Semiring.add_zero]
    · have hji : j.val < i.val := by
        have hne : i.val ≠ j.val := fun hv => he (Fin.ext hv)
        omega
      rw [literal_symmetric xs i j, literal_forward xs h j i hji]
      have hrev : ¬ edge xs i j := by intro hr; exact hij hr.1
      simp only [partialMatrix, ite_eq_right he, ite_eq_right hrev,
        Semiring.add_zero, AddCommMonoid.zero_add]

end LiteralMatrix

section Conclusions
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

/-- Every length, actual positive integer strict divisibility chain, and
every ring-valued coefficient vector. This is the literal doubled matrix. -/
theorem strict_chain_twice_psd {n : Nat} (xs : Fin n → Nat)
    (h : StrictChain xs) (x : Fin n → R) :
    (0 : R) ≤ quadratic (literalMatrix xs) x := by
  rw [literal_as_partial xs h]
  exact partialMatrix_psd (edge xs) (edge_row_unique xs h) (edge_col_unique xs h) x

/-- Any matrix having the actual undoubled c-values is positive semidefinite,
without a rational-entry or integer-test-vector restriction. -/
theorem strict_chain_covariance_psd {n : Nat} (xs : Fin n → Nat)
    (h : StrictChain xs) (C : Fin n → Fin n → R)
    (hC : ∀ i j, (2 : R) * C i j = literalMatrix xs i j)
    (x : Fin n → R) : (0 : R) ≤ quadratic C x := by
  apply nonneg_of_twice_nonneg
  rw [← quadratic_twice]
  have hm : (fun i j => (2 : R) * C i j) = literalMatrix xs :=
    funext (fun i => funext (hC i))
  rw [hm]
  exact strict_chain_twice_psd xs h x

end Conclusions
/-! ## Repetitions and arbitrary ordering

The following addition removes the strictness hypothesis. The finite list
may repeat integer values or present them in any order. Coefficients are
aggregated over equal-value fibers by a proved quadratic pullback identity.
-/

section Pushforward
variable {R : Type u} [CommRing R]

def pushforward {n : Nat} (f : Fin n → Fin n) (x : Fin n → R)
    (j : Fin n) : R := total (fun i => if f i = j then x i else 0)

theorem total_pushforward {n : Nat} (f : Fin n → Fin n) (x g : Fin n → R) :
    total (fun i => x i * g (f i)) =
      total (fun j => pushforward f x j * g j) := by
  have hi : ∀ i, total (fun j => if f i = j then x i * g j else 0) =
      x i * g (f i) := by
    intro i
    have hc : ∀ j, (if f i = j then x i * g j else 0) =
        (if j = f i then x i * g (f i) else 0) := by
      intro j
      by_cases h : j = f i
      · subst j; simp
      · have h' : f i ≠ j := Ne.symm h
        simp only [ite_eq_right h, ite_eq_right h']
    rw [total_congr _ _ hc, total_single]
  calc
    total (fun i => x i * g (f i)) =
        doubleTotal (fun i j => if f i = j then x i * g j else 0) :=
      (total_congr _ _ hi).symm
    _ = doubleTotal (fun j i => if f i = j then x i * g j else 0) :=
      doubleTotal_swap _
    _ = total (fun j => pushforward f x j * g j) := by
      apply total_congr
      intro j
      have hc : ∀ i, (if f i = j then x i * g j else 0) =
          g j * (if f i = j then x i else 0) := by
        intro i
        by_cases h : f i = j <;>
          simp only [h, ite_true, ite_false, Semiring.mul_zero] <;> grind
      rw [total_congr _ _ hc, total_mul]
      exact CommSemiring.mul_comm _ _

theorem quadratic_nested {n : Nat} (M : Fin n → Fin n → R) (x : Fin n → R) :
    quadratic M x =
      total (fun i => x i * total (fun j => x j * M i j)) := by
  unfold quadratic doubleTotal
  apply total_congr
  intro i
  have hc : ∀ j, x i * x j * M i j = x i * (x j * M i j) :=
    fun j => Semiring.mul_assoc _ _ _
  rw [total_congr _ _ hc, total_mul]

theorem quadratic_pullback {n : Nat} (M : Fin n → Fin n → R)
    (f : Fin n → Fin n) (x : Fin n → R) :
    quadratic (fun i j => M (f i) (f j)) x =
      quadratic M (pushforward f x) := by
  rw [quadratic_nested, quadratic_nested]
  have hc : ∀ i, x i * total (fun j => x j * M (f i) (f j)) =
      x i * total (fun k => pushforward f x k * M (f i) k) := by
    intro i
    exact congrArg (fun z : R => x i * z)
      (total_pushforward f x (fun k => M (f i) k))
  rw [total_congr _ _ hc]
  exact total_pushforward f x
    (fun k => total (fun l => pushforward f x l * M k l))

end Pushforward

/-- Pairwise comparability is invariant under reordering and permits repeats. -/
def ComparableChain {n : Nat} (xs : Fin n → Nat) : Prop :=
  (∀ i, 0 < xs i) ∧ (∀ i j, xs i ∣ xs j ∨ xs j ∣ xs i)

noncomputable def representative {n : Nat} (xs : Fin n → Nat) (i : Fin n) : Fin n :=
  Classical.choose (show ∃ j, xs j = xs i from ⟨i, rfl⟩)

theorem representative_value {n : Nat} (xs : Fin n → Nat) (i : Fin n) :
    xs (representative xs i) = xs i :=
  Classical.choose_spec (show ∃ j, xs j = xs i from ⟨i, rfl⟩)

theorem representative_eq {n : Nat} (xs : Fin n → Nat) (i j : Fin n)
    (h : xs i = xs j) : representative xs i = representative xs j := by
  simp only [representative, h]

theorem representative_fixed {n : Nat} (xs : Fin n → Nat) (i : Fin n) :
    representative xs (representative xs i) = representative xs i :=
  representative_eq xs (representative xs i) i (representative_value xs i)

theorem fixed_injective {n : Nat} (xs : Fin n → Nat) (i j : Fin n)
    (hi : representative xs i = i) (hj : representative xs j = j)
    (h : xs i = xs j) : i = j := by
  calc
    i = representative xs i := hi.symm
    _ = representative xs j := representative_eq xs i j h
    _ = j := hj

def representativeEdge {n : Nat} (xs : Fin n → Nat) (i j : Fin n) : Prop :=
  representative xs i = i ∧ representative xs j = j ∧
  xs i < xs j ∧ (xs j = 4 * xs i ∨ xs j = 6 * xs i)

noncomputable instance {n : Nat} (xs : Fin n → Nat) (i j : Fin n) :
    Decidable (representativeEdge xs i j) := Classical.propDecidable _

theorem representative_edge_row_unique {n : Nat}
    (xs : Fin n → Nat) (h : ComparableChain xs) :
    ∀ i j k, representativeEdge xs i j → representativeEdge xs i k → j = k := by
  intro i j k hj hk
  apply fixed_injective xs j k hj.2.1 hk.2.1
  rcases h.2 j k with hd | hd
  · exact upper_antichain (h.1 i) hj.2.2.2 hk.2.2.2 hd
  · exact (upper_antichain (h.1 i) hk.2.2.2 hj.2.2.2 hd).symm

theorem representative_edge_col_unique {n : Nat}
    (xs : Fin n → Nat) (h : ComparableChain xs) :
    ∀ i j k, representativeEdge xs i k → representativeEdge xs j k → i = j := by
  intro i j k hi hj
  apply fixed_injective xs i j hi.1 hj.1
  rcases h.2 i j with hd | hd
  · exact lower_antichain (h.1 i) hd hi.2.2.2 hj.2.2.2
  · exact (lower_antichain (h.1 j) hd hj.2.2.2 hi.2.2.2).symm

section RepresentativeMatrix
variable {R : Type u} [CommRing R]

theorem literal_values_forward {n : Nat} (xs : Fin n → Nat)
    (i j : Fin n) (hi : 0 < xs i) (hd : xs i ∣ xs j) (hlt : xs i < xs j) :
    literalMatrix (R := R) xs i j =
      if xs j = 4 * xs i ∨ xs j = 6 * xs i then 1 else 0 := by
  have hle : xs i ≤ xs j := by omega
  have hq : xs j / xs i ≠ 1 := by
    intro he
    have hm := Nat.div_mul_cancel hd
    rw [he, Nat.one_mul] at hm
    omega
  simp only [literalMatrix, Nat.min_eq_left hle, Nat.max_eq_right hle,
    twiceValue, ite_eq_right hq, quotient_support hi hd]

theorem comparable_divides_forward {n : Nat} (xs : Fin n → Nat)
    (h : ComparableChain xs) (i j : Fin n) (hlt : xs i < xs j) :
    xs i ∣ xs j := by
  rcases h.2 i j with hd | hd
  · exact hd
  · have hh := Nat.le_of_dvd (h.1 i) hd
    omega

theorem literal_at_fixed {n : Nat} (xs : Fin n → Nat) (h : ComparableChain xs)
    (i j : Fin n) (hi : representative xs i = i) (hj : representative xs j = j) :
    literalMatrix (R := R) xs i j =
      partialMatrix (R := R) (representativeEdge xs) i j := by
  by_cases he : i = j
  · subst j
    have hd := Nat.div_self (h.1 i)
    simp [literalMatrix, twiceValue, partialMatrix, representativeEdge,
      hi, hd, Semiring.add_zero]
  · have hv : xs i ≠ xs j := fun hh => he (fixed_injective xs i j hi hj hh)
    by_cases hlt : xs i < xs j
    · have hrev : ¬ xs j < xs i := by omega
      rw [literal_values_forward xs i j (h.1 i)
        (comparable_divides_forward xs h i j hlt) hlt]
      simp [partialMatrix, representativeEdge, hi, hj, hlt, hrev, he,
        true_and, false_and, ite_true, ite_false,
        AddCommMonoid.zero_add, Semiring.add_zero]
    · have hgt : xs j < xs i := by omega
      rw [literal_symmetric xs i j,
        literal_values_forward xs j i (h.1 j)
          (comparable_divides_forward xs h j i hgt) hgt]
      simp [partialMatrix, representativeEdge, hi, hj, hlt, hgt, he,
        true_and, false_and, ite_true, ite_false,
        AddCommMonoid.zero_add, Semiring.add_zero]

theorem literal_representative_pullback {n : Nat}
    (xs : Fin n → Nat) (h : ComparableChain xs) :
    literalMatrix (R := R) xs =
      (fun i j => partialMatrix (R := R) (representativeEdge xs)
        (representative xs i) (representative xs j)) := by
  funext i j
  calc
    literalMatrix xs i j =
        literalMatrix xs (representative xs i) (representative xs j) := by
      simp only [literalMatrix, representative_value]
    _ = partialMatrix (representativeEdge xs)
        (representative xs i) (representative xs j) :=
      literal_at_fixed xs h _ _ (representative_fixed xs i) (representative_fixed xs j)

end RepresentativeMatrix

section AllChains
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

/-- Every finite positive divisibility chain, including repeated values and
arbitrary ordering, is PSD for all ring-valued test vectors. -/
theorem all_chain_twice_psd {n : Nat} (xs : Fin n → Nat)
    (h : ComparableChain xs) (x : Fin n → R) :
    (0 : R) ≤ quadratic (literalMatrix xs) x := by
  rw [literal_representative_pullback xs h, quadratic_pullback]
  exact partialMatrix_psd (representativeEdge xs)
    (representative_edge_row_unique xs h) (representative_edge_col_unique xs h)
    (pushforward (representative xs) x)

/-- The actual undoubled covariance matrix is PSD, with repetitions included. -/
theorem all_chain_covariance_psd {n : Nat} (xs : Fin n → Nat)
    (h : ComparableChain xs) (C : Fin n → Fin n → R)
    (hC : ∀ i j, (2 : R) * C i j = literalMatrix xs i j)
    (x : Fin n → R) : (0 : R) ≤ quadratic C x := by
  apply nonneg_of_twice_nonneg
  rw [← quadratic_twice]
  have hm : (fun i j => (2 : R) * C i j) = literalMatrix xs :=
    funext (fun i => funext (hC i))
  rw [hm]
  exact all_chain_twice_psd xs h x

/-- The familiar ordered-chain input form also allows equal consecutive values. -/
theorem ordered_chain_covariance_psd {n : Nat} (xs : Fin n → Nat)
    (hp : ∀ i, 0 < xs i)
    (hd : ∀ i j, i.val ≤ j.val → xs i ∣ xs j)
    (C : Fin n → Fin n → R)
    (hC : ∀ i j, (2 : R) * C i j = literalMatrix xs i j)
    (x : Fin n → R) : (0 : R) ≤ quadratic C x := by
  apply all_chain_covariance_psd xs ⟨hp, ?_⟩ C hC x
  intro i j
  by_cases hij : i.val ≤ j.val
  · exact Or.inl (hd i j hij)
  · exact Or.inr (hd j i (by omega))

end AllChains

end DivisibilityChain49


/-!
## Combined normalized counterexample

This section joins the two preceding modules without weakening the problem:
c(1)=1 and c(4)=c(6)=1/2; every finite positive integer divisibility chain,
including repetitions and arbitrary ordering, is PSD for arbitrary R-valued
test vectors; no global PSD kernel on the positive integers realizes c.

The final theorem is uniform in every linearly ordered field R. In particular
it applies to the real numbers; no rational-entry or integer-vector
restriction is imposed on the asserted global PSD kernel. The primary
integer-vector obstruction is connected to that full PSD predicate by an
explicit proved finite-sum/cast identity. Index zero is irrelevant: symmetry
and covariance rules are required only on positive indices, and a proved
zero-extension supplies the all-Nat kernel needed by the obstruction module.
-/

namespace CovarianceCounterexample49
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast

section Algebra
variable {R : Type u} [CommRing R]

def normalizedValue (half : R) (q : Nat) : R :=
  if q = 1 then 1 else if q = 4 ∨ q = 6 then half else 0

theorem twice_normalized (half : R) (hh : (2 : R) * half = 1) (q : Nat) :
    (2 : R) * normalizedValue half q = DivisibilityChain49.twiceValue q := by
  by_cases h1 : q = 1
  · simp [normalizedValue, DivisibilityChain49.twiceValue, h1, Semiring.mul_one]
  · by_cases h46 : q = 4 ∨ q = 6
    · simp [normalizedValue, DivisibilityChain49.twiceValue, h1, h46, hh]
    · simp [normalizedValue, DivisibilityChain49.twiceValue, h1, h46, Semiring.mul_zero]

theorem twice_value_cast (q : Nat) :
    DivisibilityChain49.twiceValue (R := R) q =
      ((CovarianceObstruction49.twiceTwo q : Int) : R) := by
  by_cases h1 : q = 1
  · simp only [DivisibilityChain49.twiceValue, CovarianceObstruction49.twiceTwo,
      ite_eq_left h1]
    exact (Ring.intCast_ofNat (α := R) 2).symm
  · by_cases h46 : q = 4 ∨ q = 6
    · simp only [DivisibilityChain49.twiceValue, CovarianceObstruction49.twiceTwo,
        ite_eq_right h1, ite_eq_left h46]
      exact (Ring.intCast_one (α := R)).symm
    · simp only [DivisibilityChain49.twiceValue, CovarianceObstruction49.twiceTwo,
        ite_eq_right h1, ite_eq_right h46]
      exact (Ring.intCast_zero (α := R)).symm

theorem list_sum_bridge {A : Type v} (xs : List A) (f : A → R) :
    CovarianceObstruction49.sumList (xs.map f) = DivisibilityChain49.sumOn xs f := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, CovarianceObstruction49.sumList, DivisibilityChain49.sumOn, ih]

theorem total_bridge {n : Nat} (f : Fin n → R) :
    CovarianceObstruction49.total f = DivisibilityChain49.total f := by
  unfold CovarianceObstruction49.total DivisibilityChain49.total
  exact list_sum_bridge _ f

theorem quadratic_integer_bridge {n : Nat} (M : Fin n → Fin n → R)
    (v : Fin n → Int) :
    CovarianceObstruction49.quadratic M v =
      DivisibilityChain49.quadratic M (fun i => (v i : R)) := by
  simp only [CovarianceObstruction49.quadratic, CovarianceObstruction49.pairing,
    DivisibilityChain49.quadratic, DivisibilityChain49.doubleTotal,
    total_bridge, Ring.intCast_mul]

def zeroExtend (K : Nat → Nat → R) (m n : Nat) : R :=
  if 0 < m ∧ 0 < n then K m n else 0

theorem zeroExtend_eq (K : Nat → Nat → R) (m n : Nat) (hm : 0 < m) (hn : 0 < n) :
    zeroExtend K m n = K m n := by
  simp [zeroExtend, hm, hn]

theorem zeroExtend_symmetric (K : Nat → Nat → R)
    (hs : ∀ m n, 0 < m → 0 < n → K m n = K n m) :
    ∀ m n, zeroExtend K m n = zeroExtend K n m := by
  intro m n
  by_cases hm : 0 < m <;> by_cases hn : 0 < n
  · rw [zeroExtend_eq K m n hm hn, zeroExtend_eq K n m hn hm]
    exact hs m n hm hn
  · simp [zeroExtend, hm, hn]
  · simp [zeroExtend, hm, hn]
  · simp [zeroExtend, hm, hn]

end Algebra

section Order
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

/-- Every finite positive chain, allowing repetitions and any ordering,
has a nonnegative quadratic form for every vector over R. -/
def ChainPositive (c : Nat → R) : Prop :=
  ∀ (n : Nat) (xs : Fin n → Nat), DivisibilityChain49.ComparableChain xs →
    ∀ x : Fin n → R, 0 ≤ DivisibilityChain49.quadratic
      (fun i j => c (max (xs i) (xs j) / min (xs i) (xs j))) x

/-- Full PSD on the positive integer domain, with arbitrary R-valued vectors. -/
def PositiveKernel (K : Nat → Nat → R) : Prop :=
  ∀ (n : Nat) (xs : Fin n → Nat), (∀ i, 0 < xs i) →
    ∀ x : Fin n → R, 0 ≤ DivisibilityChain49.quadratic
      (fun i j => K (xs i) (xs j)) x

/-- The actual algebraic covariance-extension question on positive integers. -/
def HasPSDExtension (c : Nat → R) : Prop :=
  ∃ K : Nat → Nat → R,
    (∀ m n, 0 < m → 0 < n → K m n = K n m) ∧
    (∀ m n, 0 < m → 0 < n → m ∣ n → K m n = c (n / m)) ∧
    PositiveKernel K

theorem integer_tests (K : Nat → Nat → R) (h : PositiveKernel K) :
    CovarianceObstruction49.PositiveKernel K := by
  intro n xs hp v
  change (0 : R) ≤ CovarianceObstruction49.quadratic (fun i j => K (xs i) (xs j)) v
  rw [quadratic_integer_bridge]
  exact h n xs hp (fun i => (v i : R))

theorem zeroExtend_positiveKernel (K : Nat → Nat → R) (h : PositiveKernel K) :
    PositiveKernel (zeroExtend K) := by
  intro n xs hp v
  change (0 : R) ≤ DivisibilityChain49.quadratic
    (fun i j => zeroExtend K (xs i) (xs j)) v
  have hm : (fun i j => zeroExtend K (xs i) (xs j)) =
      (fun i j => K (xs i) (xs j)) := by
    funext i j
    exact zeroExtend_eq K (xs i) (xs j) (hp i) (hp j)
  rw [hm]
  exact h n xs hp v

theorem normalized_chain_positive (half : R) (hh : (2 : R) * half = 1) :
    ChainPositive (normalizedValue half) := by
  intro n xs h x
  exact DivisibilityChain49.all_chain_covariance_psd xs h
    (fun i j => normalizedValue half (max (xs i) (xs j) / min (xs i) (xs j)))
    (fun i j => twice_normalized half hh _) x

theorem normalized_no_psd_extension (half : R) (hh : (2 : R) * half = 1) :
    ¬ HasPSDExtension (normalizedValue half) := by
  intro he
  obtain ⟨K, hs, hq, hp⟩ := he
  have hp' : ∀ m n, 0 < m → 0 < n → m ∣ n →
      (2 : R) * zeroExtend K m n =
        ((CovarianceObstruction49.twiceTwo (n / m) : Int) : R) := by
    intro m n hm hn hd
    calc
      (2 : R) * zeroExtend K m n = (2 : R) * normalizedValue half (n / m) := by
        rw [zeroExtend_eq K m n hm hn, hq m n hm hn hd]
      _ = DivisibilityChain49.twiceValue (n / m) := twice_normalized half hh _
      _ = ((CovarianceObstruction49.twiceTwo (n / m) : Int) : R) := twice_value_cast _
  exact (CovarianceObstruction49.two_support_no_positive_kernel
    (zeroExtend K) (zeroExtend_symmetric K hs) hp')
      (integer_tests (zeroExtend K) (zeroExtend_positiveKernel K hp))

theorem chain_positivity_is_not_sufficient (half : R) (hh : (2 : R) * half = 1) :
    ∃ c : Nat → R, c 1 = 1 ∧ ChainPositive c ∧ ¬ HasPSDExtension c := by
  refine ⟨normalizedValue half, ?_, normalized_chain_positive half hh,
    normalized_no_psd_extension half hh⟩
  simp [normalizedValue]

end Order

section OrderedField
variable {R : Type u} [Field R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem two_ne_zero : (2 : R) ≠ 0 := by
  have htwo : (2 : R) = 1 + 1 := Semiring.ofNat_succ 1
  have hp : (0 : R) < 2 := by
    have hh := OrderedAdd.add_lt_add (OrderedRing.zero_lt_one (R := R))
      (OrderedRing.zero_lt_one (R := R))
    simpa only [Semiring.add_zero, ← htwo] using hh
  intro he
  rw [he] at hp
  exact Preorder.lt_irrefl (0 : R) hp

theorem twice_one_half : (2 : R) * (1 / 2 : R) = 1 := by
  rw [Field.div_eq_mul_inv, Semiring.one_mul]
  exact Field.mul_inv_cancel two_ne_zero

/-- Literal normalized counterexample over every linearly ordered field.
This is the complete algebraic statement of the chain-insufficiency question, including
all chain lengths, repetitions, arbitrary test vectors, and positive-domain
global PSD kernels with the prescribed divisibility covariance values. -/
theorem literal_counterexample :
    ∃ c : Nat → R,
      c 1 = 1 ∧ c 4 = (1 / 2 : R) ∧ c 6 = (1 / 2 : R) ∧
      (∀ q, q ≠ 1 → q ≠ 4 → q ≠ 6 → c q = 0) ∧
      ChainPositive c ∧ ¬ HasPSDExtension c := by
  refine ⟨normalizedValue (1 / 2 : R), ?_, ?_, ?_, ?_,
    normalized_chain_positive _ twice_one_half,
    normalized_no_psd_extension _ twice_one_half⟩
  · simp [normalizedValue]
  · simp [normalizedValue]
  · simp [normalizedValue]
  · intro q h1 h4 h6
    simp [normalizedValue, h1, h4, h6]

end OrderedField
end CovarianceCounterexample49
