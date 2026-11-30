import Std

namespace Delta4Local

abbrev Point := Int × Int

def box (r : Nat) : List Point :=
  (List.range (2*r+1)).flatMap fun i =>
    (List.range (2*r+1)).map fun j => (Int.ofNat i-Int.ofNat r, Int.ofNat j-Int.ofNat r)

def add (p q : Point) : Point := (p.1+q.1,p.2+q.2)
def dist (p q : Point) : Nat := max (p.1-q.1).natAbs (p.2-q.2).natAbs

def covers (u p : Point) : Bool := p == u || dist u p == 2

def near (C : List Point) : List Point := ((C.flatMap fun u => (box 1).map (add u))).eraseDups

def region (C : List Point) : List Point :=
  ((C.flatMap fun u => ((box 2).filter (covers (0,0))).map (add u))).eraseDups

def holes (C : List Point) : List Point := (near C).filter fun p => !(C.any fun u => covers u p)

def allowed (C : List Point) (p : Point) : List Point :=
  ((box 2).map (add p)).filter fun z => dist p z == 2 && !(C.any fun u => dist u z <= 1)

def countAt (C : List Point) (p : Point) : Nat := (C.filter fun u => covers u p).length

def scaledCredit (C Z : List Point) : Nat :=
  (region C).foldl (fun s p =>
    let a := countAt C p
    let b := countAt Z p
    s + (6*b)/(a+b)) 0

-- All external witness choices. Remove every hole covered by the new witness.
-- Pruning is sound since b/(a+b), and hence its floor after scaling, increases in b.
def check (C : List Point) (target : Nat) : Nat → List Point → List Point → Bool
  | 0, _, Z => scaledCredit C Z >= target
  | fuel+1, H, Z =>
    if scaledCredit C Z >= target then true else
      match H with
      | [] => false
      | p::ps => (allowed C p).all fun z =>
          check C target fuel (ps.filter fun q => !(covers z q)) (z::Z)

def checkLocal (C : List Point) (target : Nat) : Bool := check C target (holes C).length (holes C) []

def singleton : List Point := [(0,0)]
def diagonalDimer : List Point := [(0,0),(1,1)]

-- A new point 0 joins v, and v joins an older w distinct from 0.
def checkGrowth : Bool :=
  ((box 1).filter (· != (0,0))).all fun v =>
    ((box 1).filter (· != (0,0))).all fun d =>
      let w := add v d
      w == (0,0) || ((region singleton).filter fun p => covers v p || covers w p).length >= 3

-- Enumerate every connected triple containing 0 via connected addition.
def checkTriple : Bool :=
  ((box 1).filter (· != (0,0))).all fun v =>
    ((near [(0,0),v]).filter fun w => w != (0,0) && w != v).all fun w =>
      (region [(0,0),v,w]).length <= 43

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem singleton_checked : checkLocal singleton 16 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem diagonal_dimer_checked : checkLocal diagonalDimer 20 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem growth_checked : checkGrowth = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem triple_checked : checkTriple = true := by decide

def periodicUpper : Bool :=
  let U := region [(0,0),(1,1),(2,2)]
  ((U.map fun p => ((5*p.1+4*p.2)%43)).eraseDups).length == 43

theorem upper_checked : periodicUpper = true := by decide
 theorem axial_pair_checked : (region [(0,0),(1,0)]).length = 26 ∧ (region diagonalDimer).length = 32 := by decide

#print axioms upper_checked
#print axioms axial_pair_checked
#print axioms singleton_checked
#print axioms diagonal_dimer_checked
#print axioms growth_checked
#print axioms triple_checked
end Delta4Local
