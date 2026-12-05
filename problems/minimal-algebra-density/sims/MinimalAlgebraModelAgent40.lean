import Std

/-! Independent literal coordinate model for Bahturin--Olshanskii P10.
The operations are arbitrary bilinear products, not assumed unital,
commutative or associative. No finite-dimensional linear algebra or
probability library is imported. The bijection below identifies the
entire sample space with unrestricted structure-constant tables. -/
namespace MinimalAlgebraModelAgent40
open Lean.Grind
open Lean.Grind.Semiring
open Lean.Grind.Field

section Model
variable {K : Type} [Field K]

def Vec (K : Type) (n : Nat) := Fin n → K

def zeroV {n : Nat} : Vec K n := fun _ => 0
def addV {n : Nat} (x y : Vec K n) : Vec K n := fun i => x i + y i
def scaleV {n : Nat} (a : K) (x : Vec K n) : Vec K n := fun i => a * x i

def axis {n : Nat} (i : Fin n) : Vec K n := fun j => if i = j then 1 else 0

structure Product (K : Type) [Field K] (n : Nat) where
  mul : Vec K n → Vec K n → Vec K n
  addLeft : ∀ x y z i, mul (addV x y) z i = mul x z i + mul y z i
  addRight : ∀ x y z i, mul x (addV y z) i = mul x y i + mul x z i
  scaleLeft : ∀ a x y i, mul (scaleV a x) y i = a * mul x y i
  scaleRight : ∀ a x y i, mul x (scaleV a y) i = a * mul x y i

def IsSubalgebra {n : Nat} (P : Product K n) (U : Vec K n → Prop) : Prop :=
  U zeroV ∧ (∀ x y, U x → U y → U (addV x y)) ∧
  (∀ a x, U x → U (scaleV a x)) ∧
  (∀ x y, U x → U y → U (P.mul x y))

def IsMinimal {n : Nat} (P : Product K n) : Prop :=
  ∀ U, IsSubalgebra P U → (∃ x, U x ∧ x ≠ zeroV) → ∀ x, U x

def Line {n : Nat} (x : Vec K n) (y : Vec K n) : Prop := ∃ a, y = scaleV a x

/-- A literal 1-space is a subalgebra iff its square is in the line. -/
theorem line_closed_iff {n : Nat} (P : Product K n) (x : Vec K n) :
    IsSubalgebra P (Line x) ↔ Line x (P.mul x x) := by
  have hx : Line x x := by
    refine ⟨1, ?_⟩
    funext j
    simp [scaleV, one_mul]
  constructor
  · intro h
    exact h.2.2.2 x x hx hx
  · rintro ⟨c, hc⟩
    refine ⟨⟨0, ?_⟩, ?_, ?_, ?_⟩
    · funext i
      simp [zeroV, scaleV, zero_mul]
    · rintro u v ⟨a, rfl⟩ ⟨b, rfl⟩
      refine ⟨a+b, ?_⟩
      funext i
      simp [addV, scaleV, right_distrib]
    · rintro a u ⟨b, rfl⟩
      refine ⟨a*b, ?_⟩
      funext i
      simp [scaleV, mul_assoc]
    · rintro u v ⟨a, rfl⟩ ⟨b, rfl⟩
      refine ⟨a*b*c, ?_⟩
      funext i
      rw [P.scaleLeft, P.scaleRight, hc]
      simp [scaleV, mul_assoc]

