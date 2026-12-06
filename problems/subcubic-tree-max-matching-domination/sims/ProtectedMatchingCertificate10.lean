import Std

namespace ProtectedMatchingCertificate10

-- All arithmetic below is integer. Fractions are never rounded; the fixed
-- positive common scale is separately checked to be divisible by every atom.
abbrev Fr := Int × Nat
def f (n : Int) (d : Nat := 1) : Fr := (n,d)
def plus (u v : Fr) : Fr := (u.1*Int.ofNat v.2+v.1*Int.ofNat u.2,u.2*v.2)
def neg (u : Fr) : Fr := (-u.1,u.2)
def minus (u v : Fr) : Fr := plus u (neg v)
def times (u v : Fr) : Fr := (u.1*v.1,u.2*v.2)
def power (u : Fr) (n : Nat) : Fr := (u.1^n,u.2^n)
def den : Nat := 10000000000
def scale : Nat := den*100^16*2^8*3*4*7*13*5*8*11*14*17*20*23
def sc (r : Fr) : Int := r.1 * Int.ofNat (scale/r.2)
def exactAtom (r : Fr) : Bool := r.2 > 0 && scale % r.2 == 0
def lam (i : Nat) : Fr := f ([847179460,2716220152,2003465654,4433162554] : List Int)[i]! den
def eta (i : Nat) : Int := sc (f ([15305005,16178718,10585518,29972775,16382154,14151023,5535787] : List Int)[i]! den)
def mu (i : Nat) : Int := sc (f ([-100929698,98650513,5374453,29903223,100901877,29903223,19317705,19317705,-10627249,111529127,0,42781837,85121856,32196319,0] : List Int)[i]! den)
-- S1f,S2f,S3f,Lm,P,Tm,Tf-f,Of,S1m,S2m,S3m,Lf,Tf-m,Om.
def kind (i : Nat) : Nat := [0,1,2,3,4,5,5,6,0,1,2,3,5,6][i]!
def cap (i : Nat) : Nat := [2,3,4,1,1,3,3,0,2,3,4,1,3,0][i]!
def extF (i : Nat) : Nat := [1,2,3,1,1,3,2,0,1,2,3,0,2,0][i]!
def extM (i : Nat) : Nat := [1,1,1,0,0,0,1,0,1,1,1,1,1,0][i]!
def oppF (i : Nat) : Nat := [0,0,0,3,1,1,0,0,0,0,0,2,0,0][i]!
def oppM (i : Nat) : Nat := [0,0,0,0,0,0,1,0,0,0,0,1,1,0][i]!
def outside (i j : Nat) : Nat :=
  let overlap := min (oppF i) (min (extF j) 1) + min (oppM i) (extF j) + min (oppF i) (if j < 8 then extM j else 0)
  oppF i + oppM i - min overlap (cap j-1)
def kp (i j : Nat) : Nat × Nat := (min (kind i) (kind j),max (kind i) (kind j))
def tracked : List Nat := (List.range 14).filter (fun i => kind i < 6)
def pairs : List (Nat × Nat) := tracked.flatMap (fun i => (tracked.filter (fun j => i<=j && i<8)).map (fun j => (i,j)))
def conflicts : List (Nat × Nat) := pairs.filter (fun (i,j) => kp i j != (0,4) && ((kind i >= 3 && outside i j == 0) || (kind j >= 3 && outside j i == 0)))
def individualData : List ((Nat × Nat) × Int) :=
  [((1,4),46913499),((2,4),19387257),((2,5),9247233),((2,6),9247233),
   ((2,11),15821752),((2,12),9247233),((4,5),19387257),((4,6),19387257),
   ((4,9),46913499),((4,10),19387257),((4,12),19387257),((5,6),5535787),
   ((5,10),9247233),((5,12),5535787),((6,6),5535787),((6,10),9247233),((6,12),5535787)]
