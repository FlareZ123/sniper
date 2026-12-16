import Std

universe u

namespace SeedCube

variable {V : Type u}

def Disjoint (a b : V × V) : Prop :=
  a.1 ≠ b.1 ∧ a.1 ≠ b.2 ∧ a.2 ≠ b.1 ∧ a.2 ≠ b.2

def IsMatching (adj : V → V → Prop) (k : Nat) (e : Fin k → V × V) : Prop :=
  (∀ i, adj (e i).1 (e i).2) ∧
  (∀ i j, i ≠ j → Disjoint (e i) (e j))

def MatchingBound (adj : V → V → Prop) (ν : Nat) : Prop :=
  ∀ k (e : Fin k → V × V), IsMatching adj k e → k ≤ ν

def Avoiding (adj : V → V → Prop) (avoid : V → Prop) (x y : V) : Prop :=
  adj x y ∧ avoid x ∧ avoid y

theorem path_gives_matching
    (n : Nat) (v : Nat → V) (adj : V → V → Prop)
    (hadj : ∀ i, i + 1 < n → adj (v i) (v (i + 1)))
    (hinj : ∀ i j, i < n → j < n → i ≠ j → v i ≠ v j) :
    ∃ e : Fin (n / 2) → V × V, IsMatching adj (n / 2) e := by
  refine ⟨fun k => (v (2 * k.val), v (2 * k.val + 1)), ?_⟩
  constructor
  · intro k
    have h0 : 2 * k.val < n := by omega
    have h1 : 2 * k.val + 1 < n := by omega
    exact hadj (2 * k.val) (by omega)
  · intro i j hij
    have hijv : i.val ≠ j.val := by
      intro h
      exact hij (Fin.ext h)
    have hi0 : 2 * i.val < n := by omega
    have hi1 : 2 * i.val + 1 < n := by omega
    have hj0 : 2 * j.val < n := by omega
    have hj1 : 2 * j.val + 1 < n := by omega
    have h00 : 2 * i.val ≠ 2 * j.val := by omega
    have h01 : 2 * i.val ≠ 2 * j.val + 1 := by omega
    have h10 : 2 * i.val + 1 ≠ 2 * j.val := by omega
    have h11 : 2 * i.val + 1 ≠ 2 * j.val + 1 := by omega
    exact ⟨hinj _ _ hi0 hj0 h00, hinj _ _ hi0 hj1 h01,
      hinj _ _ hi1 hj0 h10, hinj _ _ hi1 hj1 h11⟩

theorem path_length_le_two_matching_add_one
    (n ν : Nat) (v : Nat → V) (adj : V → V → Prop)
    (hadj : ∀ i, i + 1 < n → adj (v i) (v (i + 1)))
    (hinj : ∀ i j, i < n → j < n → i ≠ j → v i ≠ v j)
    (hν : MatchingBound adj ν) :
    n ≤ 2 * ν + 1 := by
  obtain ⟨e, he⟩ := path_gives_matching n v adj hadj hinj
  have hcard : n / 2 ≤ ν := hν (n / 2) e he
  omega

/-- Deleting a prefix of r vertices leaves a path on n-r vertices
    in the induced graph avoiding those prefix vertices. -/
theorem path_after_prefix_bound
    (n r ν : Nat) (hr : r ≤ n) (v : Nat → V) (adj : V → V → Prop)
    (hadj : ∀ i, i + 1 < n → adj (v i) (v (i + 1)))
    (hinj : ∀ i j, i < n → j < n → i ≠ j → v i ≠ v j)
    (hν : MatchingBound (Avoiding adj (fun x => ∀ j, j < r → x ≠ v j)) ν) :
    n ≤ 2 * ν + r + 1 := by
  let avoid : V → Prop := fun x => ∀ j, j < r → x ≠ v j
  let adj' : V → V → Prop := Avoiding adj avoid
  let w : Nat → V := fun i => v (r + i)
  have havoid : ∀ i, i < n - r → avoid (w i) := by
    intro i hi j hj
    change v (r + i) ≠ v j
    apply hinj (r + i) j
    · omega
    · omega
    · omega
  have htail : ∀ i, i + 1 < n - r → adj' (w i) (w (i + 1)) := by
    intro i hi
    refine ⟨?_, havoid i (by omega), havoid (i + 1) (by omega)⟩
    change adj (v (r + i)) (v (r + i + 1))
    apply hadj (r + i)
    omega
  have hinjTail : ∀ i j, i < n - r → j < n - r → i ≠ j → w i ≠ w j := by
    intro i j hi hj hij
    change v (r + i) ≠ v (r + j)
    apply hinj (r + i) (r + j) <;> omega
  have htailBound := path_length_le_two_matching_add_one (n - r) ν w adj' htail hinjTail hν
  omega

theorem additional_moves_after_prefix
    (n r ν : Nat) (hr : r ≤ n) (v : Nat → V) (adj : V → V → Prop)
    (hadj : ∀ i, i + 1 < n → adj (v i) (v (i + 1)))
    (hinj : ∀ i j, i < n → j < n → i ≠ j → v i ≠ v j)
    (hν : MatchingBound (Avoiding adj (fun x => ∀ j, j < r → x ≠ v j)) ν) :
    n + 1 ≤ 2 * ν + r + 2 := by
  have h := path_after_prefix_bound n r ν hr v adj hadj hinj hν
  omega

