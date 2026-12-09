import Std

namespace SlowMatching108

-- These are literal mutually inverse permutations of natural indices. Outside
-- [i,j] they are the identity; inside they rotate one place.
def up (i j x : Nat) : Nat :=
  if x = i then j else if i < x ∧ x ≤ j then x-1 else x

def down (i j x : Nat) : Nat :=
  if x = j then i else if i ≤ x ∧ x < j then x+1 else x

theorem down_up (i j x : Nat) (h : i ≤ j) : down i j (up i j x) = x := by
  unfold up down
  repeat' split
  all_goals omega

theorem up_down (i j x : Nat) (h : i ≤ j) : up i j (down i j x) = x := by
  unfold up down
  repeat' split
  all_goals omega

theorem up_range (i j x n : Nat) (hj : j < n) (hx : x < n) : up i j x < n := by
  unfold up
  repeat' split
  all_goals omega

theorem down_range (i j x n : Nat) (hi : i < n) (hj : j < n) (hx : x < n) : down i j x < n := by
  unfold down
  repeat' split
  all_goals omega

theorem up_edge (G : Nat → Nat → Prop) (i j x n : Nat)
    (_hi : i ≤ j) (_hj : j < n) (hx : x < n)
    (diag : ∀ z, z < n → G z z)
    (adj : ∀ z, z+1 < n → G (z+1) z)
    (edge : G i j) : G x (up i j x) := by
  unfold up
  split
  · rename_i heq
    simpa [heq] using edge
  · split
    · rename_i hh
      have he : x-1+1=x := by omega
      simpa [he] using adj (x-1) (by omega)
    · exact diag x hx

theorem down_edge (G : Nat → Nat → Prop) (i j x n : Nat)
    (_hi : i ≤ j) (hj : j < n) (hx : x < n)
    (diag : ∀ z, z < n → G z z)
    (adj : ∀ z, z+1 < n → G z (z+1))
    (edge : G j i) : G x (down i j x) := by
  unfold down
  split
  · rename_i heq
    simpa [heq] using edge
  · split
    · exact adj x (by omega)
    · exact diag x hx

-- Every edge extends to a perfect matching of the n-by-n relation whenever
-- the diagonal and both immediate-neighbor directions are present.
theorem every_edge_extends (G : Nat → Nat → Prop) (n i j : Nat)
    (hi : i<n) (hj : j<n) (edge : G i j)
    (diag : ∀ z, z<n → G z z)
    (lower : ∀ z, z+1<n → G (z+1) z)
    (upper : ∀ z, z+1<n → G z (z+1)) :
    ∃ p q : Nat → Nat, p i=j ∧
      (∀ x, x<n → p x<n ∧ q x<n ∧ G x (p x)) ∧
      (∀ x, q (p x)=x ∧ p (q x)=x) := by
  by_cases h : i≤j
  · refine ⟨up i j, down i j, by simp [up], ?_, ?_⟩
    · intro x hx
      exact ⟨up_range i j x n hj hx, down_range i j x n hi hj hx,
        up_edge G i j x n h hj hx diag lower edge⟩
    · intro x
      exact ⟨down_up i j x h, up_down i j x h⟩
  · have h' : j≤i := by omega
    refine ⟨down j i, up j i, by simp [down], ?_, ?_⟩
    · intro x hx
      exact ⟨down_range j i x n hj hi hx, up_range j i x n hi hx,
        down_edge G j i x n h' hi hx diag upper edge⟩
    · intro x
      exact ⟨up_down j i x h', down_up j i x h'⟩

-- Simultaneous disjoint swaps between a chosen interval of indices and its
-- translate by d; all other indices are fixed. This is the exact finite
-- matching used in the arbitrary-slow-decay construction.
def swapBand (l u d x : Nat) : Nat :=
  if l ≤ x ∧ x < u then x+d
  else if l+d ≤ x ∧ x < u+d then x-d
  else x

theorem swapBand_involutive (l u d x : Nat) (h : u ≤ l+d) :
    swapBand l u d (swapBand l u d x)=x := by
  unfold swapBand
  repeat' split
  all_goals omega

theorem swapBand_range (l u d x n : Nat) (h : u+d≤n) (hx : x<n) :
    swapBand l u d x<n := by
  unfold swapBand
  repeat' split
  all_goals omega

theorem swapBand_allowed (G : Nat → Nat → Prop) (l u d x n : Nat)
    (_h : u≤l+d) (_h' : u+d≤n) (hx : x<n)
    (diag : ∀ z, z<n → G z z)
    (forward : ∀ z, l≤z → z<u → G z (z+d))
    (backward : ∀ z, l≤z → z<u → G (z+d) z) :
    G x (swapBand l u d x) := by
  unfold swapBand
  split
  · rename_i hz
    exact forward x hz.1 hz.2
  · split
    · rename_i hz
      have he : x-d+d=x := by omega
      simpa [he] using backward (x-d) (by omega) (by omega)
    · exact diag x hx

theorem swapBand_marked (l u d x : Nat) (hl : l≤x) (hu : x<u) :
    swapBand l u d x=x+d := by simp [swapBand,hl,hu]

#print axioms down_up
#print axioms up_down
#print axioms up_range
#print axioms down_range
#print axioms up_edge
#print axioms down_edge
#print axioms every_edge_extends
#print axioms swapBand_involutive
#print axioms swapBand_range
#print axioms swapBand_allowed
#print axioms swapBand_marked

end SlowMatching108
