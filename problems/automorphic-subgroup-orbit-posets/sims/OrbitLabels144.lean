import Std

namespace OrbitLabels144

/-- Autoprojectivity labels in the odd-prime power-line case. -/
structure Label where
  j : Nat
  eps : Nat
  eta : Nat
  r : Nat
  t : Nat
  deriving DecidableEq, Repr

def Valid (k n : Nat) (x : Label) : Prop :=
  x.j <= k ∧ x.eps <= 1 ∧ x.eta <= x.eps ∧
  x.r <= x.t ∧ x.t <= n ∧ (x.eps = 0 → x.r = 0)

def Le (x y : Label) : Prop :=
  x.j <= y.j ∧ x.eps <= y.eps ∧ x.eta <= y.eta ∧
  x.r <= y.r ∧ x.t <= y.t

def meet (x y : Label) : Label :=
  ⟨min x.j y.j, min x.eps y.eps, min x.eta y.eta,
    min x.r y.r, min x.t y.t⟩

def join (x y : Label) : Label :=
  ⟨max x.j y.j, max x.eps y.eps, max x.eta y.eta,
    max x.r y.r, max x.t y.t⟩

theorem meet_valid {k n} {x y : Label} (hx : Valid k n x)
    (hy : Valid k n y) : Valid k n (meet x y) := by
  simp only [Valid, meet] at *
  omega

theorem join_valid {k n} {x y : Label} (hx : Valid k n x)
    (hy : Valid k n y) : Valid k n (join x y) := by
  simp only [Valid, join] at *
  omega

theorem meet_spec (x y z : Label) : Le z (meet x y) ↔ Le z x ∧ Le z y := by
  simp only [Le, meet]
  omega

theorem join_spec (x y z : Label) : Le (join x y) z ↔ Le x z ∧ Le y z := by
  simp only [Le, join]
  omega

theorem distr (x y z : Label) : meet x (join y z) = join (meet x y) (meet x z) := by
  cases x <;> cases y <;> cases z
  simp only [meet, join, Label.mk.injEq]
  omega

theorem dual_distr (x y z : Label) : join x (meet y z) = meet (join x y) (join x z) := by
  cases x <;> cases y <;> cases z
  simp only [meet, join, Label.mk.injEq]
  omega

/-- Formula for the number of triangular pairs, counted twice. -/
theorem triangular_succ (n s : Nat) (h : 2*s = (n+1)*(n+2)) :
    2*(s+(n+2)) = (n+2)*(n+3) := by
  simp only [Nat.mul_add, Nat.add_mul] at *
  omega

/-- The extension preserves the obstruction: an excess of orbits when the
power functional is nonzero on the commutator radical. -/
theorem central_power_difference (n m : Nat) :
    (m+1)*(n+1)*(2*n+3) = (m+1)*(n+1)*(n+3) + (m+1)*n*(n+1) := by
  rw [show 2*n+3 = (n+3)+n by omega, Nat.mul_add]
  congr 1
  ac_rfl

#print axioms meet_valid
#print axioms join_valid
#print axioms meet_spec
#print axioms join_spec
#print axioms distr
#print axioms dual_distr
#print axioms triangular_succ
#print axioms central_power_difference
end OrbitLabels144
