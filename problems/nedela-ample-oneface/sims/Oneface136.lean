import Std

namespace Oneface136

-- Extend a tree after deleting a simply adjacent pair. The new
-- three-edge cotree path merges k old odd components, 0 <= k <= 2.
-- d is the old odd-component count and e the new odd-component count.
def extension (d k : Nat) : Nat := d-k + (k+3)%2

theorem extension_bound (d k : Nat) (hk : k <= 2) (hkd : k <= d) :
    extension d k <= d+1 := by
  unfold extension
  omega

theorem extension_cases (d k : Nat) (hk : k <= 2) (hkd : k <= d) :
    ((k+3)%2=1 ∧ extension d k-1 <= d) ∨
    ((k+3)%2=0 ∧ extension d k+1=d) := by
  unfold extension
  omega

-- Choosing an interior edge of a heavy cotree component removes exactly
-- three consecutive edges and flips the parity. The zero-length residual
-- component contributes zero to the odd count.
theorem deletion_parity (size : Nat) (h : 3 <= size) :
    (size-3)%2 = 1-size%2 := by omega

theorem deletion_count_odd (d size : Nat) (h : 3 <= size)
    (ho : size%2=1) : d-1+(size-3)%2=d-1 := by omega

theorem deletion_count_even (d size : Nat) (h : 3 <= size)
    (he : size%2=0) : d+(size-3)%2=d+1 := by omega

-- Abstract exact minimum characterization, including nonattainment
-- (empty feasible sets). This isolates the min argument from the graph
-- facts about heavy components and spanning-tree extension.
theorem equivalent_upper_bounds (P Q : Nat → Prop)
    (forward : ∀ x, P x → ∃ y, Q y ∧ y <= x)
    (backward : ∀ y, Q y → ∃ x, P x ∧ x <= y) (B : Nat) :
    (∃ x, P x ∧ x <= B) ↔ (∃ y, Q y ∧ y <= B) := by
  constructor
  · intro ⟨x,hx,hb⟩
    obtain ⟨y,hy,hle⟩ := forward x hx
    exact ⟨y,hy, by omega⟩
  · intro ⟨y,hy,hb⟩
    obtain ⟨x,hx,hle⟩ := backward y hy
    exact ⟨x,hx,by omega⟩

-- All spanning-tree odd counts have the same parity as the deficiency x.
-- A heavy component can improve the pair-deletion bound to x+1 iff it is
-- in an optimal tree, or it is odd in a tree of deficiency x+2.
theorem near_optimal_odd (x d : Nat) (hx : x <= d)
    (hp : d%2=x%2) (hd : 1 <= d) :
    d-1 <= x+1 ↔ d=x ∨ d=x+2 := by omega

theorem near_optimal_even (x d : Nat) (hx : x <= d) :
    d+1 <= x+1 ↔ d=x := by omega

theorem optimal_odd (x d : Nat) (hd : 1 <= d) :
    d-1+1=x ↔ d=x := by omega

-- Genus drop after removing two adjacent cubic vertices (Betti drop 3).
-- We formulate the parity-adjusted identity without division.
theorem genus_drop (beta x b y g h : Nat)
    (hb : beta=b+3) (hg : 2*g+x=beta) (hh : 2*h+y=b)
    (hy : x <= y+1) : h+1 <= g ∧ 2*g+x=2*h+y+3 := by omega

-- Order lower bounds: one-face non-dipole core has h >= 6;
-- each marked edge forces at least four new vertices, one in the block
-- and a branch of at least three. Equality is exact.
theorem marked_order (n h m : Nat) (hh : 6 <= h) (hm : 2 <= m)
    (hn : h+4*m <= n) : 14 <= n := by omega

theorem marked_order_eq (h m : Nat) (hh : 6 <= h) (hm : 2 <= m)
    (hn : h+4*m <= 14) : h=6 ∧ m=2 := by omega

theorem tight_order (n h m : Nat) (hh : 6 <= h) (hm : 4 <= m)
    (hn : h+4*m <= n) : 22 <= n := by omega

theorem tight_order_eq (h m : Nat) (hh : 6 <= h) (hm : 4 <= m)
    (hn : h+4*m <= 22) : h=6 ∧ m=4 := by omega

-- With a single incident bridge the branch has (s+1)/2 cotree edges;
-- even Betti number enforces s == 3 mod 4.
theorem even_branch (s b : Nat) (hb : 2*b=s+1) (he : b%2=0) :
    3 <= s ∧ s%4=3 := by omega

#print axioms extension_bound
#print axioms extension_cases
#print axioms deletion_parity
#print axioms deletion_count_odd
#print axioms deletion_count_even
#print axioms equivalent_upper_bounds
#print axioms near_optimal_odd
#print axioms near_optimal_even
#print axioms optimal_odd
#print axioms genus_drop
#print axioms marked_order
#print axioms marked_order_eq
#print axioms tight_order
#print axioms tight_order_eq
#print axioms even_branch
end Oneface136
