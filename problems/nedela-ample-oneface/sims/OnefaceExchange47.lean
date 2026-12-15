import Std

/-! Exact parity core of the single-alternative one-face characterization.
The graph-theoretic identification of the changed cotree components with these
lists is proved in the accompanying manuscript, not assumed as a Lean graph
theorem. The finite diagnostic independently checks actual spanning trees and
rotation systems on multigraphs with distinct edge occurrences. -/
namespace OnefaceExchange47

def oddCount : List Nat → Nat
  | [] => 0
  | a :: xs => a % 2 + oddCount xs

def heavyOdd (xs : List Nat) : Prop := ∃ a ∈ xs, 3 ≤ a ∧ a % 2 = 1

def typeI (xs : List Nat) : Prop := oddCount xs = 0 ∧ ∃ a ∈ xs, 4 ≤ a

def typeII (xs : List Nat) : Prop := oddCount xs = 2 ∧ heavyOdd xs

theorem oddCount_append (xs ys : List Nat) :
    oddCount (xs ++ ys) = oddCount xs + oddCount ys := by
  induction xs with
  | nil => simp [oddCount]
  | cons a xs ih => simp [oddCount, ih, Nat.add_assoc]

theorem sum_parity (xs : List Nat) : xs.sum % 2 = oddCount xs % 2 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.sum_cons, oddCount]
    omega

theorem zero_odd_all_even {xs : List Nat} (h : oddCount xs = 0) :
    ∀ a ∈ xs, a % 2 = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [oddCount] at h
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · omega
    · exact ih (by omega) b hb

/-- Attaching a removable pair merges arbitrary absorbed components into one
new component with three additional edges. The old cotree has exactly one odd
component. The new cotree is Type I if it absorbs that odd component, Type II
otherwise. The components outside the absorbed ones retain their edge counts. -/
theorem attach_pair (absorbed rest : List Nat)
    (h : oddCount (absorbed ++ rest) = 1) :
    typeI ((absorbed.sum + 3) :: rest) ∨ typeII ((absorbed.sum + 3) :: rest) := by
  rw [oddCount_append] at h
  have hp := sum_parity absorbed
  by_cases ha : oddCount absorbed = 0
  · right
    have ho : (absorbed.sum + 3) % 2 = 1 := by omega
    constructor
    · simp [oddCount, ho] at *
      omega
    · exact ⟨absorbed.sum+3, by simp, by omega, ho⟩
  · left
    have ho : (absorbed.sum + 3) % 2 = 0 := by omega
    constructor
    · simp [oddCount, ho]
      omega
    · exact ⟨absorbed.sum+3, by simp, by omega⟩

/-- Remove an internal adjacent leaf pair from an even heavy component. -/
theorem remove_typeI (a : Nat) (rest : List Nat)
    (ha : 4 ≤ a) (he : a % 2 = 0) (hr : oddCount rest = 0) :
    oddCount ((a-3) :: rest) = 1 := by
  simp [oddCount, hr]
  omega

/-- Remove the analogous pair from one heavy odd component of a Type II cotree. -/
theorem remove_typeII (a : Nat) (rest : List Nat)
    (ha : 3 ≤ a) (he : a % 2 = 1) (hr : oddCount (a :: rest) = 2) :
    oddCount ((a-3) :: rest) = 1 := by
  simp only [oddCount] at hr ⊢
  omega

/-- The selected cotree path x0...xL has even length L≥4. If the tree neighbor
of x2 is outside {x0,x1}, remove x1x2 from cotree, and add the old tree edge
incident to x2. The right even component merges with an additional even
component of edge count b (possibly b=0 when no distinct component is merged).
The left single-edge component is unaffected. -/
theorem path_parent_elsewhere (L b : Nat) (rest : List Nat)
    (hL : 4 ≤ L) (he : L % 2 = 0) (hb : b % 2 = 0)
    (hr : oddCount rest = 0) :
    typeII (1 :: (L-2+b+1) :: rest) := by
  have hodd : (L-2+b+1) % 2 = 1 := by omega
  constructor
  · simp [oddCount, hodd, hr]
  · exact ⟨L-2+b+1, by simp, by omega, hodd⟩

/-- If the tree neighbor is x0, remove x2x3 from cotree and add x0x2.
The initial two-edge piece becomes a triangle; the terminal piece has L−3
edges. Both are odd, including the boundary L=4. -/
theorem path_parent_first (L : Nat) (rest : List Nat)
    (hL : 4 ≤ L) (he : L % 2 = 0) (hr : oddCount rest = 0) :
    typeII (3 :: (L-3) :: rest) := by
  have hodd : (L-3) % 2 = 1 := by omega
  constructor
  · simp [oddCount, hodd, hr]
  · exact ⟨3, by simp, by omega, by decide⟩

/-- For an even cotree cycle, delete one cycle edge; choose the replacement
old tree edge with both endpoints outside the cycle. It joins zero, one or two
other even components, with total edge count b. -/
theorem cycle_exchange (L b : Nat) (rest : List Nat)
    (hL : 4 ≤ L) (he : L % 2 = 0) (hb : b % 2 = 0)
    (hr : oddCount rest = 0) :
    typeII ((L-1) :: (b+1) :: rest) := by
  have hodd : (L-1) % 2 = 1 := by omega
  have hodd' : (b+1) % 2 = 1 := by omega
  constructor
  · simp [oddCount, hodd, hodd', hr]
  · exact ⟨L-1, by simp, by omega, hodd⟩

/-- A cubic vertex of cotree degree two is a tree leaf. -/
theorem internal_cotree_leaf (td cd : Nat) (h : td + cd = 3) (hc : cd = 2) : td = 1 := by omega

/-- All four consecutive leaves of a cotree cycle cannot have equal tree
neighbors: the common neighbor would require four distinct edge incidences. -/
theorem different_adjacent_parent (p0 p1 p2 p3 : Nat)
    (hcap : ¬ (p0 = p1 ∧ p0 = p2 ∧ p0 = p3)) :
    p0 ≠ p1 ∨ p1 ≠ p2 ∨ p2 ≠ p3 := by
  by_cases h01 : p0 = p1
  · by_cases h12 : p1 = p2
    · by_cases h23 : p2 = p3
      · exact False.elim (hcap ⟨h01, h01.trans h12, h01.trans (h12.trans h23)⟩)
      · exact Or.inr (Or.inr h23)
    · exact Or.inr (Or.inl h12)
  · exact Or.inl h01

/-- A cubic loopless adjacent-pair deletion consumes five edges and two
vertices. The Betti number decreases by three when the remainder is connected. -/
theorem betti_delete (m n : Nat) (hn : 2 ≤ n)
    (hβ : n+3 ≤ m) :
    (m-5)-(n-2)+1 = (m-n+1)-3 := by omega

#print axioms oddCount_append
#print axioms sum_parity
#print axioms zero_odd_all_even
#print axioms attach_pair
#print axioms remove_typeI
#print axioms remove_typeII
#print axioms path_parent_elsewhere
#print axioms path_parent_first
#print axioms cycle_exchange
#print axioms internal_cotree_leaf
#print axioms different_adjacent_parent
#print axioms betti_delete
end OnefaceExchange47
