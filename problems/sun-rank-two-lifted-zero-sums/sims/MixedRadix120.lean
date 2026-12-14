import Std
set_option warningAsError true
set_option autoImplicit false

namespace MixedRadix120

abbrev Vec (r : Nat) := Fin r → Int

/-- The box of difference vectors for a mixed-radix digit system. -/
def Small {r : Nat} (p : Int) (f : Fin r → Nat) (d : Vec r) : Prop :=
  ∀ j, -(p ^ f j) < d j ∧ d j < p ^ f j

/-- At level t, the expired axes have zero coefficient; every remaining
coefficient is divisible by p^t. -/
def Level {r : Nat} (p : Int) (f : Fin r → Nat) (t : Nat) (d : Vec r) : Prop :=
  ∀ j, p ^ t ∣ d j ∧ (f j ≤ t → d j = 0)

/-- Abstract kernel consequence of the active digits forming a basis of
p^t H / p^(t+1) H.  Every vector in the residue kernel that has reached
level t must be divisible by the next power. -/
def FilterStep {r : Nat} (p : Int) (f : Fin r → Nat) (K : Vec r → Prop) : Prop :=
  ∀ d t, K d → Level p f t d → ∀ j, p ^ (t + 1) ∣ d j

theorem bounded_multiple_zero (m d : Int) (hm : 0 < m)
    (hd : m ∣ d) (lo : -m < d) (hi : d < m) : d = 0 := by
  obtain ⟨k, hk⟩ := hd
  have hk0 : k = 0 := by
    by_cases hz : k = 0
    · exact hz
    · have hor : 1 ≤ k ∨ k ≤ -1 := by omega
      rcases hor with h | h
      · have h' := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hm)
        rw [Int.mul_one, ← hk] at h'
        omega
      · have h' := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hm)
        rw [Int.mul_neg, Int.mul_one, ← hk] at h'
        omega
  rw [hk, hk0, Int.mul_zero]

theorem level_zero {r : Nat} (p : Int) (f : Fin r → Nat)
    (positive : ∀ j, 1 ≤ f j) (d : Vec r) : Level p f 0 d := by
  intro j
  refine ⟨?_, ?_⟩
  · simp
  · intro h
    have := positive j
    omega

theorem level_next {r : Nat} {p : Int} {f : Fin r → Nat}
    {K : Vec r → Prop} (hp : 0 < p) (hs : FilterStep p f K)
    {d : Vec r} (hk : K d) (hb : Small p f d) (t : Nat)
    (hl : Level p f t d) : Level p f (t + 1) d := by
  intro j
  have hd := hs d t hk hl j
  refine ⟨hd, ?_⟩
  intro hf
  by_cases old : f j ≤ t
  · exact (hl j).2 old
  · have eq : f j = t + 1 := by omega
    have bound := hb j
    rw [eq] at bound
    exact bounded_multiple_zero _ _ (Int.pow_pos hp) hd bound.1 bound.2

/-- Repeated active-basis reductions force every bounded residue relation
to vanish.  This proves injectivity of the mixed-radix digit box. -/
theorem mixed_radix_unique {r : Nat} {p : Int} {f : Fin r → Nat}
    {K : Vec r → Prop} (hp : 0 < p) (hs : FilterStep p f K)
    (positive : ∀ j, 1 ≤ f j) {d : Vec r} (hk : K d)
    (hb : Small p f d) : ∀ j, d j = 0 := by
  have levels : ∀ t, Level p f t d := by
    intro t
    induction t with
    | zero => exact level_zero p f positive d
    | succ t ih => exact level_next hp hs hk hb t ih
  intro j
  exact (levels (f j) j).2 (Nat.le_refl _)

