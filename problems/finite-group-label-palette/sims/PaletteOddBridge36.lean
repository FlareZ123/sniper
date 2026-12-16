import Lean

namespace PaletteOddBridge36

def bit (x : Bool) : Nat := if x then 1 else 0

def redCount : Nat → (Nat → Bool) → Nat
  | 0, _ => 0
  | n+1, b => redCount n b + bit (b n)

theorem threshold_count (n j : Nat) :
    redCount n (fun i => decide (i < j)) = min n j := by
  induction n with
  | zero => simp [redCount]
  | succ n ih =>
    rw [redCount, ih]
    by_cases h : n < j
    · simp [bit, h, Nat.min_eq_left (Nat.le_of_lt h), Nat.min_eq_left (by omega : n+1 ≤ j)]
    · simp [bit, h, Nat.min_eq_right (by omega : j ≤ n), Nat.min_eq_right (by omega : j ≤ n+1)]

-- A non-leaf vertex has 2*k+2 children and full degree 2*k+3.
inductive Branch where
  | leaf : Branch
  | fork (k : Nat) (children : Fin (2*k+2) → Branch) : Branch

-- The root residue is (full degree-1)/2 + red degree modulo four.
inductive Realizes : Branch → Bool → Nat → Prop where
  | leaf (x : Bool) : Realizes .leaf x (bit x)
  | fork (k : Nat) (children : Fin (2*k+2) → Branch) (x : Bool)
      (b : Nat → Bool) (r : Nat)
      (hr : r = (k+1 + bit x + redCount (2*k+2) b) % 4)
      (q : Fin (2*k+2) → Nat)
      (hn : ∀ i, q i ≠ r)
      (hc : ∀ i, Realizes (children i) (b i.val) (q i)) :
      Realizes (.fork k children) x r

theorem count_for_residue (k : Nat) (x : Bool) (r : Nat) (hr : r = 2 ∨ r = 3) :
    ∃ j ≤ 2*k+2, (k+1+bit x+j)%4 = r := by
  cases k with
  | zero =>
    rcases hr with h|h <;> subst r <;> cases x <;>
      first | exact ⟨0, by decide, by decide⟩ | exact ⟨1, by decide, by decide⟩ | exact ⟨2, by decide, by decide⟩
  | succ k =>
    let j := (r + 4 - ((k+1+1+bit x)%4)) % 4
    have hj : j < 4 := Nat.mod_lt _ (by decide)
    have hb : (k+1+1+bit x)%4 < 4 := Nat.mod_lt _ (by decide)
    refine ⟨j, by omega, ?_⟩
    dsimp [j]
    omega

-- Both 2 and 3 are attainable for every parent-edge bit at every nonleaf.
-- At a leaf the final residue is exactly the parent bit (0 or 1).
theorem branch_support (t : Branch) : ∀ x : Bool,
    (∃ q, q ≠ 2 ∧ Realizes t x q) ∧ (∃ q, q ≠ 3 ∧ Realizes t x q) ∧
    (match t with | .leaf => True | .fork _ _ => Realizes t x 2 ∧ Realizes t x 3) := by
  induction t with
  | leaf =>
    intro x
    exact ⟨⟨bit x, by cases x <;> decide, .leaf x⟩,
           ⟨bit x, by cases x <;> decide, .leaf x⟩, trivial⟩
  | fork k children ih =>
    intro x
    have attain (r : Nat) (hr : r = 2 ∨ r = 3) : Realizes (.fork k children) x r := by
      obtain ⟨j,hj,he⟩ := count_for_residue k x r hr
      let b : Nat → Bool := fun i => decide (i < j)
      have hcount : redCount (2*k+2) b = j := by
        rw [threshold_count, Nat.min_eq_right hj]
      have hchild : ∀ i : Fin (2*k+2), ∃ q, q ≠ r ∧ Realizes (children i) (b i.val) q := by
        intro i
        rcases hr with h|h
        · rw [h]; exact (ih i (b i.val)).1
        · rw [h]; exact (ih i (b i.val)).2.1
      let q := fun i => Classical.choose (hchild i)
      exact Realizes.fork k children x b r (by rw [hcount,he]) q
        (fun i => (Classical.choose_spec (hchild i)).1)
        (fun i => (Classical.choose_spec (hchild i)).2)
    have h2 := attain 2 (Or.inl rfl)
    have h3 := attain 3 (Or.inr rfl)
    exact ⟨⟨3, by decide, h3⟩, ⟨2, by decide, h2⟩, h2, h3⟩

-- Three or more leaves can make either target residue for any fixed offset.
theorem leaf_bundle (k a r : Nat) (hk : k ≥ 3) (hr : r = 2 ∨ r = 3) :
    ∃ j ≤ k, (a+j)%4 = r := by
  let j := (r+4-a%4)%4
  have hj : j < 4 := Nat.mod_lt _ (by decide)
  have ha : a%4 < 4 := Nat.mod_lt _ (by decide)
  refine ⟨j, by omega, ?_⟩
  dsimp [j]
  omega

-- Two bits of a boundary bundle can change its count by two with fixed parity.
theorem flexible_bundle (k p : Nat) (hk : k ≥ 3) (hp : p ≤ 1) :
    p+2 ≤ k ∧ (p+2)%2 = p%2 := by omega

theorem rigid_leaf (d : Nat) : (2*(d-1))%8 = 0 ↔ (d-1)%4 = 0 := by omega

#print axioms threshold_count
#print axioms count_for_residue
#print axioms branch_support
#print axioms leaf_bundle
#print axioms flexible_bundle
#print axioms rigid_leaf
end PaletteOddBridge36