def individual (i j : Nat) : Int := sc (f ((individualData.find? (fun p => p.1 == (i,j))).map Prod.snd |>.getD 0) den)
def zs : List Fr := [f 33 100,f 34 100]
def hit (a : Fr) (k : Nat) : Fr := minus (f 1) (power a k)
def g (z : Fr) (i j : Nat) : Fr :=
  let a := minus (f 1) z
  times (times (times (power a (cap i+cap j-1)) (if kind i >=3 then hit a (max 1 (outside i j)) else f 1))
    (if kind j >=3 then hit a (max 1 (outside j i)) else f 1)) (f 1 (3*(cap i+cap j)-1))
def gAtoms (i j : Nat) : List Fr := [times (lam 2) (g zs[0]! i j),times (lam 3) (g zs[1]! i j)]
def G (i j : Nat) : Int := ((gAtoms i j).map sc).foldl (·+·) 0
def low (z : Fr) (d : Nat) : Fr := if d == 0 then z else minus z (times (hit (minus (f 1) z) d) (f 1 d))
def lowAtoms (d : Nat) : List Fr := [times (lam 2) (low zs[0]! d),times (lam 3) (low zs[1]! d)]
def lowWeight (d : Nat) : Int := ((lowAtoms d).map sc).foldl (·+·) 0
abbrev Cfg := List Nat
def wedge (c : Cfg) (i j : Nat) : Int := Int.ofNat (if i==j then c[i]!*(c[i]!-1)/2 else c[i]!*c[j]!)
def cfgWeight (i j : Nat) : Int := G i j - individual i j -
  (if kp i j == (0,3) then eta 3 else 0) - (if kp i j == (1,3) then 2*eta 4 else 0) - (if (i,j)==(3,5) then eta 6 else 0)
-- Cached integer weights; the theorem below checks their exact formula values.
def wTable : List (List Int) := [[229795376515645279106826240000000000000000000000000000, 119744916633618178484546764800000000000000000000000000, 65404686898268748044166856704000000000000000000000000, 226530601575796139943883161600000000000000000000000000, 160477966730504909519953920000000000000000000000000000, 40324939685720413002344153088000000000000000000000000, 40324939685720413002344153088000000000000000000000000, 0, 229795376515645279106826240000000000000000000000000000, 119744916633618178484546764800000000000000000000000000, 65404686898268748044166856704000000000000000000000000, 226530601575796139943883161600000000000000000000000000, 40324939685720413002344153088000000000000000000000000, 0], [0, 65404686898268748044166856704000000000000000000000000, 36874157043722648695824025927680000000000000000000000, 33271174069059105297403084800000000000000000000000000, 14217370744307069457403084800000000000000000000000000, 22023325670359749578491532083200000000000000000000000, 22023325670359749578491532083200000000000000000000000, 0, 119744916633618178484546764800000000000000000000000000, 65404686898268748044166856704000000000000000000000000, 36874157043722648695824025927680000000000000000000000, 33271174069059105297403084800000000000000000000000000, 22023325670359749578491532083200000000000000000000000, 0], [0, 0, 21268668872781607337465180916940800000000000000000000, 40324939685720413002344153088000000000000000000000000, 14217370575626261322344153088000000000000000000000000, -37464674184025662260932126801920000000000000000000, -37464674184025662260932126801920000000000000000000, 0, 65404686898268748044166856704000000000000000000000000, 36874157043722648695824025927680000000000000000000000, 21268668872781607337465180916940800000000000000000000, 19018806291874632522344153088000000000000000000000000, -37464674184025662260932126801920000000000000000000, 0], [0, 0, 0, 576808795391709804302237949337927680000000000000000000, 274320045501931584389852371353600000000000000000000000, 35902019120261830988825262489600000000000000000000000, 26070104836487071759874162688000000000000000000000000, 0, 226530601575796139943883161600000000000000000000000000, 84593824578157812754932006912000000000000000000000000, 67067549428300108919083870617600000000000000000000000, 576808795391709804302237949337927680000000000000000000, 43356706582302529868825262489600000000000000000000000, 0], [0, 0, 0, 0, 130465129853140885564489728000000000000000000000000000, -37464273607079920125837312000000000000000000000000, -37464273607079920125837312000000000000000000000000, 0, 160477966730504909519953920000000000000000000000000000, 14217370744307069457403084800000000000000000000000000, 14217370575626261322344153088000000000000000000000000, 274320045501931584389852371353600000000000000000000000, -37464273607079920125837312000000000000000000000000, 0], [0, 0, 0, 0, 0, 7417222329155278687033805173555200000000000000000000, -37465132885420192966194826444800000000000000000000, 0, 40324939685720413002344153088000000000000000000000000, 22023325670359749578491532083200000000000000000000000, -37464674184025662260932126801920000000000000000000, 26070104836487071759874162688000000000000000000000000, -37465132885420192966194826444800000000000000000000, 0], [0, 0, 0, 0, 0, 0, -37465132885420192966194826444800000000000000000000, 0, 40324939685720413002344153088000000000000000000000000, 22023325670359749578491532083200000000000000000000000, -37464674184025662260932126801920000000000000000000, 26070104836487071759874162688000000000000000000000000, -37465132885420192966194826444800000000000000000000, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]]
def lTable : List Int := [2920069981211939959603200000000000000000000000000000000, 0, 491960299051098127810560000000000000000000000000000000, 873388948490032313021562880000000000000000000000000000, 1172229129470148331819113676800000000000000000000000000]
def muTable : List Int := [-135915517383193067520000000000000000000000000000000000, 132846285882203013120000000000000000000000000000000000, 7237429365404958720000000000000000000000000000000000, 40268742560489963520000000000000000000000000000000000, 135878052636106260480000000000000000000000000000000000, 40268742560489963520000000000000000000000000000000000, 26013907915694899200000000000000000000000000000000000, 26013907915694899200000000000000000000000000000000000, -14311031092107509760000000000000000000000000000000000, 150189085074849300480000000000000000000000000000000000, 0, 57611541753136250880000000000000000000000000000000000, 114628115689572925440000000000000000000000000000000000, 43356707108341186560000000000000000000000000000000000, 0]
def wt (i j : Nat) : Int := wTable[i]![j]!
def labels (c : Cfg) : List Nat := (List.range 14).flatMap (fun i => List.replicate c[i]! i)
def pairsOf : List Nat → List (Nat × Nat)
  | [] => []
  | a::as => as.map (fun b => (a,b)) ++ pairsOf as