/-- A potential upper-face translation relation has one allowed positive
boundary coefficient; all other coefficients remain strictly inside their
mixed-radix differences. -/
def Boundary {r : Nat} (p : Int) (f : Fin r → Nat)
    (axis : Fin r) (d : Vec r) : Prop :=
  0 < d axis ∧ d axis ≤ p ^ f axis ∧
  ∀ j, j ≠ axis → -(p ^ f j) < d j ∧ d j < p ^ f j

theorem boundary_exact {r : Nat} {p : Int} {f : Fin r → Nat}
    {K : Vec r → Prop} (hp : 0 < p) (hs : FilterStep p f K)
    (positive : ∀ j, 1 ≤ f j) {axis : Fin r} {d : Vec r}
    (hk : K d) (hb : Boundary p f axis d) : d axis = p ^ f axis := by
  have pos := hb.1
  have cap := hb.2.1
  by_cases eq : d axis = p ^ f axis
  · exact eq
  · have small : Small p f d := by
      intro j
      by_cases h : j = axis
      · subst j
        have powpos : 0 < p ^ f axis := Int.pow_pos hp
        exact ⟨by omega, by omega⟩
      · exact hb.2.2 j h
    have hz := mixed_radix_unique hp hs positive hk small axis
    omega

/-- Up to but excluding the exceptional axis's expiry, a boundary relation
has the same forced divisibility and expiry rules as an interior relation. -/
theorem boundary_levels {r : Nat} {p : Int} {f : Fin r → Nat}
    {K : Vec r → Prop} (hp : 0 < p) (hs : FilterStep p f K)
    (positive : ∀ j, 1 ≤ f j) {axis : Fin r} {d : Vec r}
    (hk : K d) (hb : Boundary p f axis d) :
    ∀ t, t < f axis → Level p f t d := by
  intro t
  induction t with
  | zero => intro _; exact level_zero p f positive d
  | succ t ih =>
    intro ht j
    have prev := ih (by omega)
    have hd := hs d t hk prev j
    refine ⟨hd, ?_⟩
    intro hf
    have ne : j ≠ axis := by
      intro eq
      subst j
      omega
    by_cases old : f j ≤ t
    · exact (prev j).2 old
    · have eq : f j = t + 1 := by omega
      have bound := hb.2.2 j ne
      rw [eq] at bound
      exact bounded_multiple_zero _ _ (Int.pow_pos hp) hd bound.1 bound.2

/-- Formal version of the active-level argument for a forbidden boundary
lift relation.  The last hypothesis is the lifted p-torsion obstruction:
a kernel relation already divisible by p^f(axis), with a boundary digit,
cannot be a lift relation.  It follows from basis independence at the
previous active level and the strict lift-order hypothesis. -/
theorem boundary_impossible {r : Nat} {p : Int} {f : Fin r → Nat}
    {K L : Vec r → Prop} (hp : 0 < p) (hs : FilterStep p f K)
    (positive : ∀ j, 1 ≤ f j) (lift_residue : ∀ d, L d → K d)
    {axis : Fin r} {d : Vec r}
    (torsion_obstruction : L d → d axis = p ^ f axis →
      (∀ j, p ^ f axis ∣ d j) →
      (∀ j, f j < f axis → d j = 0) → False)
    (hb : Boundary p f axis d) : ¬ L d := by
  intro hlift
  have hk := lift_residue d hlift
  have exactDigit := boundary_exact hp hs positive hk hb
  have ht : f axis - 1 < f axis := by have := positive axis; omega
  have lev := boundary_levels hp hs positive hk hb (f axis - 1) ht
  have hd := hs d (f axis - 1) hk lev
  have eq : f axis - 1 + 1 = f axis := by have := positive axis; omega
  rw [eq] at hd
  apply torsion_obstruction hlift exactDigit hd
  intro j hj
  exact (lev j).2 (by omega)

#print axioms bounded_multiple_zero
#print axioms level_zero
#print axioms level_next
#print axioms mixed_radix_unique
#print axioms boundary_exact
#print axioms boundary_levels
#print axioms boundary_impossible

end MixedRadix120
