import Std

/-! Independent literal finite certificates for the signed interval exceptions
and the two quotient tiles used by A25. Ordinary kernel decide, no native code. -/
namespace CichaczTiles85

def signed (a : Nat) : List Int :=
  (List.range (3*a)).flatMap (fun n => [Int.ofNat (n+1), -(Int.ofNat (n+1))])
def good (a b c : Int) : List (List Int) := [[a,b,-c],[-a,-b,c]]
def gtable (xs : List (Int × Int × Int)) : List (List Int) :=
  xs.flatMap (fun (a,b,c) => good a b c)
def badA : List (List Int) := [[-1,-5,6],[-2,-3,5],[1,3,-4],[2,4,-6]]
def badB : List (List Int) := [[2,3,-5],[4,5,-9],[-2,-4,6],[-3,-6,9]]
def badC : List (List Int) := [[1,3,-4],[4,8,-12],[-1,-11,12],[-3,-8,11]]
def badD : List (List Int) := [[2,8,-10],[1,10,-11],[-1,-8,9],[-2,-9,11]]
def s2 := badA
def s3 := badB ++ gtable [(1,7,8)]
def s6 := badC ++ gtable [(2,14,16),(6,9,15),(5,13,18),(7,10,17)]
def s7 := badD ++ gtable [(6,12,18),(4,15,19),(5,16,21),(7,13,20),(3,14,17)]
def s10 := badD ++ gtable [(12,16,28),(14,15,29),(13,17,30),(6,18,24),(4,21,25),(5,22,27),(7,19,26),(3,20,23)]
def s11 := badD ++ gtable [(5,25,30),(4,22,26),(6,23,29),(3,21,24),(12,16,28),(7,20,27),(14,19,33),(15,17,32),(13,18,31)]
def s14 := badD ++ gtable [(3,33,36),(4,28,32),(5,21,26),(6,29,35),(7,30,37),(12,22,34),(13,25,38),(14,27,41),(15,16,31),(17,23,40),(18,24,42),(19,20,39)]

def IntTile (a : Nat) (bs : List (List Int)) : Prop :=
  bs.length = 2*a ∧ bs.all (fun b => decide (b.length=3 ∧ b.sum=0)) = true ∧
  bs.flatten.Nodup ∧ bs.flatten.Perm (signed a)

def IntBad (bs : List (List Int)) : Prop :=
  bs.length=4 ∧ bs.flatten.Nodup ∧ bs.flatten.Perm (bs.flatten.map Neg.neg) ∧
  bs.all (fun b => decide (b.length=3 ∧ b.sum=0))=true

theorem int2 : IntTile 2 s2 := by unfold IntTile; decide
theorem int3 : IntTile 3 s3 := by unfold IntTile; decide
theorem int6 : IntTile 6 s6 := by unfold IntTile; decide
theorem int7 : IntTile 7 s7 := by unfold IntTile; decide
theorem int10 : IntTile 10 s10 := by unfold IntTile; decide
theorem int11 : IntTile 11 s11 := by unfold IntTile; decide
theorem int14 : IntTile 14 s14 := by unfold IntTile; decide
theorem bads : IntBad badA ∧ IntBad badB ∧ IntBad badC ∧ IntBad badD := by unfold IntBad; decide

abbrev Point := Nat × Nat × Nat

def neg (c : Nat) (v : Point) : Point := ((c-v.1)%c,(3-v.2.1)%3,(3-v.2.2)%3)
def coords (c : Nat) : List Point :=
  (List.range c).flatMap (fun b => (List.range 3).flatMap (fun i => (List.range 3).map (fun j => (b,i,j))))
def reserve (c : Nat) : List Point := [(0,0,0),(c/2,0,0),(0,1,0),(0,2,0),(0,0,1),(0,0,2)]
def outside (c : Nat) : List Point := (coords c).filter (fun x => !(reserve c).contains x)
def extend (c : Nat) (bs : List (List Point)) : List (List Point) := bs.flatMap (fun b => [b,b.map (neg c)])
def good18 : List (List Point) := [[(0,1,2),(1,1,0),(1,1,1)],[(0,1,1),(1,0,1),(1,2,1)]]
def good36 : List (List Point) := [[(0,1,1),(1,1,0),(3,1,2)],[(1,0,0),(1,0,1),(2,0,2)],[(1,2,0),(1,2,2),(2,2,1)]]
def bad36 : List (List Point) := [[(0,1,2),(1,0,2),(3,2,2)],[(1,1,1),(1,1,2),(2,1,0)],[(0,2,1),(2,2,0),(2,2,2)],[(2,1,1),(3,0,1),(3,2,1)]]
def tile18 := extend 2 good18
def tile36 := extend 4 good36 ++ bad36

def zsum (c : Nat) (b : List Point) : Prop :=
  (b.map (fun v => v.1)).sum % c = 0 ∧
  (b.map (fun v => v.2.1)).sum % 3 = 0 ∧
  (b.map (fun v => v.2.2)).sum % 3 = 0

instance (c : Nat) (b : List Point) : Decidable (zsum c b) :=
  inferInstanceAs (Decidable ((_ : Nat) % c = 0 ∧ (_ : Nat) % 3 = 0 ∧ (_ : Nat) % 3 = 0))

def Tile (c k : Nat) (bs : List (List Point)) : Prop :=
  bs.length=2*k ∧ bs.all (fun b => decide (b.length=3 ∧ zsum c b))=true ∧
  bs.flatten.Nodup ∧ bs.flatten.Perm (outside c)

theorem tile18_ok : Tile 2 2 tile18 := by unfold Tile; decide
theorem tile36_ok : Tile 4 5 tile36 := by unfold Tile; decide
theorem bad36_stable : bad36.flatten.Perm (bad36.flatten.map (neg 4)) := by decide
theorem reserves : (reserve 2).Nodup ∧ (reserve 4).Nodup ∧
    (reserve 2).Perm ((reserve 2).map (neg 2)) ∧
    (reserve 4).Perm ((reserve 4).map (neg 4)) := by decide

#print axioms CichaczTiles85.int2
#print axioms CichaczTiles85.int3
#print axioms CichaczTiles85.int6
#print axioms CichaczTiles85.int7
#print axioms CichaczTiles85.int10
#print axioms CichaczTiles85.int11
#print axioms CichaczTiles85.int14
#print axioms CichaczTiles85.bads
#print axioms CichaczTiles85.tile18_ok
#print axioms CichaczTiles85.tile36_ok
#print axioms CichaczTiles85.bad36_stable
#print axioms CichaczTiles85.reserves
end CichaczTiles85
