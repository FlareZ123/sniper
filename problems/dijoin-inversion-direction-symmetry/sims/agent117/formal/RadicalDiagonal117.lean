import NilpotentSections117

/-!
Algebraic support for the component radical-form theorem.

This module proves the explicit shear is a linear involution and transports
the displayed component form to a diagonal Boolean form.  It also proves
the exact coordinate kernel of that diagonal form and that an alternating
form in this family is zero.  It does not formalize the prefix reduction,
the matching census, or a numerical rank theorem.
-/

namespace RadicalDiagonal117

open SectionGraphs117

def tail {n : Nat} (x : Vec (n+1)) : Vec n := fun i => x i.succ

def weightedDot : {n : Nat} → Vec n → Vec n → Vec n → Bool
  | 0, _, _, _ => false
  | _n+1, p, x, y => Bool.xor (p 0 && x 0 && y 0)
      (weightedDot (tail p) (tail x) (tail y))

theorem weightedDot_zero_right {n : Nat} (p x : Vec n) :
    weightedDot p x (vzero n) = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [weightedDot, vzero, Bool.and_false, Bool.false_xor]
    exact ih (tail p) (tail x)

theorem weightedDot_kernel {n : Nat} (p x : Vec n) :
    (∀ y, weightedDot p x y = false) ↔ ∀ i, (p i && x i) = false := by
  induction n with
  | zero =>
    constructor
    · intro _ i; exact Fin.elim0 i
    · intro _ y; rfl
  | succ n ih =>
    constructor
    · intro h
      have hhead : (p 0 && x 0) = false := by
        have hh := h (consVec true (vzero n))
        change Bool.xor (p 0 && x 0 && true)
          (weightedDot (tail p) (tail x) (vzero n)) = false at hh
        rw [weightedDot_zero_right] at hh
        simpa using hh
      have htail : ∀ i : Fin n, (p i.succ && x i.succ) = false := by
        apply (ih (tail p) (tail x)).mp
        intro y
        have hh := h (consVec false y)
        change Bool.xor (p 0 && x 0 && false)
          (weightedDot (tail p) (tail x) y) = false at hh
        simpa using hh
      intro i
      refine Fin.cases hhead (fun j => htail j) i
    · intro h y
      have hh := h 0
      have ht : ∀ i, ((tail p) i && (tail x) i) = false := fun i => h i.succ
      have hz := (ih (tail p) (tail x)).mpr ht (tail y)
      simp [weightedDot, hh, hz]

theorem weightedDot_alternating {n : Nat} (p : Vec n) :
    (∀ x, weightedDot p x x = false) ↔ ∀ i, p i = false := by
  induction n with
  | zero =>
    constructor
    · intro _ i; exact Fin.elim0 i
    · intro _ x; rfl
  | succ n ih =>
    constructor
    · intro h
      have hhead : p 0 = false := by
        have hh := h (consVec true (vzero n))
        change Bool.xor (p 0 && true && true)
          (weightedDot (tail p) (vzero n) (vzero n)) = false at hh
        rw [weightedDot_zero_right] at hh
        simpa using hh
      have htail : ∀ i : Fin n, p i.succ = false := by
        apply (ih (tail p)).mp
        intro x
        have hh := h (consVec false x)
        change Bool.xor (p 0 && false && false)
          (weightedDot (tail p) x x) = false at hh
        simpa using hh
      intro i
      refine Fin.cases hhead (fun j => htail j) i
    · intro h x
      apply (weightedDot_kernel p x).mpr
      intro i
      simp [h i]

abbrev Coordinates (n : Nat) := Vec n × Bool

def zero (n : Nat) : Coordinates n := (vzero n, false)

def add {n : Nat} (x y : Coordinates n) : Coordinates n :=
  (vadd x.1 y.1, Bool.xor x.2 y.2)

def shear {n : Nat} (x : Coordinates n) : Coordinates n :=
  ((fun i => Bool.xor (x.1 i) x.2), x.2)

theorem shear_involutive {n : Nat} (x : Coordinates n) :
    shear (shear x) = x := by
  apply Prod.ext
  · funext i
    simp only [shear]
    cases x.1 i <;> cases x.2 <;> rfl
  · rfl

theorem shear_zero (n : Nat) : shear (zero n) = zero n := by
  rfl

theorem shear_add {n : Nat} (x y : Coordinates n) :
    shear (add x y) = add (shear x) (shear y) := by
  apply Prod.ext
  · funext i
    simp only [shear, add, vadd]
    cases x.1 i <;> cases y.1 i <;> cases x.2 <;> cases y.2 <;> rfl
  · rfl