def cfgResidual (c : Cfg) : Int :=
  let ls := labels c
  let lw : Int := match ls with
    | [] => lTable[0]!
    | [i] => if kind i < 6 then lTable[cap i]! else 0
    | _ => 0
  ((pairsOf ls).map (fun (i,j) => wt i j)).foldl (·+·) (0 : Int) + lw - muTable[0]! -
    (ls.map (fun i => muTable[i+1]!)).foldl (·+·) (0 : Int)
-- Every vector of eight nonnegative F counts with sum <= 3, then at most one M incidence.
def counts : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, n => (List.range (n+1)).flatMap (fun a => (counts k (n-a)).map (fun b => a::b))
def cfgsFor (m : Nat) : List Cfg := (counts 8 3).map (fun c => c ++ (List.range 6).map (fun i => if m==i+1 then 1 else 0))
def allCfgs : List Cfg := (List.range 7).flatMap cfgsFor
-- type tag 0=singleton,1=matching pair,2=forest pair
abbrev Demand := Nat × Nat × Nat
def types : List Demand := [(1,0,0),(2,0,0),(3,0,0),(1,1,1),(1,2,1),(1,2,2),(1,3,1),(1,3,2),(2,2,1),(2,2,2),(2,3,1),(2,3,2),(3,3,1),(3,3,2)]
def inc (i j t k : Nat) : Nat :=
  if t==0 then (if k==i-1 then i else if k==8+i-1 then 1 else 0)
  else if (i,j,t)==(1,1,1) then (if k==4 then 2 else 0)
  else if (i,j,t)==(1,3,1) then (if k==3 then 1 else if k==5 then 3 else 0)
  else if (i,j,t)==(1,3,2) then (if k==6 then 2 else if k==11 || k==12 then 1 else 0)
  else if k==7 then i+j-(if t==2 then 2 else 0) else if k==13 && t==2 then 2 else 0
def h (z : Fr) (i j : Nat) : Fr :=
  let a := minus (f 1) z
  if j==0 then power a (i+1) else minus (plus (power a i) (power a j)) (power a (i+j))
