import Std
namespace ParityForest52

inductive Color where
  | zero | a | b | c
  deriving DecidableEq, Repr
open Color

def add : Color → Color → Color
  | zero, x | x, zero => x
  | a,a | b,b | c,c => zero
  | a,b | b,a => c
  | a,c | c,a => b
  | b,c | c,b => a

def children : Color → Color × Color
  | zero => (a,a)
  | a => (b,c)
  | b => (a,c)
  | c => (a,b)

def parity : Color → Nat → Nat
  | zero, _ => 0
  | a, 0 | a, 2 | b, 1 | b, 2 | c, 0 | c, 1 => 1
  | _, _ => 0

theorem children_add (x : Color) :
    add (children x).1 (children x).2 = x := by cases x <;> decide

theorem children_nonzero (x : Color) :
    (children x).1 ≠ zero ∧ (children x).2 ≠ zero := by cases x <;> decide

theorem two_parities (x : Color) (hx : x ≠ zero) :
    parity x 0 + parity x 1 + parity x 2 = 2 := by
  cases x <;> simp_all [parity]

theorem parity_add (x y : Color) (i : Nat) (hi : i < 3) :
    parity (add x y) i = (parity x i + parity y i) % 2 := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases h with rfl | rfl | rfl <;> cases x <;> cases y <;> decide

inductive Tree where
  | leaf
  | node (left right : Tree)

def total : Tree → Color → Color
  | .leaf, x => x
  | .node l r, x => add (total l (children x).1) (total r (children x).2)

theorem tree_total (t : Tree) (x : Color) : total t x = x := by
  induction t generalizing x with
  | leaf => rfl
  | node l r ihl ihr => simp only [total, ihl, ihr, children_add]

theorem three_join_cut (c odd1 odd2 odd3 q1 q2 q3 : Nat)
    (hc : odd1 + odd2 + odd3 = 2*c)
    (h1 : odd1 ≤ 2*q1) (h2 : odd2 ≤ 2*q2) (h3 : odd3 ≤ 2*q3) :
    c ≤ q1 + q2 + q3 := by omega

theorem improved_pair_bound (ell w d b : Nat)
    (hell : ell ≤ d+1) (hw : w≤3*d) (hb : b+1≤ell+w) : b≤4*d := by omega

theorem connected_pair_bound (ell w d b : Nat)
    (hell : ell≤2*d+1) (hw : w≤3*d) (hb : b+1≤ell+w) : b≤5*d := by omega

-- At a binary merger, each odd parent uses at least one even child.
-- Here fractions have been cleared using a common denominator.
theorem odd_parent_bound (p00 p01 p11 : Nat) :
    (p01+2*p11)+p01≤2*(p00+p01+p11) := by omega

-- Telescoping the normalized ultrametric cut inequalities yields this
-- scalar endpoint estimate (scale is a common denominator).
theorem ultrametric_bound (h scale x0 middle : Nat)
    (hx : x0≤scale) (hs : 2*x0+3*middle≤2*h*scale) :
    3*(2*x0+middle)≤(2*h+4)*scale := by
  rw [Nat.add_mul, Nat.mul_add]
  omega

#print axioms children_add
#print axioms children_nonzero
#print axioms two_parities
#print axioms parity_add
#print axioms tree_total
#print axioms three_join_cut
#print axioms improved_pair_bound
#print axioms connected_pair_bound
#print axioms odd_parent_bound
#print axioms ultrametric_bound
end ParityForest52