theorem shear_injective {n : Nat} : Function.Injective (@shear n) := by
  intro x y h
  have hh := congrArg shear h
  simpa only [shear_involutive] using hh

theorem shear_surjective {n : Nat} : Function.Surjective (@shear n) := by
  intro x
  exact ⟨shear x, shear_involutive x⟩

def diagonal {n : Nat} (p : Vec n) (beta : Bool)
    (x y : Coordinates n) : Bool :=
  Bool.xor (weightedDot p x.1 y.1) (beta && x.2 && y.2)

def componentForm {n : Nat} (p : Vec n) (beta : Bool)
    (x y : Coordinates n) : Bool :=
  Bool.xor
    (weightedDot p (fun i => Bool.xor (x.1 i) x.2)
      (fun i => Bool.xor (y.1 i) y.2))
    (beta && x.2 && y.2)

theorem component_diagonal_transport {n : Nat} (p : Vec n) (beta : Bool)
    (x y : Coordinates n) :
    componentForm p beta x y = diagonal p beta (shear x) (shear y) := rfl

theorem diagonal_component_transport {n : Nat} (p : Vec n) (beta : Bool)
    (x y : Coordinates n) :
    diagonal p beta x y = componentForm p beta (shear x) (shear y) := by
  rw [component_diagonal_transport, shear_involutive, shear_involutive]

theorem diagonal_kernel {n : Nat} (p : Vec n) (beta : Bool)
    (x : Coordinates n) :
    (∀ y, diagonal p beta x y = false) ↔
      (∀ i, (p i && x.1 i) = false) ∧ (beta && x.2) = false := by
  constructor
  · intro h
    constructor
    · apply (weightedDot_kernel p x.1).mp
      intro y
      simpa [diagonal] using h (y, false)
    · simpa [diagonal, weightedDot_zero_right] using h (vzero n, true)
  · intro h y
    have hz := (weightedDot_kernel p x.1).mpr h.1 y.1
    simp [diagonal, hz, h.2]

theorem component_kernel {n : Nat} (p : Vec n) (beta : Bool)
    (x : Coordinates n) :
    (∀ y, componentForm p beta x y = false) ↔
      (∀ i, (p i && Bool.xor (x.1 i) x.2) = false) ∧ (beta && x.2) = false := by
  constructor
  · intro h
    apply (diagonal_kernel p beta (shear x)).mp
    intro y
    simpa only [component_diagonal_transport, shear_involutive] using h (shear y)
  · intro h y
    exact (diagonal_kernel p beta (shear x)).mpr h (shear y)

theorem diagonal_alternating {n : Nat} (p : Vec n) (beta : Bool) :
    (∀ x, diagonal p beta x x = false) ↔
      (∀ i, p i = false) ∧ beta = false := by
  constructor
  · intro h
    constructor
    · apply (weightedDot_alternating p).mp
      intro x
      simpa [diagonal] using h (x, false)
    · simpa [diagonal, weightedDot_zero_right] using h (vzero n, true)
  · intro h x
    apply (diagonal_kernel p beta x).mpr
    constructor
    · intro i; simp [h.1 i]
    · simp [h.2]

theorem component_alternating {n : Nat} (p : Vec n) (beta : Bool) :
    (∀ x, componentForm p beta x x = false) ↔
      (∀ i, p i = false) ∧ beta = false := by
  rw [← diagonal_alternating p beta]
  constructor
  · intro h x
    simpa only [component_diagonal_transport, shear_involutive] using h (shear x)
  · intro h x
    exact h (shear x)

theorem component_alternating_iff_zero {n : Nat} (p : Vec n) (beta : Bool) :
    (∀ x, componentForm p beta x x = false) ↔
      ∀ x y, componentForm p beta x y = false := by
  constructor
  · intro h x y
    obtain ⟨hp, hb⟩ := (component_alternating p beta).mp h
    apply (component_kernel p beta x).mpr
    constructor
    · intro i; simp [hp i]
    · simp [hb]
  · intro h x; exact h x x

#print axioms shear_involutive
#print axioms shear_add
#print axioms shear_injective
#print axioms shear_surjective
#print axioms component_diagonal_transport
#print axioms diagonal_component_transport
#print axioms weightedDot_kernel
#print axioms diagonal_kernel
#print axioms component_kernel
#print axioms component_alternating
#print axioms component_alternating_iff_zero

end RadicalDiagonal117
