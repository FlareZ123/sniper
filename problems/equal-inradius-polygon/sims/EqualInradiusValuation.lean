import Lean

namespace EqualInradiusValuation

inductive Color where
  | a | b | c
  deriving DecidableEq, Repr
open Color

def ab : Color → Color → Bool
  | a, b => true
  | b, a => true
  | _, _ => false

def xor (x y : Bool) : Bool := x != y

theorem triangle_odd (x y z : Color) :
    xor (xor (ab x y) (ab y z)) (ab z x) = true ↔
      x ≠ y ∧ y ≠ z ∧ z ≠ x := by
  cases x <;> cases y <;> cases z <;> decide

theorem two_color_coboundary (p q x y z : Color)
    (hx : x = p ∨ x = q) (hy : y = p ∨ y = q) (hz : z = p ∨ z = q) :
    xor (ab x y) (ab y z) = ab x z := by
  revert hx hy hz
  cases p <;> cases q <;> cases x <;> cases y <;> cases z <;> decide

def last (s : Color) : List Color → Color
  | [] => s
  | x :: xs => last x xs

def pathParity (s : Color) : List Color → Bool
  | [] => false
  | x :: xs => xor (ab s x) (pathParity x xs)

theorem last_in_pair (p q s : Color) (xs : List Color)
    (hs : s = p ∨ s = q) (h : ∀ x ∈ xs, x = p ∨ x = q) :
    last s xs = p ∨ last s xs = q := by
  induction xs generalizing s with
  | nil => exact hs
  | cons x xs ih =>
    apply ih x (h x (by simp))
    intro y hy
    exact h y (by simp [hy])

theorem segment_parity (p q s : Color) (xs : List Color)
    (hs : s = p ∨ s = q) (h : ∀ x ∈ xs, x = p ∨ x = q) :
    pathParity s xs = ab s (last s xs) := by
  induction xs generalizing s with
  | nil => cases s <;> decide
  | cons x xs ih =>
    have hx : x = p ∨ x = q := h x (by simp)
    have ht : ∀ y ∈ xs, y = p ∨ y = q := by
      intro y hy
      exact h y (by simp [hy])
    simp only [pathParity, last, ih x hx ht]
    exact two_color_coboundary p q s x (last x xs) hs hx (last_in_pair p q x xs hx ht)

def closedParity (x y z w : Color) : Bool :=
  xor (xor (xor (ab x y) (ab y z)) (ab z w)) (ab w x)

/-- Boundary colors of (0,0),(1,0),(t,1),(0,t) for |t| >= 1 or |t| < 1. -/
theorem quadrilateral_unit (large : Bool) :
    closedParity a b (if large then b else c) (if large then c else a) = true := by
  cases large <;> decide

/-- After division by t with |t| > 1, the boundary has colors A,A,B,C. -/
theorem quadrilateral_scaled : closedParity a a b c = true := by decide

/-- Additive magnitude exponents: the first determinant term strictly dominates
    the second under the B,C coordinate inequalities. -/
theorem determinant_dominance (xb yb xc yc : Int)
    (hb : yb ≤ xb) (hc : xc < yc) : xc + yb < xb + yc := by omega

/-- The nonarchimedean perimeter magnitude is at most the largest coordinate
    magnitude. From det = r * perimeter in magnitudes, the radius is >= 1. -/
theorem radius_exponent (xb yc per rad : Int)
    (hb : 0 ≤ xb) (hc : 0 ≤ yc)
    (hp : per ≤ max xb yc) (he : rad + per = xb + yc) : 0 ≤ rad := by
  omega

/-- The four successive cross products of the real quadrilateral are positive
    in the integer polynomial model t = 1 + u, u > 0. -/
theorem convex_cross_products (u : Nat) (hu : 0 < u) :
    0 < (1 : Nat) ∧ 0 < u*u+(u+1) ∧ 0 < (u+1)*(u+1) ∧ 0 < u+1 := by
  constructor
  · decide
  constructor
  · omega
  constructor
  · exact Nat.mul_pos (by omega) (by omega)
  · omega

#print axioms triangle_odd
#print axioms segment_parity
#print axioms quadrilateral_unit
#print axioms quadrilateral_scaled
#print axioms determinant_dominance
#print axioms radius_exponent
#print axioms convex_cross_products
end EqualInradiusValuation
