import Std

namespace TernaryWinding128

-- The six nonconstant binary triples in cyclic single-bit-flip order.
def pat (k : Nat) : Nat := #[1,3,2,6,4,5][k % 6]!
def bit (k i : Nat) : Bool := (pat k / 2^i) % 2 == 1

theorem three_consecutive_have_constant_bit :
    ∀ k : Fin 6, ∃ i : Fin 3,
      bit k.val i.val = bit (k.val+1) i.val ∧
      bit (k.val+1) i.val = bit (k.val+2) i.val := by decide

-- Descending order, ties broken by the cyclic orientation 012,120,201.
-- The six labels in order are 012,102,120,210,201,021.
def label (a b c : Int) : Nat :=
  if a ≥ b ∧ b ≥ c then 0
  else if b ≥ c ∧ c ≥ a then 2
  else if c ≥ a ∧ a ≥ b then 4
  else if b > a ∧ a > c then 1
  else if c > b ∧ b > a then 3
  else 5

def separated (a b c : Int) : Prop :=
  a-b ≥ 3 ∨ b-a ≥ 3 ∨ a-c ≥ 3 ∨ c-a ≥ 3 ∨ b-c ≥ 3 ∨ c-b ≥ 3

def near (a b : Int) : Prop := -1 ≤ b-a ∧ b-a ≤ 1

def adjacent (i j : Nat) : Prop := i=j ∨ (i+1)%6=j ∨ (j+1)%6=i

theorem rotate_label (a b c : Int) (h : separated a b c) :
    label b c a = (label a b c + 4) % 6 := by
  unfold label separated at *
  repeat first | omega | split

theorem near_labels (a b c a' b' c' : Int) (h : separated a b c)
    (ha : near a a') (hb : near b b') (hc : near c c') :
    adjacent (label a b c) (label a' b' c') := by
  unfold label separated near adjacent at *
  repeat first | omega | split

-- A loop of at most four short oriented edges cannot wind around the hexagon.
theorem short_loop_zero (a b c d : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (hc : -1 ≤ c ∧ c ≤ 1) (hd : -1 ≤ d ∧ d ≤ 1)
    (h : (a+b+c+d) % 6 = 0) : a+b+c+d=0 := by omega

theorem equivariant_edge_difference (a b c d : Int)
    (h1 : near a b) (h2 : near c d)
    (h3 : (c-a)%6=4) (h4 : (d-b)%6=4) : d-b=c-a := by
  unfold near at *
  omega

-- This connectedness formulation is equivalent to ordinary graph connectedness.
def Connected {X : Type} (E : X → X → Prop) : Prop :=
  ∀ g : X → Int, (∀ x y, E x y → g x = g y) → ∀ x y, g x = g y

-- If an integer lift has short edges, cyclic equivariance by a nonzero rotation
-- is impossible on any connected graph with an edge-preserving order-three map.
theorem no_equivariant_integer_lift {X : Type} (x0 : X) (E : X → X → Prop)
    (conn : Connected E) (r : X → X) (hr : ∀ x, r (r (r x)) = x)
    (pres : ∀ x y, E x y → E (r x) (r y))
    (h : X → Int) (short : ∀ x y, E x y → near (h x) (h y)) :
    ¬ (∀ x, (h (r x)-h x)%6=4) := by
  intro shift
  let g : X → Int := fun x => h (r x)-h x
  have edge : ∀ x y, E x y → g x = g y := by
    intro x y he
    exact (equivariant_edge_difference (h x) (h y) (h (r x)) (h (r y))
      (short x y he) (short (r x) (r y) (pres x y he)) (shift x) (shift y)).symm
  have h1 := conn g edge x0 (r x0)
  have h2 := conn g edge x0 (r (r x0))
  dsimp [g] at h1 h2
  rw [hr x0] at h2
  have hz : h (r x0)-h x0=0 := by omega
  have hs := shift x0
  omega

#print axioms three_consecutive_have_constant_bit
#print axioms rotate_label
#print axioms near_labels
#print axioms short_loop_zero
#print axioms equivariant_edge_difference
#print axioms no_equivariant_integer_lift
end TernaryWinding128
