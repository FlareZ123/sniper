import Std
namespace P3Clique85

def bit (b : Bool) : Nat := if b then 1 else 0
-- Each active hub with no middle hit is a miss. A clique permits at most one.
theorem triple_count : ∀ a b c x y z : Bool,
    (!(a && !x && b && !y) && !(a && !x && c && !z) &&
      !(b && !y && c && !z)) = true →
    bit a + bit b + bit c ≤ bit (a && x) + bit (b && y) + bit (c && z) +
      bit (a || b || c) := by decide

theorem pair_count : ∀ a b x y : Bool,
    (!(a && !x && b && !y)) = true →
    bit (a && b) ≤ bit (a && x) + bit (b && y) := by decide

-- At most one unhit active hub in a finite list gives the same union bound.
def Unhit (u : Bool × Bool) : Prop := u.1 = true ∧ u.2 = false

theorem list_count (L : List (Bool × Bool))
    (h : (L.filter fun u => u.1 && !u.2).length ≤ 1) :
    (L.filter fun u => u.1).length ≤
      (L.filter fun u => u.1 && u.2).length + 1 := by
  have aux : ∀ L : List (Bool × Bool), (L.filter fun u => u.1).length =
      (L.filter fun u => u.1 && u.2).length + (L.filter fun u => u.1 && !u.2).length := by
    intro L
    induction L with
    | nil => simp
    | cons hd tl ih =>
      rcases hd with ⟨a,b⟩
      cases a <;> cases b <;> simp [ih] <;> omega
  rw [aux L]
  omega

-- q=8, s=1 recovers the exact rectangle count and its capacity contradiction.
theorem triangle_eight : 3 * (8-3-2)^2 + (8-3)*(3*(8-2-1)^2-(8-1)^2) = 157 ∧
    3*1*(8-1)^2 = 147 := by decide

-- Strict scalar inequality at q=4s+4 for a four-clique.
-- Expand both sides into the same monomials; the excess is 4(s+1)^2.
theorem four_clique_threshold (s : Nat) :
    4 * (3*s+2)^2 > ((4*s+4)+4*s)*(4*s+3) := by
  have h3 : (3*s)*(3*s) = 9*(s*s) := by
    calc
      _ = (3*3)*(s*s) := by ac_rfl
      _ = _ := rfl
  have h4 : (4*s)*(4*s) = 16*(s*s) := by
    calc
      _ = (4*4)*(s*s) := by ac_rfl
      _ = _ := rfl
  simp only [Nat.pow_two, Nat.mul_add, Nat.add_mul, h3, h4]
  omega

-- Finite threshold examples for the generalized triangle inequality.
def triangleBad (q s : Nat) : Bool :=
    3*(q-3-2*s)^2 + (q-3)*(3*(q-2-s)^2-(q-1)^2) > 3*s*(q-1)^2

theorem finite_thresholds : [ (8,1),(13,2),(17,3),(21,4),(25,5),(29,6),(33,7),(37,8),
    (42,9),(46,10),(87,20)].all (fun (q,s) => triangleBad q s) = true := by decide
#print axioms triple_count
#print axioms pair_count
#print axioms list_count
#print axioms triangle_eight
#print axioms four_clique_threshold
#print axioms finite_thresholds
end P3Clique85
