import Std

namespace BoundaryRigidity69

/-- A maximizing subset can be descended to the empty set if every
    nonempty maximizing subset has a strictly smaller maximizing subset. -/
theorem maximum_descends {B : Type} (rank : B → Nat) (Y : B → Nat) (M : Nat)
    (hzero : ∀ b, rank b = 0 → Y b = 0)
    (hstep : ∀ b, 0 < rank b → Y b = M →
      ∃ c, rank c < rank b ∧ Y c = M) :
    ∀ b, Y b = M → M = 0 := by
  have h : ∀ n : Nat, ∀ b, rank b = n → Y b = M → M = 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b hb hM
      by_cases hz : n = 0
      · have hy := hzero b (by omega)
        omega
      · obtain ⟨c, hc, hMc⟩ := hstep b (by omega) hM
        exact ih (rank c) (by omega) c rfl hMc
  exact fun b hM => h (rank b) b rfl hM

/-- One step of the quantitative descent, after multiplying all normalized
    rational counts by a common denominator and choosing an integer C. -/
theorem gap_step (M y t a C : Nat) (hy : y ≤ M) (ht : t ≤ y)
    (_ha : 1 ≤ a) (hC : 1 + a ≤ C)
    (h : y - t ≤ a * (M-y)) : M-t ≤ C*(M-y) := by
  have e : M-t = (M-y)+(y-t) := by omega
  rw [e]
  calc
    (M-y)+(y-t) ≤ (M-y)+a*(M-y) := Nat.add_le_add_left h _
    _ = (1+a)*(M-y) := by rw [Nat.add_mul, Nat.one_mul]
    _ ≤ C*(M-y) := Nat.mul_le_mul_right _ hC

/-- The gap to the global maximum grows by at most C at each descent.
    The rank-zero gap is M, yielding an explicit positive stability constant. -/
theorem descent_bound {B : Type} (rank : B → Nat) (gap : B → Nat)
    (M C : Nat) (hC : 1 ≤ C)
    (hzero : ∀ b, rank b = 0 → M ≤ gap b)
    (hstep : ∀ b, 0 < rank b → ∃ c, rank c < rank b ∧ gap c ≤ C*gap b) :
    ∀ b, M ≤ C^(rank b)*gap b := by
  have h : ∀ n : Nat, ∀ b, rank b = n → M ≤ C^n*gap b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro b hb
      by_cases hz : n=0
      · have hz' : rank b = 0 := hb.trans hz
        rw [hz]
        simpa using hzero b hz'
      · obtain ⟨c, hc, hg⟩ := hstep b (by omega)
        have h1 := ih (rank c) (by omega) c rfl
        calc
          M ≤ C^(rank c)*gap c := h1
          _ ≤ C^(rank c)*(C*gap b) := Nat.mul_le_mul_left _ hg
          _ = C^(rank c+1)*gap b := by rw [Nat.pow_succ, Nat.mul_assoc]
          _ ≤ C^n*gap b := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by omega) (by omega))
  exact fun b => h (rank b) b rfl

/-- With exact singleton rates, equality of a two-vertex avoidance count
    at the adjacent independent-set polynomial forces zero joint hits. -/
theorem edge_rigidity (z hu hv joint f pu pv : Int)
    (h1 : hu ≤ pu) (h2 : hv ≤ pv) (hj : 0 ≤ joint)
    (hf : f = z - hu - hv + joint) (he : f = z - pu - pv) :
    hu = pu ∧ hv = pv ∧ joint = 0 := by omega

/-- General robust arc overlap arithmetic at pair-palette size r=4s+2.
    Two adjacent robust arcs for the same pair give incompatible demands. -/
theorem repeated_robust_pair (t r a b : Nat) (hr : r = 2*t+2)
    (ha : a ≤ t*r) (hb : b ≤ t*r)
    (h1 : (t+1)*b ≥ (t+1)*r + t*a)
    (h2 : (t+1)*a ≥ (t+1)*r + t*b) : False := by
  have h1' : t*b+b ≥ (t+1)*r+t*a := by
    simpa [Nat.add_mul] using h1
  have h2' : t*a+a ≥ (t+1)*r+t*b := by
    simpa [Nat.add_mul] using h2
  have he : (t+1)*r=t*r+r := by rw [Nat.add_mul,Nat.one_mul]
  rw [he] at h1' h2'
  omega

end BoundaryRigidity69
#print axioms BoundaryRigidity69.maximum_descends
#print axioms BoundaryRigidity69.gap_step
#print axioms BoundaryRigidity69.descent_bound
#print axioms BoundaryRigidity69.edge_rigidity
#print axioms BoundaryRigidity69.repeated_robust_pair
