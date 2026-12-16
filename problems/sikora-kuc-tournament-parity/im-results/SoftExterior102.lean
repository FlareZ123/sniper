import Std

namespace SoftExterior102

-- The two-slot weight: a selected original vertex contributes one slot;
-- an exterior mismatch contributes two slots.
def slots (a x c : Bool) : Bool × Bool :=
  (Bool.xor a c, Bool.xor (Bool.xor a x) c)
def bit (b : Bool) : Nat := if b then 1 else 0

theorem slots_weight (a x c : Bool) :
    bit (slots a x c).1 + bit (slots a x c).2 =
      bit x + 2 * bit ((!x) && Bool.xor a c) := by
  cases a <;> cases x <;> cases c <;> decide

theorem slots_recover (a x c : Bool) :
    Bool.xor (slots a x c).1 (slots a x c).2 = x := by
  cases a <;> cases x <;> cases c <;> decide

-- Local Walsh sums, before division by 2.  This is the exact
-- two-coordinate transform used in the self-dual-code argument.
def sign (b : Bool) : Int := if b then -1 else 1

def w (d u q : Int) (a b : Bool) : Int :=
  if a then (if b then q else u) else (if b then u else d)

def walsh (d u q : Int) (a b : Bool) : Int :=
  w d u q false false + sign b * w d u q false true +
  sign a * w d u q true false + sign (Bool.xor a b) * w d u q true true

theorem walsh_formula (d u q : Int) (a b : Bool) :
    walsh d u q a b =
      w (d+2*u+q) (d-q) (d-2*u+q) a b := by
  cases a <;> cases b <;> simp [walsh,w,sign] <;> omega

theorem walsh_positive (d u q : Int) (_hd : 0 ≤ d) (hu : 0 ≤ u)
    (_hq : 0 ≤ q) (hqd : q ≤ d) (hr : 2*u ≤ d+q) (a b : Bool) :
    0 ≤ walsh d u q a b := by
  rw [walsh_formula]
  cases a <;> cases b <;> simp [w] <;> omega

-- The transformed parameters are in the thinning triangle precisely
-- when the original parameters are above its diagonal.
theorem dual_triangle (d u q : Int) :
    2*(d-q) ≤ (d+2*u+q)-(d-2*u+q) ↔ d-q ≤ 2*u := by omega

-- Exact local orthogonality identity for the two-slot graph map.
theorem pair_dot (a b x y c d : Bool) :
    Bool.xor ((slots a x c).1 && (slots b y d).1)
             ((slots a x c).2 && (slots b y d).2) =
      Bool.xor (Bool.xor (a && y) (b && x))
        (Bool.xor (x && y) (Bool.xor (c && y) (d && x))) := by
  cases a <;> cases b <;> cases x <;> cases y <;> cases c <;> cases d <;> decide

-- A matching flip changes an exterior parity bit iff the endpoint
-- has its unique partner selected; a selected-selection edge does not
-- affect any exterior parity.  Local truth-table statement.
theorem flip_partner (p partner : Bool) :
    Bool.xor p (if partner then true else false) =
      (if partner then !p else p) := by
  cases p <;> cases partner <;> decide

#print axioms slots_weight
#print axioms slots_recover
#print axioms walsh_formula
#print axioms walsh_positive
#print axioms dual_triangle
#print axioms pair_dot
#print axioms flip_partner
end SoftExterior102
