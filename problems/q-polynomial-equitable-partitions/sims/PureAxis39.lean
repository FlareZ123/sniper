import Std

/- Discrete residue core. The graph-to-residue implications are proved in the
   companion manuscript, not assumed to be formalized by this file. -/
namespace PureAxis39

/-- The eigenvalue annihilating polynomial after reduction has two roots. -/
theorem residue_root {R : Type} [Zero R] [Sub R] [Mul R]
    (sub_zero : forall x y : R, x - y = 0 -> x = y)
    (no_zero_divisors : forall x y : R, x * y = 0 -> x = 0 \/ y = 0)
    (theta eta xi : R)
    (h : (theta - eta) * (theta - xi) = 0) :
    theta = eta \/ theta = xi := by
  rcases no_zero_divisors _ _ h with h | h
  · exact Or.inl (sub_zero _ _ h)
  · exact Or.inr (sub_zero _ _ h)

/-- The two independent residue tests for an M2 axis in a pure-first graph
    force the contrast to be the first eigenvalue whenever 1 and 2 separate. -/
theorem separated_m2_contrast {R : Type} (theta eta xi contrast : R)
    (separated : Not (theta = eta))
    (pure_first : theta = eta \/ theta = xi)
    (projector : xi = contrast) : contrast = theta := by
  rcases pure_first with he | hx
  · exact False.elim (separated he)
  · exact projector.symm.trans hx.symm

inductive Axis where
  | C1 | C2 | M1 | M2 | D12
  deriving DecidableEq, Repr

/-- Axis labels and costs restrict separated axes to M1 or M2 once a
    nonscalar axis exists. M2 is impossible for contrast grade 2. -/
theorem grade_two_contrast_axis {R : Type} (theta eta xi : R)
    (a : Axis) (separated : Not (theta = eta))
    (axis_pair : a = .M1 \/ a = .M2)
    (pure_first : a = .M2 -> theta = eta \/ theta = xi)
    (projector : a = .M2 -> xi = eta) : a = .M1 := by
  rcases axis_pair with h | h
  · exact h
  · have c := separated_m2_contrast theta eta xi eta separated
      (pure_first h) (projector h)
    exact False.elim (separated c.symm)

/-- If a pure first vector has been moved by an axis first projection,
    and its new grade is at most 2, a 1/2 residue separation forces a
    first projection at the target. -/
theorem pure_shift_first {R : Type} (theta eta : R) (x : Nat)
    (xlow : 1 <= x) (xhigh : x <= 2)
    (no_first : x = 2 -> theta = eta)
    (separated : Not (theta = eta)) : x = 1 := by
  by_cases h : x = 1
  · exact h
  · have h2 : x = 2 := by omega
    exact False.elim (separated (no_first h2))

end PureAxis39
