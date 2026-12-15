import Std

/-! Independent finite witnesses for the two-unequal-pair compression bridge.
The ambient span and radical line arguments are ordinary linear algebra in
its companion manuscript; these checks fix the exact characteristic-five
normal-form conventions and the deleted-column combinatorics. -/
namespace CompressionBridge33
abbrev F := Fin 5
abbrev V := F × F × F

def v (x y z : F) : V := (x,y,z)
def add (a b : V) : V := v (a.1+b.1) (a.2.1+b.2.1) (a.2.2+b.2.2)
def neg (a : V) : V := v (-a.1) (-a.2.1) (-a.2.2)
def scale (s : F) (a : V) : V := v (s*a.1) (s*a.2.1) (s*a.2.2)
def dot (a b : V) : F := a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2

def cols : Array V := #[v 2 3 0, v 2 3 0, v 3 4 0, v 3 4 0,
                        v 0 1 2, v 0 1 2, v 0 1 3, v 0 1 3,
                        v 3 3 2, v 3 3 2, v 3 3 3, v 3 3 3]
def allV : List V := (List.range 5).flatMap fun x =>
  (List.range 5).flatMap fun y => (List.range 5).map fun z => v (Fin.ofNat 5 x) (Fin.ofNat 5 y) (Fin.ofNat 5 z)

def t (a b c : V) : F :=
  a.1*b.1*c.1 + 4*(a.1*b.1*c.2.1 + a.1*b.2.1*c.1 + a.2.1*b.1*c.1)
  + a.1*b.2.2*c.2.2 + a.2.2*b.1*c.2.2 + a.2.2*b.2.2*c.1
  + a.2.1*b.2.1*c.2.1

def selected (mask : Nat) (i : Nat) : Bool := mask.testBit i
def binarySum (mask : Nat) : Nat := (List.range 12).foldl (fun s i => if selected mask i then s ^^^ (i+4) else s) 0
def oddSum (mask : Nat) : V := (List.range 12).foldl (fun s i => if selected mask i then add s cols[i]! else s) (v 0 0 0)
def center (mask : Nat) : V := add (scale 3 (oddSum 4095)) (neg (oddSum mask))

theorem normal_form_total : oddSum 4095 = v 2 0 0 := by decide

theorem center_probes : binarySum 0 = 0 ∧ binarySum 15 = 0 ∧ binarySum 60 = 0 ∧
  center 0 = v 1 0 0 ∧ center 15 = v 1 1 0 ∧ center 60 = v 0 0 1 := by decide

theorem cubic_probes : t (center 0) (center 0) (center 0) = 1 ∧
  t (center 15) (center 15) (center 15) = 4 ∧
  t (center 60) (center 60) (center 60) = 0 := by decide

theorem covariance_columns : (List.range 12).all (fun i =>
  let a := scale 2 cols[i]!
  a.2.1 + t a a (v 0 1 0) == 1) = true := by decide

theorem covariance_contradiction : (13 : F) ≠ 24 := by decide

-- All eleven common columns still span: the only annihilating functional
-- is zero. Different matching direction (2 or 3) cuts the old rank-three
-- quotient row space to five possible common functionals, even after deletion.
def annihilatesExcept (d : Nat) (w : V) : Bool :=
  (List.range 12).all (fun i => i == d || dot w cols[i]! == 0)
def matchedExcept (deleted direction : Nat) (w : V) : Bool :=
  (List.range 12).all (fun i => let j := i ^^^ direction
    i == deleted || j == deleted || dot w cols[i]! == dot w cols[j]!)

theorem all_common_columns_span : (List.range 13).all (fun d =>
  (allV.filter (annihilatesExcept d)).length == 1) = true := by decide

theorem different_matching_common_functions : (List.range 13).all (fun d =>
  [2,3].all (fun e => (allV.filter (matchedExcept d e)).length == 5)) = true := by decide

-- The six equal-projection partner pairs are disjoint. After deleting one
-- type, any two distinct partner pairs cannot both be damaged.
def pairs : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7),(8,9),(10,11)]
def avoids (i : Nat) (p : Nat × Nat) : Bool := i != p.1 && i != p.2

theorem two_pairs_one_survives : (List.range 12).all (fun i => pairs.all (fun p =>
  pairs.all (fun q => p == q || avoids i p || avoids i q))) = true := by decide

#print axioms normal_form_total
#print axioms center_probes
#print axioms cubic_probes
#print axioms covariance_columns
#print axioms covariance_contradiction
#print axioms all_common_columns_span
#print axioms different_matching_common_functions
#print axioms two_pairs_one_survives
end CompressionBridge33
