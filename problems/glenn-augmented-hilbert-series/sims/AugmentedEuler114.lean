import Std

namespace AugmentedEuler114

/-- Signed sum over all subsets of a finite list of labelled vertices. The
    second branch includes the first vertex, reversing the sign. -/
def alt {α : Type} : List α → (List α → Int) → Int
  | [], w => w []
  | a :: L, w => alt L w - alt L (fun A => w (a :: A))

theorem alt_congr {α : Type} (L : List α) (w z : List α → Int)
    (h : ∀ A, w A = z A) : alt L w = alt L z := by
  have he : w = z := funext h
  rw [he]

theorem alt_add {α : Type} (L : List α) (w z : List α → Int) :
    alt L (fun A => w A + z A) = alt L w + alt L z := by
  induction L generalizing w z with
  | nil => rfl
  | cons a L ih =>
    simp only [alt, ih]
    omega

theorem alt_neg {α : Type} (L : List α) (w : List α → Int) :
    alt L (fun A => - w A) = - alt L w := by
  induction L generalizing w with
  | nil => rfl
  | cons a L ih =>
    simp only [alt, ih]
    omega

theorem alt_sub {α : Type} (L : List α) (w z : List α → Int) :
    alt L (fun A => w A - z A) = alt L w - alt L z := by
  induction L generalizing w z with
  | nil => rfl
  | cons a L ih =>
    simp only [alt, ih]
    omega

theorem alt_const {α : Type} (L : List α) (c : Int) :
    alt L (fun _ => c) = if L.isEmpty then c else 0 := by
  cases L with
  | nil => rfl
  | cons a L => simp [alt]

theorem alt_zero {α : Type} (L : List α) : alt L (fun _ => 0) = 0 := by
  rw [alt_const]
  split <;> rfl

theorem alt_empty {α : Type} (L : List α) (c : Int) :
    alt L (fun A => if A.isEmpty then c else 0) = c := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    simp only [alt, List.isEmpty_cons, Bool.false_eq_true, ite_false]
    rw [alt_zero, ih, Int.sub_zero]

theorem alt_nonempty_const {α : Type} (L : List α) (c : Int) :
    alt L (fun A => if A.isEmpty then 0 else c) = if L.isEmpty then 0 else -c := by
  have he : (fun A : List α => if A.isEmpty then 0 else c) =
      (fun A : List α => c - (if A.isEmpty then c else 0)) := by
    funext A
    cases A <;> simp
  rw [he, alt_sub, alt_const, alt_empty]
  cases L <;> simp

theorem alt_filter {α : Type} (L : List α) (p : α → Bool) (w : List α → Int) :
    alt L (fun A => if A.all p then w A else 0) = alt (L.filter p) w := by
  induction L generalizing w with
  | nil => rfl
  | cons a L ih =>
    cases ha : p a with
    | false =>
      simp only [alt, List.filter_cons, ha, Bool.false_eq_true, ite_false, List.all_cons, Bool.false_and]
      rw [ih, alt_zero, Int.sub_zero]
    | true =>
      simp only [alt, List.filter_cons, ha, ite_true, List.all_cons, Bool.true_and]
      rw [ih, ih]

theorem alt_swap {α β : Type} (U : List α) (V : List β)
    (w : List α → List β → Int) :
    alt U (fun A => alt V (w A)) = alt V (fun F => alt U (fun A => w A F)) := by
  induction U generalizing w with
  | nil => rfl
  | cons a U ih =>
    simp only [alt, ih]
    rw [alt_sub]

/-- X_A is the list of vertices incident to every generator in A. -/
def commonVertices {α β : Type} (V : List β) (inc : α → β → Bool) (A : List α) : List β :=
  V.filter (fun v => A.all (fun a => inc a v))

def pairWeight {α β : Type} (inc : α → β → Bool) (w : List α → Int)
    (A : List α) (F : List β) : Int :=
  if A.isEmpty then 0 else
    if F.isEmpty then 0 else
      if F.all (fun v => A.all (fun a => inc a v)) then w A else 0

def nerveWeight {α β : Type} (V : List β) (inc : α → β → Bool)
    (w : List α → Int) (A : List α) : Int :=
  if A.isEmpty then w [] else
    if (commonVertices V inc A).isEmpty then 0 else w A

def transferredWeight {α β : Type} (U : List α) (inc : α → β → Bool)
    (w : List α → Int) (F : List β) : Int :=
  if F.isEmpty then w [] else -alt U (fun A => pairWeight inc w A F)

theorem pair_inner_sum {α β : Type} (V : List β) (inc : α → β → Bool)
    (w : List α → Int) (A : List α) :
    alt V (pairWeight inc w A) =
      -(if A.isEmpty then 0 else if (commonVertices V inc A).isEmpty then 0 else w A) := by
  cases A with
  | nil =>
    change alt V (fun _ => 0) = 0
    exact alt_zero V
  | cons a A =>
    let p : β → Bool := fun v => (a :: A).all (fun b => inc b v)
    have he : pairWeight inc w (a :: A) =
        fun F => if F.all p then (if F.isEmpty then 0 else w (a :: A)) else 0 := by
      funext F
      cases F with
      | nil => rfl
      | cons f F => simp [pairWeight, p]
    rw [he, alt_filter, alt_nonempty_const]
    change (if (commonVertices V inc (a :: A)).isEmpty then 0 else -w (a :: A)) =
      -(if false then 0 else if (commonVertices V inc (a :: A)).isEmpty then 0 else w (a :: A))
    simp
    split <;> simp

