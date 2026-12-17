import Init
import Std.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

/-- Distinct singleton coordinates leave a two-term relation; this lemma
is the integer scalar algebra used in the real-vector kernel argument. -/
theorem singleton_relation (x y : Int) (h : x + y = 0) : x = -y := by omega

/-- Two distinct sign patterns on a triple can be oriented so that they
differ in one coordinate. The kernel equations kill that coordinate. -/
theorem triple_kernel (x y z : Int) (h₁ : x + y + z = 0)
    (h₂ : -x + y + z = 0) : x = 0 ∧ y = -z := by omega

/-- An arithmetic version of the parity condition in F₂³. -/
theorem even_three (a b c : Bool)
    (h : (a ^^ b ^^ c) = false) :
    (a = false ∧ b = false ∧ c = false) ∨
    (a = true ∧ b = true ∧ c = false) ∨
    (a = true ∧ b = false ∧ c = true) ∨
    (a = false ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> simp_all

/-- For four or more distinct nonzero classes in F₂³, every missing
nonzero class is the sum of two occupied classes. Exhaustive finite
certificate over bitmasks, not sampling. -/
def occupied (mask x : Nat) : Bool := mask.testBit x
def countOccupied (mask : Nat) : Nat :=
  ((List.range 8).filter (occupied mask)).length
def pairCover (mask x : Nat) : Bool :=
  (List.range 8).any (fun a =>
    occupied mask a && occupied mask (a ^^^ x) && (a != (a ^^^ x)))
def covers (mask : Nat) : Bool :=
  if !occupied mask 0 && countOccupied mask >= 4 then
    (List.range 8).all (fun x =>
      x == 0 || occupied mask x || pairCover mask x)
  else true
theorem finite_pair_cover : (List.range 256).all covers = true := by decide

/-- The diagonal sign choices for a 4-vector Gram matrix, fixing the last
sign to +1. -/
def signAt (v i : Nat) : Int := if v.testBit i then -1 else 1
def oddVertex (v : Nat) : Bool :=
  (v.testBit 0 ^^ v.testBit 1) ^^ v.testBit 2
def disagreement (u v : Nat) : Nat :=
  ((List.range 4).filter (fun i => signAt u i != signAt v i)).length
theorem extreme_partition :
    (List.range 8).all (fun u =>
      (List.range 8).all (fun v =>
        if oddVertex u != oddVertex v then
          disagreement u v == 1 || disagreement u v == 3
        else true)) = true := by decide

#print axioms singleton_relation
#print axioms triple_kernel
#print axioms even_three
#print axioms finite_pair_cover
#print axioms extreme_partition