/-- With two available coordinates, a nonzero coordinate line is proper.
This prevents confusing the unavoidable zero subalgebra with P10. -/
theorem line_proper {n : Nat} (hn : 2 ≤ n) (x : Vec K n) (hx : x ≠ zeroV) :
    ∃ y, ¬ Line x y := by
  classical
  have hnon : ∃ i, x i ≠ 0 := by
    by_cases h : ∃ i, x i ≠ 0
    · exact h
    · exfalso
      apply hx
      funext i
      by_cases hi : x i = 0
      · exact hi
      · exact False.elim (h ⟨i, hi⟩)
  obtain ⟨i, hi⟩ := hnon
  have hj : ∃ j : Fin n, j ≠ i := by
    let j0 : Fin n := ⟨0, by omega⟩
    let j1 : Fin n := ⟨1, by omega⟩
    by_cases h : j0 = i
    · refine ⟨j1, ?_⟩
      intro hj
      have he : j1 = j0 := hj.trans h.symm
      have hv := congrArg Fin.val he
      simp [j0, j1] at hv
    · exact ⟨j0, h⟩
  obtain ⟨j, hji⟩ := hj
  refine ⟨axis j, ?_⟩
  rintro ⟨a, ha⟩
  have h0 := congrFun ha i
  simp [axis, hji, scaleV] at h0
  have hzero : a = 0 := by grind
  have h1 := congrFun ha j
  simp [axis, scaleV, hzero, zero_mul] at h1
  grind