def q2 (i j : Nat) : Fr := if j==0 then f 3 7 else minus (f 1) (times (f 4 7) (minus (minus (f 1) (power (f 1 2) i)) (power (f 1 2) j)))
def demandAtoms (i j t : Nat) : List Fr :=
  [f (7*(if t==0 then 1 else 2)-Int.ofNat (i+j)) 13,lam 0,times (lam 1) (q2 i j),times (lam 2) (h zs[0]! i j),times (lam 3) (h zs[1]! i j)]
def demandResidual (i j t : Nat) : Int :=
  let xs := (demandAtoms i j t).map sc
  let x : Int := if t==0 then 1 else 2
  let pf : Int := if t==2 then 1 else 0
  xs[0]!-xs[1]!-xs[2]!-xs[3]!-xs[4]!+eta 0*(Int.ofNat (i+j)-x-pf)+eta 1*((if t==0 then 1 else 0)+2*pf)
    - (if (i,j,t)==(1,1,1) then 2*eta 2 else 0) - (if (i,j,t)==(1,3,2) then eta 5 else 0)
    + ((List.range 14).map (fun k => mu (k+1)*Int.ofNat (inc i j t k))).foldl (·+·) 0
def conflictResidual (i j : Nat) : Int := -G i j + individual i j
  + (if kp i j == (1,4) || kp i j == (2,4) then eta 2 else 0)
  + (if kp i j == (0,5) then eta 3 else 0) + (if kp i j == (1,5) then eta 4 else 0)
  + (if kp i j == (2,3) then eta 5 else 0) + (if (i,j)==(5,5) then eta 6 else 0)
def qResidual : Int := ((List.range 4).map (fun i => sc (lam i))).foldl (·+·) 0 - Int.ofNat scale
def yAtoms : List Fr := [f 4 13,times (lam 1) (f 2 7),times (lam 2) zs[0]!,times (lam 3) zs[1]!]
def yResidual : Int := sc yAtoms[0]!-sc yAtoms[1]!-sc yAtoms[2]!-sc yAtoms[3]!-eta 0-eta 1+mu 0
def atoms : List Fr := pairs.flatMap (fun (i,j) => gAtoms i j) ++ (List.range 5).flatMap lowAtoms ++ types.flatMap (fun (i,j,t) => demandAtoms i j t) ++ yAtoms ++ (List.range 4).map lam ++ [f 1 den]
def positive (n : Int) : Bool := decide (400000*n > Int.ofNat scale)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem atom_exactness : atoms.all exactAtom = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census : allCfgs.length = 1155 ∧ types.length = 14 ∧ conflicts.length = 28 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem weights_exact : ((List.range 14).flatMap (fun i => (List.range 14).map (fun j => (i,j)))).all
  (fun (i,j) => wt i j == (if pairs.contains (i,j) then cfgWeight i j else 0)) = true ∧
  (List.range 5).all (fun i => lTable[i]! == lowWeight i) = true ∧
  (List.range 15).all (fun i => muTable[i]! == mu i) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_0 : (cfgsFor 0).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_1 : (cfgsFor 1).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_2 : (cfgsFor 2).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_3 : (cfgsFor 3).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_4 : (cfgsFor 4).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_5 : (cfgsFor 5).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem config_positive_6 : (cfgsFor 6).all (fun c => positive (cfgResidual c)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem type_positive : types.all (fun (i,j,t) => positive (demandResidual i j t)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem conflict_positive : conflicts.all (fun (i,j) => positive (conflictResidual i j)) = true := by decide
theorem q_positive : positive qResidual = true := by decide
theorem y_positive : positive yResidual = true := by decide
#print axioms atom_exactness
#print axioms census
#print axioms weights_exact
#print axioms config_positive_0
#print axioms config_positive_1
#print axioms config_positive_2
#print axioms config_positive_3
#print axioms config_positive_4
#print axioms config_positive_5
#print axioms config_positive_6
#print axioms type_positive
#print axioms conflict_positive
#print axioms q_positive
#print axioms y_positive
end ProtectedMatchingCertificate10
