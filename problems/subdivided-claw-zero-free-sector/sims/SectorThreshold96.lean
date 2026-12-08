import Std

namespace SectorThreshold96

-- Degree budget: the two high-weight situations are (s,Delta)=(2,0),
-- b=3 with another class; or (s,Delta)=(3,1), b=3.
theorem pair_child_small (p b : Nat) (hp : 2 <= p)
    (h : p + 1 + b <= 4) : b <= 1 := by omega

theorem triple_child_small (p b : Nat) (hp : 2 <= p)
    (h : p + 1 + b <= 4) : b <= 1 := by omega

theorem repeated_cubic_child_small (b : Nat) (h : 3 + b <= 4) : b <= 1 := by omega

-- All seven possible independent-set weight coefficient vectors, excluding 1.
-- An edge mask on three labelled vertices encodes (0,1),(0,2),(1,2).
def adjMask (mask a b : Nat) : Bool :=
  if a == b then false else
    let i := min a b
    let j := max a b
    let k := if i == 0 then j - 1 else 2
    (mask / (2^k)) % 2 == 1

def subsets : List Nat -> List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def indep (adj : Nat -> Nat -> Bool) : List Nat -> Bool
  | [] => true
  | x :: xs => xs.all (fun y => !(adj x y)) && indep adj xs

def coeff (adj : Nat -> Nat -> Bool) (vs : List Nat) (k : Nat) : Nat :=
  ((subsets vs).filter (fun s => s.length == k && indep adj s)).length

def poly (adj : Nat -> Nat -> Bool) (vs : List Nat) (d : Nat) : List Nat :=
  (List.range (d+1)).map (coeff adj vs)

def weight (n mask : Nat) : List Nat := (poly (adjMask mask) (List.range n) 3).drop 1

def weights : List (List Nat) := [[1,0,0],[2,1,0],[2,0,0],[3,3,1],[3,2,0],[3,1,0],[3,0,0]]

theorem seven_weights : ((List.range 3).map (·+1)).all (fun n =>
    (List.range 8).all (fun mask => weights.contains (weight n mask))) = true := by decide

theorem seven_weights_attained : weights.all (fun w =>
    ((List.range 3).map (·+1)).any (fun n =>
      (List.range 8).any (fun mask => weight n mask == w))) = true := by decide

-- One cell interior: L0,L1,R0,R1, x0,x1,c (or b at index 4).
def edge (a b x y : Nat) : Bool := (a == x && b == y) || (a == y && b == x)
def entAdj (a b : Nat) : Bool :=
  edge a b 4 5 || edge a b 4 0 || edge a b 4 2 || edge a b 5 1 || edge a b 5 3 ||
  ((a == 6 && b < 4) || (b == 6 && a < 4))
def specAdj (a b : Nat) : Bool := (a == 4 && b < 4) || (b == 4 && a < 4)

def interior (entropy leftOcc rightOcc : Bool) : List Nat :=
  (if leftOcc then [] else [0,1]) ++ (if rightOcc then [] else [2,3]) ++
  (if entropy then [4,5,6] else [4])

def Q (entropy l r : Bool) : List Nat := poly (if entropy then entAdj else specAdj) (interior entropy l r) 4

theorem entropy00 : Q true false false = [1,7,12,6,1] := by decide
-- Exact coefficient values are corrected from literal subset enumeration if needed.
theorem entropy01 : Q true false true = [1,5,5,0,0] := by decide
theorem entropy10 : Q true true false = [1,5,5,0,0] := by decide
theorem entropy11 : Q true true true = [1,3,2,0,0] := by decide
theorem special00 : Q false false false = [1,5,6,4,1] := by decide
theorem special01 : Q false false true = [1,3,1,0,0] := by decide
theorem special10 : Q false true false = [1,3,1,0,0] := by decide
theorem special11 : Q false true true = [1,1,0,0,0] := by decide

-- Window of three cells and four boundaries.  Each cell has seven slots,
-- including absent slots for the special gadget. Boundary slots 21..28.
def cellOf (v : Nat) : Nat := v / 7
def kind (pattern j : Nat) : Bool := (pattern / (2^j)) % 2 == 1

def present (pattern v : Nat) : Bool :=
  if v < 21 then kind pattern (cellOf v) || v % 7 <= 4 else v < 29

def leftA (v : Nat) : Bool := v < 21 && v%7 < 2
def rightA (v : Nat) : Bool := v < 21 && 2 <= v%7 && v%7 < 4

def boundaryTo (a b : Nat) : Bool :=
  if a < 21 || b >= 21 then false else
    let bd := (a-21)/2
    (leftA b && cellOf b == bd) || (rightA b && cellOf b+1 == bd)

def windowAdj (pattern a b : Nat) : Bool :=
  present pattern a && present pattern b &&
  ((a < 21 && b < 21 && cellOf a == cellOf b &&
    (if kind pattern (cellOf a) then entAdj (a%7) (b%7) else specAdj (a%7) (b%7))) ||
    boundaryTo a b || boundaryTo b a)

def nbr (adj : Nat -> Nat -> Bool) (v : Nat) : List Nat :=
  (List.range 29).filter (adj v)

def pairs (xs : List Nat) : List (Nat × Nat) :=
  xs.flatMap (fun x => (xs.filter (fun y => x < y)).map (fun y => (x,y)))

def triples (xs : List Nat) : List (Nat × Nat × Nat) :=
  (pairs xs).flatMap (fun (x,y) => (xs.filter (fun z => y < z)).map (fun z => (x,y,z)))

def privateNbr (adj : Nat -> Nat -> Bool) (c a b d : Nat) : List Nat :=
  (nbr adj a).filter (fun x => x != c && x != a && x != b && x != d &&
    !(adj c x) && !(adj b x) && !(adj d x))

def s222At (adj : Nat -> Nat -> Bool) (c : Nat) : Bool :=
  (triples (nbr adj c)).any (fun (a,b,d) =>
    indep adj [a,b,d] &&
    (privateNbr adj c a b d).any (fun x =>
      (privateNbr adj c b a d).any (fun y =>
        x != y && !(adj x y) &&
        (privateNbr adj c d a b).any (fun z => z != x && z != y && !(adj x z) && !(adj y z)))))

def central : List Nat := [7,8,9,10,11,12,13,25,26]

def localOK (pattern : Nat) : Bool :=
  central.all (fun c => !s222At (windowAdj pattern) c && (nbr (windowAdj pattern) c).length <= 4)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_windows : (List.range 8).all localOK = true := by decide

-- Constants for the explicit angle, kept as exact integers.
def E : Nat := 56000
def C : Nat := 100000

theorem source_total : 365 + 30740 + 448 + 30*256*3 + 11*97 < E := by decide
theorem bounded_activity : 3 * 2 * 25^3 <= C := by decide
theorem large_activity_gauge : E + 5 <= C := by decide
theorem angle_budget : 12*(E+8) < 3*1000000 ∧
  12*(93750+3) < 3*1000000 ∧
  2*4*(1+3*(1+C)) < 3*1000000 := by decide

theorem charge_constants : 8*384*10 = 30720 ∧ 12*192*10 <= 30720 ∧
  12*2*12 = 288 ∧ 8*32 = 256 ∧ 4*40 = 160 := by decide

#print axioms seven_weights
#print axioms seven_weights_attained
#print axioms entropy00
#print axioms entropy01
#print axioms entropy10
#print axioms entropy11
#print axioms special00
#print axioms special01
#print axioms special10
#print axioms special11
#print axioms all_windows
#print axioms source_total
#print axioms bounded_activity
#print axioms angle_budget
#print axioms charge_constants

end SectorThreshold96
