import Lean

/-! Strictly positive 2x2 transfer for the absolute determinant of the
    shifted threshold core Seidel matrix. Only integer transfer and
    componentwise monotonicity are formalized, not spectral congruence. -/
namespace ThresholdChangeSet140

def step (change : Bool) (x : Nat × Nat) : Nat × Nat :=
  if change then (x.1+x.2, x.2+2*x.1)
  else (x.1+x.2, x.2)

def pairLE (x y : Nat × Nat) : Prop := x.1 ≤ y.1 ∧ x.2 ≤ y.2

def bitLE (x y : Bool) : Prop := x = false ∨ y = true

inductive BitwiseLE : List Bool → List Bool → Prop where
 | nil : BitwiseLE [] []
 | cons {c d xs ys} : bitLE c d → BitwiseLE xs ys → BitwiseLE (c::xs) (d::ys)

theorem step_monotone (x y : Nat × Nat) (c d : Bool)
    (hxy : pairLE x y) (hcd : bitLE c d) :
    pairLE (step c x) (step d y) := by
  cases x with
  | mk a b =>
    cases y with
    | mk u v =>
      cases c <;> cases d <;> simp [step, pairLE, bitLE] at * <;> omega

def advance (bits : List Bool) (x : Nat × Nat) : Nat × Nat :=
  bits.foldl (fun st c => step c st) x

theorem advance_monotone (xs ys : List Bool) (x y : Nat × Nat)
    (hxy : pairLE x y) (hbits : BitwiseLE xs ys) :
    pairLE (advance xs x) (advance ys y) := by
  induction hbits generalizing x y with
  | nil => simpa [advance] using hxy
  | @cons a b xs ys hab htail ih =>
      simp only [advance, List.foldl_cons]
      apply ih
      exact step_monotone x y a b hxy hab

theorem step_change_strict (x : Nat × Nat) (h : x.1 > 0) :
    (step false x).1 + (step false x).2 <
      (step true x).1 + (step true x).2 := by
  cases x with
  | mk a b => simp [step] at *; omega

def pairLT (x y : Nat × Nat) : Prop :=
  pairLE x y ∧ x.1+x.2 < y.1+y.2

theorem step_strict_preserves (x y : Nat × Nat) (c d : Bool)
    (hxy : pairLT x y) (hcd : bitLE c d) :
    pairLT (step c x) (step d y) := by
  cases x with
  | mk a b =>
    cases y with
    | mk u v =>
      cases c <;> cases d <;> simp [step, pairLT, pairLE, bitLE] at * <;> omega

theorem step_false_true_strict (x y : Nat × Nat)
    (hxy : pairLE x y) (hx : x.1 > 0) :
    pairLT (step false x) (step true y) := by
  cases x with
  | mk a b =>
    cases y with
    | mk u v =>
      simp [step, pairLT, pairLE] at *
      omega

theorem advance_strict_preserves (xs ys : List Bool) (x y : Nat × Nat)
    (hxy : pairLT x y) (hbits : BitwiseLE xs ys) :
    pairLT (advance xs x) (advance ys y) := by
  induction hbits generalizing x y with
  | nil => simpa [advance] using hxy
  | @cons a b xs ys hab htail ih =>
      simp only [advance, List.foldl_cons]
      apply ih
      exact step_strict_preserves x y a b hxy hab

inductive BitwiseProper : List Bool → List Bool → Prop where
 | here {xs ys} : BitwiseLE xs ys → BitwiseProper (false::xs) (true::ys)
 | later {c d xs ys} : bitLE c d → BitwiseProper xs ys →
       BitwiseProper (c::xs) (d::ys)

theorem advance_strict_of_extra_change
    (xs ys : List Bool) (x y : Nat × Nat)
    (hxy : pairLE x y) (hx : x.1 > 0)
    (hbits : BitwiseProper xs ys) :
    pairLT (advance xs x) (advance ys y) := by
  induction hbits generalizing x y with
  | @here xs ys htail =>
      simp only [advance, List.foldl_cons]
      apply advance_strict_preserves
        xs ys (step false x) (step true y)
      · exact step_false_true_strict x y hxy hx
      · exact htail
  | @later c d xs ys hcd htail ih =>
      simp only [advance, List.foldl_cons]
      apply ih (step c x) (step d y)
      · exact step_monotone x y c d hxy hcd
      · cases x with
        | mk a b => cases c <;> simp [step] <;> omega

theorem strict_change_set (xs ys : List Bool)
    (h : BitwiseProper xs ys) :
    let x := advance xs (1,1)
    let y := advance ys (1,1)
    x.1+x.2 < y.1+y.2 := by
  have hh := advance_strict_of_extra_change xs ys (1,1) (1,1) (by simp [pairLE]) (by decide) h
  exact hh.2

#print axioms step_monotone
#print axioms advance_monotone
#print axioms step_change_strict
#print axioms advance_strict_of_extra_change
#print axioms strict_change_set
end ThresholdChangeSet140
