import Std

namespace RotationHall1

/-- The capped push on a deterministic invertible finite orbit, in terminal
    coordinates.  Nat-valued caps can be viewed as common-denominator weights. -/
def envelope {X : Type} (g : X → Nat) (back : X → X) : Nat → X → Nat
  | 0, x => g x
  | n+1, x => min (g x) (envelope g back n (back x))

def iter {X : Type} (back : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => iter back n (back x)

theorem iter_succ_right {X : Type} (back : X → X) (n : Nat) (x : X) :
    iter back (n+1) x = back (iter back n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    change iter back (n+1) (back x) = back (iter back n (back x))
    exact ih (back x)

theorem envelope_le_orbit {X : Type} (g : X → Nat) (back : X → X)
    (n j : Nat) (x : X) (hj : j ≤ n) :
    envelope g back n x ≤ g (iter back j x) := by
  induction n generalizing j x with
  | zero =>
    have hz : j = 0 := by omega
    subst j
    exact Nat.le_refl _
  | succ n ih =>
    cases j with
    | zero => exact Nat.min_le_left _ _
    | succ j =>
      exact Nat.le_trans (Nat.min_le_right _ _) (ih j (back x) (by omega))

theorem le_envelope_iff {X : Type} (g : X → Nat) (back : X → X)
    (n : Nat) (x : X) (w : Nat) :
    w ≤ envelope g back n x ↔ ∀ j ≤ n, w ≤ g (iter back j x) := by
  constructor
  · intro h j hj
    exact Nat.le_trans h (envelope_le_orbit g back n j x hj)
  · intro h
    induction n generalizing x with
    | zero => exact h 0 (by omega)
    | succ n ih =>
      change w ≤ min (g x) (envelope g back n (back x))
      apply Nat.le_min.mpr
      constructor
      · exact h 0 (by omega)
      · apply ih
        intro j hj
        exact h (j+1) (by omega)

theorem envelope_decreasing {X : Type} (g : X → Nat) (back : X → X)
    (m n : Nat) (h : m ≤ n) (x : X) :
    envelope g back n x ≤ envelope g back m x := by
  apply (le_envelope_iff g back m x _).2
  intro j hj
  exact envelope_le_orbit g back n j x (Nat.le_trans hj h)

theorem iter_add {X : Type} (back : X → X) (m n : Nat) (x : X) :
    iter back (m+n) x = iter back m (iter back n x) := by
  induction n generalizing x with
  | zero => simp [iter]
  | succ n ih =>
    change iter back (m+n) (back x) = iter back m (iter back n (back x))
    exact ih (back x)

theorem periodic_reduce {X : Type} (back : X → X) (q : Nat) (hq : 0 < q)
    (periodic : ∀ x, iter back q x = x) (n : Nat) (x : X) :
    iter back n x = iter back (n % q) x := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < q
    · rw [Nat.mod_eq_of_lt h]
    · have hqle : q ≤ n := by omega
      have heq : n - q + q = n := by omega
      have hs : n - q < n := by omega
      calc
        iter back n x = iter back (n-q+q) x := by rw [heq]
        _ = iter back (n-q) (iter back q x) := iter_add back (n-q) q x
        _ = iter back (n-q) x := by rw [periodic x]
        _ = iter back ((n-q)%q) x := ih (n-q) hs
        _ = iter back (n%q) x := by
          rw [Nat.mod_eq_sub_mod hqle]

theorem periodic_stabilization {X : Type} (g : X → Nat) (back : X → X)
    (q n : Nat) (hq : 0 < q) (hn : q-1 ≤ n)
    (periodic : ∀ x, iter back q x = x) (x : X) :
    envelope g back n x = envelope g back (q-1) x := by
  apply Nat.le_antisymm (envelope_decreasing g back (q-1) n hn x)
  apply (le_envelope_iff g back n x _).2
  intro j hj
  rw [periodic_reduce back q hq periodic j x]
  apply envelope_le_orbit
  have := Nat.mod_lt j hq
  omega

/-- A residue progression covers the entire block except for endpoint errors
    of fewer than q steps. This is the integer part of the Hausdorff bound. -/
theorem residue_approx (q r j : Nat) (hq : 0 < q) (_hr : r < q) (hj : r ≤ j) :
    r + ((j-r)/q)*q ≤ j ∧ j < r + ((j-r)/q)*q + q := by
  have hdiv := Nat.mod_add_div (j-r) q
  have hm := Nat.mod_lt (j-r) hq
  rw [Nat.mul_comm q ((j-r)/q)] at hdiv
  omega

/-- For gap lengths at integer grid resolution, this closed-form moment
    is the exact sum of the distance to the two endpoints. -/
def discreteGap (l : Nat) : Nat :=
  ((List.range l).map (fun i => min i (l-i))).sum

theorem gap_regression : ∀ l : Fin 65,
    discreteGap l.val = (l.val*l.val)/4 := by decide +kernel

/-- Two-sided grid gap splitting: the squared moment drops by exactly 2ab. -/
theorem square_split (a b : Nat) :
    (a+b)*(a+b) = a*a + b*b + 2*a*b := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm b a, Nat.mul_assoc 2 a b, Nat.two_mul]
  omega

#print axioms envelope_le_orbit
#print axioms le_envelope_iff
#print axioms envelope_decreasing
#print axioms iter_add
#print axioms periodic_reduce
#print axioms periodic_stabilization
#print axioms residue_approx
#print axioms gap_regression
#print axioms square_split
end RotationHall1