/-- The exact universal weighted nerve transfer, with the empty-face label fixed.
    Faces with empty common-generator support contribute zero automatically. -/
theorem weighted_nerve_transfer {α β : Type} (U : List α) (V : List β)
    (inc : α → β → Bool) (w : List α → Int) :
    alt V (transferredWeight U inc w) = alt U (nerveWeight V inc w) := by
  let rest : List α → Int := fun A => if A.isEmpty then 0 else
    if (commonVertices V inc A).isEmpty then 0 else w A
  have hleft : transferredWeight U inc w = fun F =>
      (if F.isEmpty then w [] else 0) - alt U (fun A => pairWeight inc w A F) := by
    funext F
    cases F with
    | nil =>
      have hz : (fun A => pairWeight inc w A ([] : List β)) = fun _ => 0 := by
        funext A
        cases A <;> rfl
      simp [transferredWeight, hz, alt_zero]
    | cons f F => simp [transferredWeight]
  have hright : nerveWeight V inc w = fun A => (if A.isEmpty then w [] else 0) + rest A := by
    funext A
    cases A <;> simp [nerveWeight, rest]
  rw [hleft, alt_sub, alt_empty, hright, alt_add, alt_empty]
  rw [← alt_swap U V (pairWeight inc w)]
  have he : (fun A => alt V (pairWeight inc w A)) = (fun A => -rest A) := by
    funext A
    exact pair_inner_sum V inc w A
  rw [he, alt_neg]
  omega

/-- The local Möbius transfer of the additional cardinality weights is 1 iff
    exactly one common generator exists, and 0 otherwise. -/
theorem alt_cardinality {α : Type} (U : List α) :
    alt U (fun A => (A.length : Int)) = if U.length = 1 then -1 else 0 := by
  induction U with
  | nil => rfl
  | cons a U ih =>
    simp only [alt, List.length_cons]
    have he : (fun A : List α => ((A.length + 1 : Nat) : Int)) =
        (fun A => (A.length : Int) + 1) := by
      funext A
      omega
    rw [he, alt_add, alt_const]
    cases U <;> simp <;> omega

theorem cardinality_transfer {α : Type} (U : List α) :
    -alt U (fun A => (A.length : Int)) = if U.length = 1 then 1 else 0 := by
  rw [alt_cardinality]
  split <;> simp

/-- With empty face unchanged, the augmented label differs from the weighted
    label by this precise common-generator correction. -/
theorem local_augmented_correction {α : Type} (U : List α) (w : List α → Int) :
    -(alt U (fun A => if A.isEmpty then 0 else w A + (A.length : Int))) =
      -(alt U (fun A => if A.isEmpty then 0 else w A)) +
        (if U.length = 1 then 1 else 0) := by
  have he : (fun A : List α => if A.isEmpty then 0 else w A + (A.length : Int)) =
      fun A => (if A.isEmpty then 0 else w A) + (A.length : Int) := by
    funext A
    cases A <;> simp
  rw [he, alt_add, ← cardinality_transfer]
  omega

def commonGenerators {α β : Type} (U : List α) (inc : α → β → Bool) (F : List β) : List α :=
  U.filter (fun a => F.all (fun v => inc a v))

theorem all_transpose {α β : Type} (A : List α) (F : List β) (inc : α → β → Bool) :
    F.all (fun v => A.all (fun a => inc a v)) =
      A.all (fun a => F.all (fun v => inc a v)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true]
  constructor
  · intro h a ha v hv
    exact h v hv a ha
  · intro h v hv a ha
    exact h a ha v hv

theorem local_formula {α β : Type} (U : List α) (inc : α → β → Bool)
    (w : List α → Int) (F : List β) (h : F.isEmpty = false) :
    transferredWeight U inc w F =
      - alt (commonGenerators U inc F) (fun A => if A.isEmpty then 0 else w A) := by
  simp only [transferredWeight, h, Bool.false_eq_true, ite_false]
  congr 1
  unfold commonGenerators
  rw [← alt_filter]
  apply alt_congr
  intro A
  simp only [pairWeight, h, Bool.false_eq_true, ite_false, all_transpose A F inc]
  cases A.isEmpty <;> simp

theorem nonface_zero {α β : Type} (U : List α) (inc : α → β → Bool)
    (w : List α → Int) (F : List β) (h : F.isEmpty = false)
    (hz : commonGenerators U inc F = []) : transferredWeight U inc w F = 0 := by
  rw [local_formula U inc w F h, hz]
  rfl

/-- The <3,5> at n=30 cardinality-weight obstruction: nerve has two vertices
    joined by an edge, whereas the factorization complex is a three-vertex path. -/
theorem naive_augmentation_counterexample :
    alt ([0,1] : List Nat) (fun A => (A.length : Int)) = 0 ∧
    alt ([0,1,2] : List Nat) (fun F =>
      if F.contains 0 && F.contains 2 then 0 else (F.length : Int)) = 1 := by
  decide

#print axioms local_formula
#print axioms nonface_zero
#print axioms naive_augmentation_counterexample
#print axioms weighted_nerve_transfer
#print axioms alt_filter
#print axioms alt_swap
#print axioms cardinality_transfer
#print axioms local_augmented_correction

end AugmentedEuler114