theorem minimal_excludes_lines {n : Nat} (hn : 2 ≤ n) (P : Product K n)
    (hmin : IsMinimal P) (x : Vec K n) (hx : x ≠ zeroV) :
    ¬ Line x (P.mul x x) := by
  intro h
  have hc := (line_closed_iff P x).mpr h
  have hx' : Line x x := by
    refine ⟨1, ?_⟩
    funext j
    simp [scaleV, one_mul]
  obtain ⟨y, hy⟩ := line_proper hn x hx
  exact hy (hmin (Line x) hc ⟨x, hx', hx⟩ y)

/-- In a basis line, the square-closure event is exactly vanishing of
all off-axis output coordinates, with the on-axis value unrestricted. -/
theorem line_axis_iff {n : Nat} (i : Fin n) (y : Vec K n) :
    Line (axis i) y ↔ ∀ j, j ≠ i → y j = 0 := by
  constructor
  · rintro ⟨a, rfl⟩ j h
    simp [scaleV, axis, Ne.symm h, mul_zero]
  · intro h
    refine ⟨y i, ?_⟩
    funext j
    by_cases hj : j = i
    · subst j
      simp [scaleV, axis, mul_one]
    · simp [scaleV, axis, Ne.symm hj, mul_zero, h j hj]

end Model

section Tables
variable {K : Type} [Field K]

/-- Explicit list-indexed finite sum. -/
def sumOn {I : Type} (l : List I) (f : I → K) : K := (l.map f).sum

@[simp] theorem sumOn_nil {I : Type} (f : I → K) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons {I : Type} (i : I) (l : List I) (f : I → K) :
    sumOn (i :: l) f = f i + sumOn l f := rfl

theorem sumOn_congr {I : Type} (l : List I) (f g : I → K)
    (h : ∀ i ∈ l, f i = g i) : sumOn l f = sumOn l g := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [sumOn_cons, sumOn_cons, h i (by simp)]
    rw [ih (fun j hj => h j (by simp [hj]))]

theorem sumOn_zero {I : Type} (l : List I) : sumOn l (fun _ => (0 : K)) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [sumOn_cons, ih]; exact add_zero 0

theorem sumOn_add {I : Type} (l : List I) (f g : I → K) :
    sumOn l (fun i => f i + g i) = sumOn l f + sumOn l g := by
  induction l with
  | nil => simp only [sumOn_nil]; exact (add_zero (0 : K)).symm
  | cons i l ih => simp only [sumOn_cons, ih]; grind

theorem sumOn_scale {I : Type} (l : List I) (a : K) (f : I → K) :
    sumOn l (fun i => a * f i) = a * sumOn l f := by
  induction l with
  | nil => simp [mul_zero]
  | cons i l ih => simp only [sumOn_cons, ih]; grind

theorem sumOn_delta {I : Type} [DecidableEq I] (l : List I) (i : I) (a : K)
    (hn : l.Nodup) : sumOn l (fun j => if j = i then a else 0) =
      if i ∈ l then a else 0 := by
  induction l with
  | nil => simp
  | cons j l ih =>
    have hnot := (List.nodup_cons.mp hn).1
    have htail := (List.nodup_cons.mp hn).2
    rw [sumOn_cons, ih htail]
    by_cases h : j = i
    · subst j
      simp [hnot, add_zero]
    · simp [h, Ne.symm h, add_comm (0 : K), add_zero]

def Table (K : Type) (n : Nat) := Fin n → Fin n → Vec K n

def eval {n : Nat} (T : Table K n) (x y : Vec K n) : Vec K n := fun k =>
  sumOn (List.finRange n) (fun i =>
    sumOn (List.finRange n) (fun j => (x i * y j) * T i j k))

/-- Every table, with no restrictions, defines a bilinear product. -/
def ofTable {n : Nat} (T : Table K n) : Product K n where
  mul := eval T
  addLeft := by
    intro x y z k
    unfold eval
    change sumOn (List.finRange n) (fun i => sumOn (List.finRange n)
      (fun j => ((x i + y i) * z j) * T i j k)) = _
    simp only [right_distrib, sumOn_add]
  addRight := by
    intro x y z k
    unfold eval
    change sumOn (List.finRange n) (fun i => sumOn (List.finRange n)
      (fun j => (x i * (y j + z j)) * T i j k)) = _
    simp only [left_distrib, right_distrib, sumOn_add]
  scaleLeft := by
    intro a x y k
    unfold eval
    change sumOn (List.finRange n) (fun i => sumOn (List.finRange n)
      (fun j => ((a * x i) * y j) * T i j k)) = _
    simp only [mul_assoc, sumOn_scale]
  scaleRight := by
    intro a x y k
    unfold eval
    change sumOn (List.finRange n) (fun i => sumOn (List.finRange n)
      (fun j => (x i * (a * y j)) * T i j k)) = _
    have h : ∀ i j, (x i * (a * y j)) * T i j k = a * ((x i * y j) * T i j k) := by
      intro i j
      grind
    simp only [h, sumOn_scale]

def toTable {n : Nat} (P : Product K n) : Table K n := fun i j => P.mul (axis i) (axis j)

/-- Evaluating on two literal basis vectors recovers the given table entry. -/
theorem eval_axes {n : Nat} (T : Table K n) (i j k : Fin n) :
    eval T (axis i) (axis j) k = T i j k := by
  unfold eval
  have h1 : ∀ a, sumOn (List.finRange n) (fun b =>
      (axis i a * axis j b) * T a b k) = if a = i then T i j k else 0 := by
    intro a
    by_cases ha : a = i
    · subst a
      have he : ∀ b, (axis i i * axis j b) * T i b k = if b = j then T i j k else 0 := by
        intro b
        by_cases hb : b = j
        · subst b; simp [axis, one_mul]
        · simp [axis, hb, Ne.symm hb, one_mul, zero_mul]
      simp only [he]
      rw [sumOn_delta _ _ _ (List.nodup_finRange n)]
      simp
    · simp [axis, Ne.symm ha, ha, zero_mul, sumOn_zero]
  simp only [h1]
  rw [sumOn_delta _ _ _ (List.nodup_finRange n)]
  simp

theorem toTable_ofTable {n : Nat} (T : Table K n) : toTable (ofTable T) = T := by
  funext i j k
  exact eval_axes T i j k

/-- Finite coordinate expansion, proved without an assumed basis library. -/
def sumVec {I : Type} {n : Nat} (l : List I) (f : I → Vec K n) : Vec K n :=
  fun k => sumOn l (fun i => f i k)

theorem expand_axes {n : Nat} (x : Vec K n) :
    sumVec (List.finRange n) (fun i => scaleV (x i) (axis i)) = x := by
  funext k
  unfold sumVec
  have he : ∀ i, scaleV (x i) (axis i) k = if i = k then x k else 0 := by
    intro i
    by_cases hi : i = k
    · subst i; simp [scaleV, axis, mul_one]
    · simp [scaleV, axis, hi, mul_zero]
  simp only [he]
  rw [sumOn_delta _ _ _ (List.nodup_finRange n)]
  simp

theorem mul_zero_left {n : Nat} (P : Product K n) (y : Vec K n) (k : Fin n) :
    P.mul zeroV y k = 0 := by
  have h : scaleV 0 y = zeroV := by funext i; simp [scaleV, zeroV, zero_mul]
  have hs := P.scaleLeft 0 y y k
  simpa [h, zero_mul] using hs

theorem mul_zero_right {n : Nat} (P : Product K n) (x : Vec K n) (k : Fin n) :
    P.mul x zeroV k = 0 := by
  have h : scaleV 0 x = zeroV := by funext i; simp [scaleV, zeroV, zero_mul]
  have hs := P.scaleRight 0 x x k
  simpa [h, zero_mul] using hs

theorem mul_sum_left {I : Type} {n : Nat} (P : Product K n) (l : List I)
    (f : I → Vec K n) (y : Vec K n) (k : Fin n) :
    P.mul (sumVec l f) y k = sumOn l (fun i => P.mul (f i) y k) := by
  induction l with
  | nil => exact mul_zero_left P y k
  | cons i l ih =>
    have h : sumVec (i :: l) f = addV (f i) (sumVec l f) := rfl
    rw [h, P.addLeft, ih, sumOn_cons]

theorem mul_sum_right {I : Type} {n : Nat} (P : Product K n) (l : List I)
    (f : I → Vec K n) (x : Vec K n) (k : Fin n) :
    P.mul x (sumVec l f) k = sumOn l (fun i => P.mul x (f i) k) := by
  induction l with
  | nil => exact mul_zero_right P x k
  | cons i l ih =>
    have h : sumVec (i :: l) f = addV (f i) (sumVec l f) := rfl
    rw [h, P.addRight, ih, sumOn_cons]

/-- Every literal bilinear map is represented by its unrestricted table.
Together with toTable_ofTable this gives both directions of the exact
parameterization; no polynomial identity has been added. -/
theorem eval_toTable {n : Nat} (P : Product K n) (x y : Vec K n) :
    eval (toTable P) x y = P.mul x y := by
  funext k
  have hxy : P.mul x y k = P.mul (sumVec (List.finRange n) (fun i => scaleV (x i) (axis i))) (sumVec (List.finRange n) (fun j => scaleV (y j) (axis j))) k := by
    rw [expand_axes, expand_axes]
  rw [hxy, mul_sum_left]
  unfold eval
  apply sumOn_congr
  intro i hi
  rw [mul_sum_right]
  apply sumOn_congr
  intro j hj
  rw [P.scaleLeft, P.scaleRight]
  unfold toTable
  grind

/-- Actual table encoding of the basis-line obstruction. -/
theorem table_axis_subalgebra_iff {n : Nat} (T : Table K n) (i : Fin n) :
    IsSubalgebra (ofTable T) (Line (axis i)) ↔ ∀ j, j ≠ i → T i i j = 0 := by
  rw [line_closed_iff, line_axis_iff]
  change (∀ j, j ≠ i → eval T (axis i) (axis i) j = 0) ↔ _
  simp only [eval_axes]

end Tables
end MinimalAlgebraModelAgent40

#print axioms MinimalAlgebraModelAgent40.line_closed_iff
#print axioms MinimalAlgebraModelAgent40.line_proper
#print axioms MinimalAlgebraModelAgent40.minimal_excludes_lines
#print axioms MinimalAlgebraModelAgent40.line_axis_iff
#print axioms MinimalAlgebraModelAgent40.toTable_ofTable
#print axioms MinimalAlgebraModelAgent40.eval_toTable
#print axioms MinimalAlgebraModelAgent40.table_axis_subalgebra_iff
