import Std
import Lean.Elab.Tactic.Omega

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TernaryMinProfile

def bit (m i j : Nat) : Bool := m.testBit (3*i+j)
def coords := List.range 3

def additive (m : Nat) : Bool := coords.all fun i => coords.all fun j =>
  bit m i j == (bit m i 0 ^^ bit m 0 j ^^ bit m 0 0)

def rowNC (m : Nat) : Bool := coords.any fun i => bit m i 0 != bit m 0 0
def colNC (m : Nat) : Bool := coords.any fun j => bit m 0 j != bit m 0 0

def weight (m : Nat) : Nat := (List.range 9).countP fun k => m.testBit k

def cross (m : Nat) : Bool := coords.any fun a => coords.any fun b =>
  coords.all fun i => coords.all fun j => bit m i j == ((i == a) ^^ (j == b))

def rowStripe (m : Nat) : Bool := coords.any fun a =>
  coords.all fun i => coords.all fun j => bit m i j == (i == a)

def colStripe (m : Nat) : Bool := coords.any fun a =>
  coords.all fun i => coords.all fun j => bit m i j == (j == a)

def valid (m : Nat) : Bool :=
  if !additive m then true
  else if rowNC m && colNC m then
    decide (weight m ≥ 4) && (if weight m == 4 then cross m else true)
  else if rowNC m then
    decide (weight m ≥ 3) && (if weight m == 3 then rowStripe m else true)
  else if colNC m then
    decide (weight m ≥ 3) && (if weight m == 3 then colStripe m else true)
  else true

/-- Exhaustive literal 3x3 matrix certificate, in the kernel. -/
theorem matrix_certificate : (List.range 512).all valid = true := by decide

/-- Near-minimal cost forces no overlaps among internally covered vertices.
    D = number covered, u = uncovered, p = two-endpoint groups,
    t = one-endpoint groups, c = total two-pair occurrences. -/
theorem tightBudget (q D u p t c : Nat)
    (part : D+u=q) (cover : D≤2*p+t)
    (cost : c≥4*p+3*t+3*u) (budget : c≤2*q+1) :
    D=2*p+t ∧ t+u≤1 := by omega

theorem evenBudget (q D u p t c : Nat)
    (part : D+u=q) (cover : D≤2*p+t)
    (cost : c≥4*p+3*t+3*u) (budget : c=2*q) :
    D=q ∧ u=0 ∧ t=0 ∧ 2*p=q ∧ c=4*p := by omega

theorem oddBudget (q D u p t c : Nat)
    (part : D+u=q) (cover : D≤2*p+t)
    (cost : c≥4*p+3*t+3*u) (budget : c=2*q+1) (odd : q%2=1) :
    D=2*p+t ∧ t+u=1 ∧ c=4*p+3*t+3*u := by omega

end TernaryMinProfile
#print axioms TernaryMinProfile.matrix_certificate
#print axioms TernaryMinProfile.tightBudget
#print axioms TernaryMinProfile.evenBudget
#print axioms TernaryMinProfile.oddBudget
