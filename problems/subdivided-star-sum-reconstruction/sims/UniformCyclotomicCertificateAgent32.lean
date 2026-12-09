import Std

/- Finite arithmetic subcertificates for the all-order ten-term relation.
   No mathematical statements about complex roots are hidden in this code:
   those deductions and the elementary partition recursion are proved in the manuscript. -/
namespace Agent32
abbrev Form := Int × Int × Int
abbrev Partition := List (List Nat)

def forms : Array Form := #[(3,1,2),(3,1,1),(2,1,1),(2,1,0),(2,0,1),
                            (1,1,1),(1,0,2),(1,0,1),(0,0,1),(0,0,0)]
def minus (a b : Form) : Form := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def det2 (a b : Form) : Int := a.1*b.2.1-a.2.1*b.1
def det3 (a b c : Form) : Int := det2 a b*c.2.2-det2 a c*b.2.2+det2 b c*a.2.2

def insertBlock (a : Nat) : Partition → List Partition
  | [] => []
  | b::bs => ((a::b)::bs) :: (insertBlock a bs).map (fun p => b::p)
def partitions : List Nat → List Partition
  | [] => [[]]
  | a::as => (partitions as).flatMap (fun p => ([a]::p)::insertBlock a p)
def noSingleton (p : Partition) : Bool := p.all (fun b => b.length >= 2)
def rows (p : Partition) : List Form := p.flatMap fun b =>
  match b with
  | [] => []
  | a::as => as.map (fun k => minus forms[k]! forms[a]!)
def rowPairs : List Form → List (Form × Form)
  | [] => []
  | a::as => (as.map (fun b => (a,b))) ++ rowPairs as

def small (x : Int) : Bool := x != 0 && x.natAbs <= 8

def rank1ok (rs : List Form) : Bool :=
  rs.any (fun a => a.1 == 0 && a.2.1 == 0 && small a.2.2) ||
  (rowPairs rs).any (fun (a,b) =>
    small (a.1*b.2.2-a.2.2*b.1) || small (a.2.1*b.2.2-a.2.2*b.2.1))

-- (numerator of i, numerator of h, common positive denominator)
def allowed : List Form := [(-2,2,1),(-1,-1,1),(-1,0,1),(-1,1,1),
  (-1,2,2),(-1,3,2),(0,0,1),(1,-3,1),(1,-2,1)]
def allowedPair (A B D : Int) : Bool := allowed.any (fun t =>
  A*t.2.2 == D*t.1 && B*t.2.2 == D*t.2.1)

def verifyPartition (p : Partition) : Bool :=
  let rs := rows p
  match (rowPairs rs).find? (fun (a,b) => det2 a b != 0) with
  | none => rank1ok rs
  | some (a,b) =>
    let D := det2 a b
    let g := rs.foldl (fun g c => Nat.gcd g (det3 a b c).natAbs) 0
    if D.natAbs > 4 then false
    else if g != 0 then g <= 8
    else
      let A := a.2.1*b.2.2-a.2.2*b.2.1
      let B := a.2.2*b.1-a.1*b.2.2
      let vals := forms.toList.map (fun f => f.1*A+f.2.1*B+f.2.2*D)
      allowedPair A B D && vals.all (fun u => vals.all (fun v => (u-v).natAbs <= 8))

def pcheck : Bool :=
  let ps := (partitions (List.range 10)).filter noSingleton
  ps.length == 17722 && ps.all verifyPartition

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem partition_certificate : pcheck = true := by native_decide

#print axioms partition_certificate

def evaluators : List (Nat × Nat × Nat) := [
  (2,100000007,100000006), (3,100000039,8694902), (4,100000037,55387563), (5,100000081,83975393),
  (6,100000039,8694903), (7,100000223,55174320), (8,100000049,14616225), (9,100000081,37231913),
  (10,100000081,82502961), (12,100000081,38656860), (14,100000223,47056305), (15,100000081,85649628),
  (16,100000049,74068548), (18,100000081,50208648), (20,100000081,16305591), (21,100000237,55201375),
  (24,100000081,12173605), (25,100000651,12204995), (28,100000237,74047643), (30,100000081,65502465),
  (35,99999971,13464702), (36,100000081,17433657), (40,100000081,10146423), (42,100000237,29612091),
  (45,100000081,44399445), (48,100000081,21456113), (49,100000279,99173217), (50,100000651,51686447),
  (56,100000937,57482434), (60,100000081,67157139), (63,100000279,22321647), (70,99999971,75909906),
  (75,100000651,40825338), (80,100000081,45435399), (84,100000237,19116532), (90,100000081,80452427),
  (98,100000279,82719929), (105,100001581,57116636), (112,100001329,18952499), (120,100000081,93138368),
  (126,100000279,7088706), (140,100001581,82435829), (147,100000279,26005266), (150,100000651,87739072),
  (168,100001329,40513146), (175,100001651,47779440), (180,100000081,66010094), (210,100001581,5531414),
  (240,100000081,82514074), (245,100001651,41393719), (252,100002169,96310828), (280,100004521,1090834),
  (294,100000279,30198591), (315,100001791,75660233), (336,100001329,90141231), (350,100001651,29586631),
  (420,100001581,62715730), (490,100001651,93936789), (525,100010401,62414679), (560,100009841,42347604),
  (630,100001791,98806126), (735,100011451,70646777), (840,99999481,74436030), (1050,100010401,48018104),
  (1260,100002421,83649136), (1470,100011451,64655279), (1680,100010401,12919120)]

def powers (n p r : Nat) : Array Nat := Id.run do
  let mut out := #[]
  let mut v := 1
  for _ in [:n+1] do
    out := out.push v
    v := v*r % p
  return out

def primeCheck (p : Nat) : Bool :=
  p >= 2 && (List.range (Nat.sqrt p - 1)).all (fun k => p % (k+2) != 0)

def generic (n i h : Nat) : Bool :=
  (i == 1 && (h+3)%n == 0) || ((2*i+1)%n == 0 && (2*h+n*3-3)%n == 0)

def exceptional (n i h : Nat) : Bool :=
  [(3,0,1),(3,0,2),(3,1,1),(3,2,2),(24,21,8),(42,23,30)].contains (n,i,h)

def residueCheck (n p r : Nat) : Bool := Id.run do
  if !primeCheck p then return false
  let arr := powers n p r
  if arr[n]! != 1 then return false
  if !(List.range (n-1)).all (fun j => arr[j+1]! != 1) then return false
  for i in [:n] do
    for h in [:n] do
      if Nat.gcd (i+h) n == 1 then
        let l := arr[(3*i+h+2)%n]! + arr[(3*i+h+1)%n]! + arr[(2*i+h+1)%n]! + arr[(2*i+h)%n]! + arr[(2*i+1)%n]!
        let t := arr[(i+h+1)%n]! + arr[(i+2)%n]! + arr[(i+1)%n]! + arr[1]! + 1
        if (l%p == t%p) != (generic n i h || exceptional n i h) then return false
  return true

def boundedCheck : Bool :=
  let orders := (List.range 1681).filter (fun n => n >= 2 && n / Nat.gcd n 210 <= 8)
  orders.length == 67 && evaluators.map Prod.fst == orders &&
    evaluators.all (fun (n,p,r) => residueCheck n p r)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem bounded_certificate : boundedCheck = true := by native_decide

#print axioms bounded_certificate
end Agent32