#print axioms SeedCube.path_gives_matching
#print axioms SeedCube.path_length_le_two_matching_add_one
#print axioms SeedCube.path_after_prefix_bound
#print axioms SeedCube.additional_moves_after_prefix


/-- The internal vertices of a simple path with fixed endpoints form a path
    in the graph with both endpoints deleted. Alternating internal edges
    give a matching, hence k <= 2 * nu(B \\ {a,b}) + 1. -/
theorem internal_path_matching_bound
    (k ν : Nat) (v : Nat → V) (adj : V → V → Prop) (a b : V)
    (hadj : ∀ i, i + 1 < k → adj (v (i + 1)) (v (i + 2)))
    (hinj : ∀ i j, i < k → j < k → i ≠ j → v (i + 1) ≠ v (j + 1))
    (havoid : ∀ i, i < k → v (i + 1) ≠ a ∧ v (i + 1) ≠ b)
    (hν : MatchingBound (Avoiding adj (fun x => x ≠ a ∧ x ≠ b)) ν) :
    k ≤ 2 * ν + 1 := by
  let avoid : V → Prop := fun x => x ≠ a ∧ x ≠ b
  let adj' : V → V → Prop := Avoiding adj avoid
  let w : Nat → V := fun i => v (i + 1)
  have htail : ∀ i, i + 1 < k → adj' (w i) (w (i + 1)) := by
    intro i hi
    exact ⟨hadj i hi, havoid i (by omega), havoid (i + 1) (by omega)⟩
  have hinjTail : ∀ i j, i < k → j < k → i ≠ j → w i ≠ w j := by
    intro i j hi hj hij
    change v (i + 1) ≠ v (j + 1)
    exact hinj i j hi hj hij
  exact path_length_le_two_matching_add_one k ν w adj' htail hinjTail hν

#print axioms SeedCube.internal_path_matching_bound


/-- Delete the left endpoint of a simple segment. The remaining k+1 vertices
    form a path in the graph with that endpoint removed, so k <= 2 nu. -/
theorem internal_path_matching_bound_avoid_left
    (k ν : Nat) (v : Nat → V) (adj : V → V → Prop) (a : V)
    (hadj : ∀ i, i < k → adj (v (i + 1)) (v (i + 2)))
    (hinj : ∀ i j, i < k + 1 → j < k + 1 → i ≠ j → v (i + 1) ≠ v (j + 1))
    (havoid : ∀ i, i < k + 1 → v (i + 1) ≠ a)
    (hν : MatchingBound (Avoiding adj (fun x => x ≠ a)) ν) :
    k ≤ 2 * ν := by
  let avoid : V → Prop := fun x => x ≠ a
  let adj' : V → V → Prop := Avoiding adj avoid
  let w : Nat → V := fun i => v (i + 1)
  have htail : ∀ i, i + 1 < k + 1 → adj' (w i) (w (i + 1)) := by
    intro i hi
    exact ⟨hadj i (by omega), havoid i (by omega), havoid (i + 1) (by omega)⟩
  have hinjTail : ∀ i j, i < k + 1 → j < k + 1 → i ≠ j → w i ≠ w j := by
    intro i j hi hj hij
    change v (i + 1) ≠ v (j + 1)
    exact hinj i j hi hj hij
  have hbound := path_length_le_two_matching_add_one (k + 1) ν w adj' htail hinjTail hν
  omega

/-- Symmetric endpoint deletion: retain the path from the left endpoint
    through the internal vertices after deleting its right endpoint. -/
theorem internal_path_matching_bound_avoid_right
    (k ν : Nat) (v : Nat → V) (adj : V → V → Prop) (b : V)
    (hadj : ∀ i, i < k → adj (v i) (v (i + 1)))
    (hinj : ∀ i j, i < k + 1 → j < k + 1 → i ≠ j → v i ≠ v j)
    (havoid : ∀ i, i < k + 1 → v i ≠ b)
    (hν : MatchingBound (Avoiding adj (fun x => x ≠ b)) ν) :
    k ≤ 2 * ν := by
  let avoid : V → Prop := fun x => x ≠ b
  let adj' : V → V → Prop := Avoiding adj avoid
  have htail : ∀ i, i + 1 < k + 1 → adj' (v i) (v (i + 1)) := by
    intro i hi
    exact ⟨hadj i (by omega), havoid i (by omega), havoid (i + 1) (by omega)⟩
  have hinjTail : ∀ i j, i < k + 1 → j < k + 1 → i ≠ j → v i ≠ v j := by
    intro i j hi hj hij
    exact hinj i j hi hj hij
  have hbound := path_length_le_two_matching_add_one (k + 1) ν v adj' htail hinjTail hν
  omega

#print axioms SeedCube.internal_path_matching_bound_avoid_left
#print axioms SeedCube.internal_path_matching_bound_avoid_right
