import Std

/-! Independent exact arithmetic for IG-O2: literal six-vertex graphs,
    maximal independent sets, symmetry witnesses, and multiplicative bounds
    on the derivative of selected-clock-chamber rational terms.
    No probability/real-analysis bridge is asserted in this file. -/
namespace EGUAtlas4

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Q := Rat
def V : List Nat := [0,1,2,3,4,5]
def ed : List (Nat × Nat) := V.flatMap (fun i => (V.filter (i < ·)).map (i, ·))
def vertices (s : Nat) : List Nat := V.filter (fun i => s.testBit i)
def bit (i : Nat) : Nat := 2^i
def full : Nat := 63

def edge (g i j : Nat) : Bool :=
  (ed.zipIdx).any (fun ((u,v),k) => g.testBit k && ((i==u && j==v) || (i==v && j==u)))

def closed (g i : Nat) : Nat := (V.filter (fun j => i==j || edge g i j)).foldl (fun s j => s ||| bit j) 0

def mis (g s : Nat) : Bool := s != 0 &&
  (vertices s).all (fun i => (closed g i &&& s)==bit i) &&
  (vertices s).foldl (fun t i => t ||| closed g i) 0 == full

def allMIS (g : Nat) : List Nat := (List.range 64).filter (mis g)

def insertions (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y::ys => (x::y::ys) :: (insertions x ys).map (y::·)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (permutations xs).flatMap (insertions x)

def permOK (p : List Nat) : Bool := p.length==6 && V.all (fun i => p.contains i)
def permMask (p : List Nat) (s : Nat) : Nat := (vertices s).foldl (fun t i => t ||| bit (p.getD i 0)) 0

def isAut (g : Nat) (p : List Nat) : Bool := permOK p && V.all (fun i => V.all (fun j => edge g i j == edge g (p.getD i 0) (p.getD j 0)))

structure Row where
  g : Nat
  cents : List Int
  piv : List Nat
  inv : List (List Int)
  labels : List Nat
  reps : List Nat
  wit : List (Nat × Nat × List Nat)
  deriving Repr

def scale : Q := 100000000
def radius : Q := 1/1000000

def rate (r : Row) (i : Nat) : Q := Rat.ofInt (r.cents.getD (r.labels.getD i 0) 0) / scale

def rad (r : Row) (i : Nat) : Q := if r.piv.contains (r.labels.getD i 0) then radius else 0

def inverse (r : Row) (i j : Nat) : Q := Rat.ofInt ((r.inv.getD i []).getD j 0) / scale

def rsum (r : Row) (s : Nat) : Q := ((vertices s).map (rate r)).sum

def dsum (r : Row) (s : Nat) : Q := ((vertices s).map (rad r)).sum

def cnt (r : Row) (s j : Nat) : Q := (vertices s).foldl (fun z i => if r.labels.getD i 0==j then z+1 else z) 0

def inc (r : Row) (i j : Nat) : Q := if r.labels.getD i 0==j then 1 else 0

def symmetryOK (r : Row) : Bool :=
  r.labels.length==6 && r.labels.all (· < r.cents.length) &&
  r.reps.length==r.piv.length+1 && r.reps.all (mis r.g) &&
  r.piv.all (· < r.cents.length) && r.piv.length==r.piv.eraseDups.length &&
  r.inv.length==r.piv.length && r.inv.all (fun row => row.length==r.piv.length) &&
  r.wit.map (fun (s,_,_) => s) == allMIS r.g &&
  r.wit.all (fun (s,t,p) => r.reps.contains t && isAut r.g p && permMask p t==s &&
    V.all (fun i => r.labels.getD i 0 == r.labels.getD (p.getD i 0) 0)) &&
  V.all (fun i => decide (rate r i > radius))

-- If the remaining vertex set is S, the next selected clock i has factor
-- x_i / sum_{u in S} x_u.  A singleton factor equals one and is omitted.
def path (g : Nat) (s : Nat) : List Nat → List (Nat × Nat)
  | [] => []
  | i::is =>
    let t := s &&& (full ^^^ closed g i)
    if s==bit i then path g t is else (s,i) :: path g t is

def paths (g m : Nat) : List (List (Nat × Nat)) :=
  (permutations (vertices m)).map (path g full)

structure Term where
  mass : Q
  lo : Q
  hi : Q
  logD : List Q
  change : List Q
  deriving Repr

def factor (r : Row) (s i : Nat) : Term :=
  let x := rate r i
  let y := rsum r s
  let dx := rad r i
  let dy := dsum r s
  ⟨x/y, (1-dx/x)/(1+dy/y), (1+dx/x)/(1-dy/y),
    r.piv.map (fun j => inc r i j / x - cnt r s j / y),
    r.piv.map (fun j => inc r i j * dx / (x*(x-dx)) + cnt r s j * dy / (y*(y-dy)))⟩

def combine (a b : Term) : Term :=
  ⟨a.mass*b.mass,a.lo*b.lo,a.hi*b.hi,List.zipWith (·+·) a.logD b.logD,List.zipWith (·+·) a.change b.change⟩

def term (r : Row) (p : List (Nat × Nat)) : Term :=
  p.foldl (fun a (s,i) => combine a (factor r s i)) ⟨1,1,1,r.piv.map (fun _ => 0),r.piv.map (fun _ => 0)⟩

def termErr (a : Term) (j : Nat) : Q :=
  a.mass * (max (1-a.lo) (a.hi-1) * (a.logD.getD j 0).abs + a.hi * a.change.getD j 0)

def data (r : Row) (m : Nat) : Q × List Q × List Q :=
  let ts := (paths r.g m).map (term r)
  ((ts.map Term.mass).sum,
    (List.range r.piv.length).map (fun j => (ts.map (fun t => t.mass * t.logD.getD j 0)).sum),
    (List.range r.piv.length).map (fun j => (ts.map (fun t => termErr t j)).sum))

def bounds (r : Row) : Q × Q :=
  let dat := (r.reps.take r.piv.length).map (data r)
  let n := r.piv.length
  let ii := List.range n
  let f := dat.map (fun a => a.1 - 1 / (Rat.ofInt (Int.ofNat (allMIS r.g).length)))
  let J := dat.map (fun a => a.2.1)
  let E := dat.map (fun a => a.2.2)
  let eta := ii.foldl (fun z i => max z (((ii.map (fun h => inverse r i h * f.getD h 0)).sum).abs / radius)) 0
  let q := ii.foldl (fun z i => max z ((ii.map (fun j =>
    ((if i==j then 1 else 0) - (ii.map (fun h => inverse r i h * (J.getD h []).getD j 0)).sum).abs +
    (ii.map (fun h => (inverse r i h).abs * (E.getD h []).getD j 0)).sum)).sum)) 0
  (eta,q)

def certified (r : Row) : Bool := symmetryOK r &&
  let (eta,q) := bounds r
  decide (eta < 1/100 ∧ q < 1/100) &&
    (List.range r.piv.length).all (fun i => decide (((List.range r.piv.length).map (fun j => (inverse r i j).abs)).sum < 168))
def row9 : Row := ⟨5304, [90880296, 101976150, 100130243, 94180858, 100000000], [0, 3], [[519260328, -351021976], [-1083413997, -1258924985]], [0, 1, 1, 2, 3, 4], [11, 42, 48], [(11, 11, [0, 1, 2, 3, 4, 5]), (13, 11, [0, 2, 1, 3, 4, 5]), (42, 42, [0, 1, 2, 3, 4, 5]), (44, 42, [0, 2, 1, 3, 4, 5]), (48, 48, [0, 1, 2, 3, 4, 5])]⟩
theorem positive9 : certified row9 = true := by decide +kernel
#print axioms positive9

def row12 : Row := ⟨8302, [63599605, 92922488, 100000000], [0], [[445723758]], [0, 1, 1, 0, 2, 2], [28, 50], [(28, 28, [0, 1, 2, 3, 4, 5]), (35, 28, [3, 2, 1, 0, 5, 4]), (50, 50, [0, 1, 2, 3, 4, 5]), (52, 50, [3, 2, 1, 0, 5, 4])]⟩
theorem positive12 : certified row12 = true := by decide +kernel
#print axioms positive12

def row17 : Row := ⟨4905, [90207293, 168131450, 81556788, 100000000], [0, 1], [[242540425, 510316122], [1745627855, 614582611]], [0, 1, 0, 2, 2, 3], [10, 37, 41], [(10, 10, [0, 1, 2, 3, 4, 5]), (18, 10, [2, 1, 0, 4, 3, 5]), (37, 37, [0, 1, 2, 3, 4, 5]), (41, 41, [0, 1, 2, 3, 4, 5]), (52, 41, [2, 1, 0, 4, 3, 5])]⟩
theorem positive17 : certified row17 = true := by decide +kernel
#print axioms positive17

def row21 : Row := ⟨8814, [78398757, 113246722, 83165507, 119025527, 121447628, 100000000], [0, 2, 3], [[17704820, 349308306, -190015405], [-331412831, -396379429, -590367442], [531097142, -46910036, -255109230]], [0, 1, 2, 3, 4, 5], [24, 35, 50, 52], [(24, 24, [0, 1, 2, 3, 4, 5]), (35, 35, [0, 1, 2, 3, 4, 5]), (50, 50, [0, 1, 2, 3, 4, 5]), (52, 52, [0, 1, 2, 3, 4, 5])]⟩
theorem positive21 : certified row21 = true := by decide +kernel
#print axioms positive21

def row23 : Row := ⟨20353, [426586334, 384390889, 100000000], [0, 1], [[11634238678, -1536372917], [9441121149, 494046761]], [0, 1, 1, 0, 2, 2], [5, 6, 25], [(5, 5, [0, 1, 2, 3, 4, 5]), (6, 6, [0, 1, 2, 3, 4, 5]), (10, 5, [3, 2, 1, 0, 4, 5]), (25, 25, [0, 1, 2, 3, 4, 5]), (41, 25, [0, 1, 2, 3, 5, 4])]⟩
theorem positive23 : certified row23 = true := by decide +kernel
#print axioms positive23

def row25 : Row := ⟨5033, [111365224, 117832433, 105747033, 95285920, 77525025, 100000000], [1, 3, 4], [[548710107, -113868519, -150928700], [141003490, -257671452, 450562816], [-316115378, -537503153, -370451092]], [0, 1, 2, 3, 4, 5], [10, 37, 41, 52], [(10, 10, [0, 1, 2, 3, 4, 5]), (37, 37, [0, 1, 2, 3, 4, 5]), (41, 41, [0, 1, 2, 3, 4, 5]), (52, 52, [0, 1, 2, 3, 4, 5])]⟩
theorem positive25 : certified row25 = true := by decide +kernel
#print axioms positive25

def row26 : Row := ⟨8847, [137405114, 99396174, 155259321, 235362476, 100000000], [0, 3], [[481057997, 975114476], [2276816651, 481057996]], [0, 1, 2, 3, 1, 4], [10, 33, 38], [(10, 10, [0, 1, 2, 3, 4, 5]), (24, 10, [0, 4, 2, 3, 1, 5]), (33, 33, [0, 1, 2, 3, 4, 5]), (38, 38, [0, 1, 2, 3, 4, 5]), (52, 38, [0, 4, 2, 3, 1, 5])]⟩
theorem positive26 : certified row26 = true := by decide +kernel
#print axioms positive26

def row31 : Row := ⟨4907, [54686394, 184093920, 145608689, 100000000], [1], [[1534316314]], [0, 1, 0, 2, 2, 3], [10, 41], [(10, 10, [0, 1, 2, 3, 4, 5]), (18, 10, [2, 1, 0, 4, 3, 5]), (41, 41, [0, 1, 2, 3, 4, 5]), (52, 41, [2, 1, 0, 4, 3, 5])]⟩
theorem positive31 : certified row31 = true := by decide +kernel
#print axioms positive31

def row37 : Row := ⟨28711, [82842712, 100000000], [0], [[1131370844]], [0, 1, 1, 0, 1, 1], [10, 18], [(10, 10, [0, 1, 2, 3, 4, 5]), (12, 10, [0, 2, 1, 3, 4, 5]), (17, 10, [3, 4, 5, 0, 1, 2]), (18, 18, [0, 1, 2, 3, 4, 5]), (20, 18, [0, 2, 1, 3, 4, 5]), (33, 10, [3, 5, 4, 0, 1, 2]), (34, 18, [0, 1, 2, 3, 5, 4]), (36, 18, [0, 2, 1, 3, 5, 4])]⟩
theorem positive37 : certified row37 = true := by decide +kernel
#print axioms positive37

def row39 : Row := ⟨8815, [123305038, 85764281, 100000000], [0], [[916880763]], [0, 1, 1, 0, 2, 2], [24, 50], [(24, 24, [0, 1, 2, 3, 4, 5]), (33, 24, [3, 1, 2, 0, 5, 4]), (50, 50, [0, 1, 2, 3, 4, 5]), (52, 50, [0, 2, 1, 3, 4, 5])]⟩
theorem positive39 : certified row39 = true := by decide +kernel
#print axioms positive39

def row41 : Row := ⟨5097, [100317537, 149170047, 73437534, 100000000], [0, 1], [[158235894, 474707682], [901064181, 316471787]], [0, 1, 0, 2, 2, 3], [2, 37, 41], [(2, 2, [0, 1, 2, 3, 4, 5]), (37, 37, [0, 1, 2, 3, 4, 5]), (41, 41, [0, 1, 2, 3, 4, 5]), (52, 41, [2, 1, 0, 4, 3, 5])]⟩
theorem positive41 : certified row41 = true := by decide +kernel
#print axioms positive41

def row42 : Row := ⟨21225, [88286213, 116040081, 95096570, 76640813, 111522639, 100000000], [1, 3, 4], [[19692849, 537462829, -257508019], [-345980344, -304249760, -561757779], [533094381, 61423433, -215777436]], [0, 1, 2, 3, 4, 5], [20, 34, 37, 41], [(20, 20, [0, 1, 2, 3, 4, 5]), (34, 34, [0, 1, 2, 3, 4, 5]), (37, 37, [0, 1, 2, 3, 4, 5]), (41, 41, [0, 1, 2, 3, 4, 5])]⟩
theorem positive42 : certified row42 = true := by decide +kernel
#print axioms positive42

def row46 : Row := ⟨31394, [146044177, 63082421, 84370156, 45225362, 100000000], [2, 3], [[-744438427, -567219521], [409566135, -195000308]], [0, 1, 2, 3, 4, 3], [11, 17, 20], [(11, 11, [0, 1, 2, 3, 4, 5]), (17, 17, [0, 1, 2, 3, 4, 5]), (20, 20, [0, 1, 2, 3, 4, 5]), (35, 11, [0, 1, 2, 5, 4, 3])]⟩
theorem positive46 : certified row46 = true := by decide +kernel
#print axioms positive46

def row47 : Row := ⟨17015, [76357004, 125711904, 106331230, 100000000], [0, 2], [[619855211, -36815993], [299878787, 1517950595]], [0, 1, 1, 1, 2, 3], [17, 18, 34], [(17, 17, [0, 1, 2, 3, 4, 5]), (18, 18, [0, 1, 2, 3, 4, 5]), (20, 18, [0, 2, 1, 3, 4, 5]), (24, 18, [0, 3, 1, 2, 4, 5]), (34, 34, [0, 1, 2, 3, 4, 5]), (36, 34, [0, 2, 1, 3, 4, 5]), (40, 34, [0, 3, 1, 2, 4, 5])]⟩
theorem positive47 : certified row47 = true := by decide +kernel
#print axioms positive47

def row55 : Row := ⟨18168, [204292799, 120801026, 133347938, 100000000], [0, 1], [[8025305649, 4864086632], [1448064198, -434662482]], [0, 1, 1, 2, 3, 0], [3, 9, 24], [(3, 3, [0, 1, 2, 3, 4, 5]), (5, 3, [0, 2, 1, 3, 4, 5]), (9, 9, [0, 1, 2, 3, 4, 5]), (24, 24, [0, 1, 2, 3, 4, 5]), (34, 3, [5, 1, 2, 3, 4, 0]), (36, 3, [5, 2, 1, 3, 4, 0]), (40, 9, [5, 1, 2, 3, 4, 0])]⟩
theorem positive55 : certified row55 = true := by decide +kernel
#print axioms positive55

def row56 : Row := ⟨29481, [623883153, 632654507, 770670481, 100000000], [1, 2], [[-1565710967, 4518969325], [9145875120, 7632968921]], [0, 1, 0, 2, 2, 3], [9, 10, 37], [(9, 9, [0, 1, 2, 3, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (18, 10, [2, 1, 0, 4, 3, 5]), (20, 9, [2, 1, 0, 4, 3, 5]), (37, 37, [0, 1, 2, 3, 4, 5])]⟩
theorem positive56 : certified row56 = true := by decide +kernel
#print axioms positive56

def row58 : Row := ⟨6969, [85168527, 89045167, 100000000], [0, 1], [[554161954, -297900777], [274116951, -1179220181]], [0, 1, 0, 2, 2, 1], [5, 9, 10], [(5, 5, [0, 1, 2, 3, 4, 5]), (9, 9, [0, 1, 2, 3, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (18, 10, [2, 1, 0, 4, 3, 5]), (20, 9, [2, 1, 0, 4, 3, 5]), (40, 10, [0, 5, 2, 3, 4, 1]), (48, 10, [2, 5, 0, 4, 3, 1])]⟩
theorem positive58 : certified row58 = true := by decide +kernel
#print axioms positive58

def row61 : Row := ⟨2927, [122558496, 135370210, 70162721, 96357369, 100000000], [0, 1], [[767767169, 897282894], [1457631659, 383883584]], [0, 1, 1, 2, 3, 4], [18, 33, 56], [(18, 18, [0, 1, 2, 3, 4, 5]), (20, 18, [0, 2, 1, 3, 4, 5]), (33, 33, [0, 1, 2, 3, 4, 5]), (56, 56, [0, 1, 2, 3, 4, 5])]⟩
theorem positive61 : certified row61 = true := by decide +kernel
#print axioms positive61

def row64 : Row := ⟨19303, [120176335, 79169145, 123676089, 100000000], [1, 2], [[-58976164, 693096299], [1577961186, 961817093]], [0, 1, 1, 0, 2, 3], [17, 18, 33], [(17, 17, [0, 1, 2, 3, 4, 5]), (18, 18, [0, 1, 2, 3, 4, 5]), (20, 18, [0, 2, 1, 3, 4, 5]), (24, 17, [3, 1, 2, 0, 4, 5]), (33, 33, [0, 1, 2, 3, 4, 5]), (40, 33, [3, 1, 2, 0, 4, 5])]⟩
theorem positive64 : certified row64 = true := by decide +kernel
#print axioms positive64

def row67 : Row := ⟨20731, [137228132, 100000000], [0], [[1671145491]], [0, 0, 1, 1, 0, 1], [9, 44], [(9, 9, [0, 1, 2, 3, 4, 5]), (20, 9, [4, 0, 5, 2, 1, 3]), (34, 9, [1, 0, 2, 5, 4, 3]), (44, 44, [0, 1, 2, 3, 4, 5])]⟩
theorem positive67 : certified row67 = true := by decide +kernel
#print axioms positive67

def row70 : Row := ⟨13117, [157158815, 207163665, 55591887, 89444297, 113547933, 100000000], [0, 1, 3], [[1138798902, 484879829, 433397828], [821263260, 1148932619, 1598641348], [97014399, 473255127, -148689000]], [0, 1, 2, 3, 4, 5], [5, 10, 18, 52], [(5, 5, [0, 1, 2, 3, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (18, 18, [0, 1, 2, 3, 4, 5]), (52, 52, [0, 1, 2, 3, 4, 5])]⟩
theorem positive70 : certified row70 = true := by decide +kernel
#print axioms positive70

def row73 : Row := ⟨6971, [77133789, 125002500, 100000000], [0], [[671210376]], [0, 1, 0, 2, 2, 1], [9, 10], [(9, 9, [0, 1, 2, 3, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (18, 10, [2, 1, 0, 4, 3, 5]), (20, 9, [2, 1, 0, 4, 3, 5]), (40, 10, [0, 5, 2, 3, 4, 1]), (48, 10, [2, 5, 0, 4, 3, 1])]⟩
theorem positive73 : certified row73 = true := by decide +kernel
#print axioms positive73

def row75 : Row := ⟨31289, [144138391, 166711138, 148490353, 100000000], [0, 1, 2], [[1564988152, 1675713461, 2124792540], [1541207340, 710151774, 3228130159], [847250480, 2213041781, 2332193406]], [0, 1, 0, 2, 2, 3], [5, 9, 10, 34], [(5, 5, [0, 1, 2, 3, 4, 5]), (9, 9, [0, 1, 2, 3, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (18, 10, [2, 1, 0, 4, 3, 5]), (20, 9, [2, 1, 0, 4, 3, 5]), (34, 34, [0, 1, 2, 3, 4, 5])]⟩
theorem positive75 : certified row75 = true := by decide +kernel
#print axioms positive75

def row76 : Row := ⟨6973, [47892932, 51908047, 47209937, 80168055, 100000000], [0, 2, 3], [[404362244, 190143650, 80818758], [-221990121, -601803147, -795637944], [61623285, 629458673, -241536403]], [0, 1, 2, 3, 4, 1], [5, 10, 18, 20], [(5, 5, [0, 1, 2, 3, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (18, 18, [0, 1, 2, 3, 4, 5]), (20, 20, [0, 1, 2, 3, 4, 5]), (40, 10, [0, 5, 2, 3, 4, 1]), (48, 18, [0, 5, 2, 3, 4, 1])]⟩
theorem positive76 : certified row76 = true := by decide +kernel
#print axioms positive76

def row81 : Row := ⟨5885, [34636278, 14363713, 15879055, 100000000], [0, 1], [[259000252, 181409809], [60469937, 268365358]], [0, 1, 2, 1, 1, 3], [5, 34, 36], [(5, 5, [0, 1, 2, 3, 4, 5]), (34, 34, [0, 1, 2, 3, 4, 5]), (36, 36, [0, 1, 2, 3, 4, 5]), (40, 34, [0, 3, 2, 1, 4, 5]), (48, 34, [0, 4, 2, 1, 3, 5])]⟩
theorem positive81 : certified row81 = true := by decide +kernel
#print axioms positive81

def row83 : Row := ⟨29673, [51464395, 155143879, 131251424, 100000000], [1, 2], [[1147505772, 960215250], [480107626, 1440322877]], [0, 1, 0, 2, 2, 3], [2, 9, 37], [(2, 2, [0, 1, 2, 3, 4, 5]), (9, 9, [0, 1, 2, 3, 4, 5]), (20, 9, [2, 1, 0, 4, 3, 5]), (37, 37, [0, 1, 2, 3, 4, 5])]⟩
theorem positive83 : certified row83 = true := by decide +kernel
#print axioms positive83

def row84 : Row := ⟨22142, [61803399, 100000000], [0], [[1118033992]], [0, 1, 0, 0, 0, 1], [3, 34], [(3, 3, [0, 1, 2, 3, 4, 5]), (18, 3, [4, 1, 2, 3, 0, 5]), (34, 34, [0, 1, 2, 3, 4, 5]), (36, 3, [2, 5, 0, 4, 3, 1]), (40, 3, [3, 5, 0, 4, 2, 1])]⟩
theorem positive84 : certified row84 = true := by decide +kernel
#print axioms positive84

def row86 : Row := ⟨21497, [161201199, 125358196, 107113629, 97274953, 100000000], [0, 1, 3], [[1121828685, 3015971801, 2593171626], [1369604267, 1142181065, 1192945217], [91468911, -321038279, 778382832]], [0, 1, 2, 3, 4, 0], [2, 5, 9, 20], [(2, 2, [0, 1, 2, 3, 4, 5]), (5, 5, [0, 1, 2, 3, 4, 5]), (9, 9, [0, 1, 2, 3, 4, 5]), (20, 20, [0, 1, 2, 3, 4, 5]), (36, 5, [5, 1, 2, 3, 4, 0]), (40, 9, [5, 1, 2, 3, 4, 0])]⟩
theorem positive86 : certified row86 = true := by decide +kernel
#print axioms positive86

def row87 : Row := ⟨15165, [79130850, 140597032, 126595547, 100000000], [0, 1], [[680419881, 34549099], [1845793608, 2295687057]], [0, 1, 1, 0, 2, 3], [5, 18, 48], [(5, 5, [0, 1, 2, 3, 4, 5]), (10, 5, [3, 2, 1, 0, 4, 5]), (18, 18, [0, 1, 2, 3, 4, 5]), (20, 18, [3, 2, 1, 0, 4, 5]), (48, 48, [0, 1, 2, 3, 4, 5])]⟩
theorem positive87 : certified row87 = true := by decide +kernel
#print axioms positive87

def row88 : Row := ⟨7099, [69459907, 65298148, 115278642, 95374710, 100000000], [0, 1, 3], [[479863073, 50953483, -187120606], [334121413, 519279218, 74931007], [-984346292, -314968411, -825238138]], [0, 0, 1, 2, 3, 4], [9, 20, 40, 48], [(9, 9, [0, 1, 2, 3, 4, 5]), (10, 9, [1, 0, 2, 3, 4, 5]), (20, 20, [0, 1, 2, 3, 4, 5]), (40, 40, [0, 1, 2, 3, 4, 5]), (48, 48, [0, 1, 2, 3, 4, 5])]⟩
theorem positive88 : certified row88 = true := by decide +kernel
#print axioms positive88

def row91 : Row := ⟨22387, [107823300, 71882200, 100000000], [0, 1], [[505139717, -275325664], [37250645, -782568776]], [0, 1, 1, 0, 2, 2], [9, 17, 18], [(9, 9, [0, 1, 2, 3, 4, 5]), (17, 17, [0, 1, 2, 3, 4, 5]), (18, 18, [0, 1, 2, 3, 4, 5]), (36, 18, [3, 2, 1, 0, 5, 4]), (40, 17, [3, 2, 1, 0, 5, 4])]⟩
theorem positive91 : certified row91 = true := by decide +kernel
#print axioms positive91

def row96 : Row := ⟨22269, [64029671, 75514582, 104984658, 105010874, 100000000], [0, 1, 3], [[552194100, 242602768, 418216972], [209108486, 290701442, 953697283], [242602770, 862319374, 581402889]], [0, 1, 2, 1, 3, 4], [5, 16, 34, 36], [(5, 5, [0, 1, 2, 3, 4, 5]), (16, 16, [0, 1, 2, 3, 4, 5]), (34, 34, [0, 1, 2, 3, 4, 5]), (36, 36, [0, 1, 2, 3, 4, 5]), (40, 34, [0, 3, 2, 1, 4, 5])]⟩
theorem positive96 : certified row96 = true := by decide +kernel
#print axioms positive96

def row99 : Row := ⟨24538, [66198155, 117164924, 49735998, 100000000], [1, 2], [[2563154766, 2127636524], [-63154776, 372363466]], [0, 1, 2, 1, 3, 2], [3, 6, 16], [(3, 3, [0, 1, 2, 3, 4, 5]), (6, 6, [0, 1, 2, 3, 4, 5]), (9, 3, [0, 3, 5, 1, 4, 2]), (16, 16, [0, 1, 2, 3, 4, 5]), (40, 6, [0, 3, 5, 1, 4, 2])]⟩
theorem positive99 : certified row99 = true := by decide +kernel
#print axioms positive99

def row105 : Row := ⟨32667, [63397460, 86602540, 100000000], [0, 1], [[672649733, 119818515], [577350267, 505181485]], [0, 1, 0, 1, 2, 2], [6, 10, 16], [(6, 6, [0, 1, 2, 3, 4, 5]), (9, 6, [2, 3, 0, 1, 4, 5]), (10, 10, [0, 1, 2, 3, 4, 5]), (16, 16, [0, 1, 2, 3, 4, 5]), (32, 16, [0, 1, 2, 3, 5, 4])]⟩
theorem positive105 : certified row105 = true := by decide +kernel
#print axioms positive105

end EGUAtlas4
