import Std

namespace Delta3Local
abbrev Point := Int × Int
def box (r : Nat) : List Point :=
  (List.range (2*r+1)).flatMap fun i =>
    (List.range (2*r+1)).map fun j => (Int.ofNat i-Int.ofNat r, Int.ofNat j-Int.ofNat r)
def add (p q : Point) : Point := (p.1+q.1,p.2+q.2)
def dist (p q : Point) : Nat := (p.1-q.1).natAbs + (p.2-q.2).natAbs
def covers (u p : Point) : Bool := p == u || dist u p == 3
def sphere : List Point := (box 3).filter fun p => dist (0,0) p == 3
def near (C : List Point) : List Point := ((C.flatMap fun u => ((box 1).filter (fun p => dist p (0,0) <= 1)).map (add u))).eraseDups
def region (C : List Point) : List Point := ((C.flatMap fun u => ((0,0)::sphere).map (add u))).eraseDups
def holes (C : List Point) : List Point := (near C).filter fun p => !(C.any fun u => covers u p)
def allowed (C : List Point) (p : Point) : List Point := (sphere.map (add p)).filter fun z => !(C.any fun u => dist u z <= 1)
def overlap (C Z : List Point) : List Point := (region C).filter fun p => Z.any fun z => covers z p

def check (C : List Point) (target : Nat) : Nat → List Point → List Point → Bool
  | 0, _, Z => (overlap C Z).length >= target
  | fuel+1,H,Z =>
    if (overlap C Z).length >= target then true else
      match H with
      | [] => false
      | p::ps => (allowed C p).all fun z => check C target fuel (ps.filter fun q => !(covers z q)) (z::Z)

def checkLocal (C Z : List Point) (target : Nat) : Bool :=
  let H := (holes C).filter fun p => !(Z.any fun z => covers z p)
  check C target H.length H Z

def singleton : List Point := [(0,0)]
def dimer : List Point := [(0,0),(1,0)]
def straight : List Point := [(-1,0),(0,0),(1,0)]
def bent : List Point := [(0,0),(1,0),(1,1)]
def row4 : List Point := [(0,0),(1,0),(2,0),(3,0)]
def axialPlus : Point := (0,4)
def axialMinus : Point := (0,-4)

def middleHolePairs : Bool :=
  (allowed straight (0,1)).all fun z => (allowed straight (0,-1)).all fun w =>
    let h := (overlap straight [z,w]).length
    h >= 4 && (h != 4 || (z == axialPlus && w == axialMinus))

def forcedIsolated : Bool :=
  let P := overlap straight [axialPlus,axialMinus]
  [axialPlus,axialMinus].all fun z =>
    ((box 1).filter fun w => dist (0,0) w == 1).all fun w =>
      (overlap straight [add z w]).any fun p => !(P.contains p)

def disjointContactPairs : Bool :=
  let V := [(4,0),(-4,0),(0,4),(0,-4)]
  (V.all fun z => (overlap singleton [z]).length == 2) && (overlap singleton V).length == 8

def checkGrowth : Bool :=
  ((box 1).filter fun p => dist (0,0) p == 1).all fun v =>
    ((box 1).filter fun p => dist (0,0) p == 1).all fun w =>
      let q := add v w
      q == (0,0) || (overlap singleton [q]).length >= 2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem singleton_checked : checkLocal singleton [] 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem dimer_checked : checkLocal dimer [] 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem straight_checked : middleHolePairs = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem isolated_checked : forcedIsolated = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem contact_checked : checkLocal singleton [axialMinus] 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem contact_pairs_checked : disjointContactPairs = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem internal_checked : (region singleton).length = 13 ∧ (region dimer).length = 26 ∧ (region straight).length = 37 ∧ (region bent).length = 33 ∧ (region row4).length = 46 ∧ checkGrowth = true := by decide

def periodicUpper : Bool :=
  let U := region [(0,0),(0,1),(0,2),(0,3)]
  ((U.map fun p => ((p.1+7*p.2)%46)).eraseDups).length == 46
 theorem upper_checked : periodicUpper = true := by decide

#print axioms upper_checked
#print axioms singleton_checked
#print axioms dimer_checked
#print axioms straight_checked
#print axioms isolated_checked
#print axioms contact_checked
#print axioms contact_pairs_checked
#print axioms internal_checked
end Delta3Local
