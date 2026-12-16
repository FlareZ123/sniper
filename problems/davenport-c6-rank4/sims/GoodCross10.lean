import Lean

namespace GoodCross10

def E : List Nat := [4,5,8,12]
def U : List Nat := (List.range 16).filter (fun g => g >= 4 && !(E.contains g))
def caps : List Int := [2,0,2,2]
def hit (w g : Nat) : Bool :=
  ((List.range 4).map (fun i => (w / 2^i % 2) * (g / 2^i % 2))).sum % 2 == 1

def dot (a b : List Int) : Int := (a.zipWith (· * ·) b).sum
def mask (w : Nat) (G : List Nat) : List Int := G.map fun g => if hit w g then 1 else 0
def flips (w : Nat) (d : List Int) : List Int :=
  (mask w E).zipWith (fun h t => if h == 1 then 1-t else t) d

def interior (Q0 : List Nat) (v : Nat) : List Int :=
  U.map fun g => if (Q0.contains g) != hit v g then 1 else 0

def gap (Q0 : List Nat) (v w : Nat) (d : List Int) : Int :=
  dot (mask w U) ((interior Q0 v).map fun t => 1-2*t) +
  dot (mask w E) (d.map fun t => 1-2*t)

abbrev Row := Nat × List Int × Int × List Int
abbrev Key := Nat × Nat × List Int
abbrev Cert := List Nat × List Row × List (List Int × Int)

def certs : List Cert := [
 ([], [
  (5,[-2,0,1,0],1,[0,0,0]),
  (5,[-1,0,1,-1],-2,[0,0,1]),
  (5,[0,0,1,-2],1,[0,0,2]),
  (9,[1,1,-2,0],1,[0,2,0]),
  (9,[1,1,-1,-1],-2,[0,1,1]),
  (13,[-1,0,-1,1],-2,[0,1,0])],
  [([0,0,0],1),([0,2,0],1),([0,0,2],1),([0,1,1],-2),([0,1,0],-2),([0,0,1],-2)]),
 ([6,7],[
  (4,[-2,1,0,1],1,[0,0,0]),
  (4,[-1,0,0,1],-1,[1,0,0]),
  (4,[-1,1,0,0],-1,[0,0,1]),
  (4,[0,0,0,0],1,[1,0,1]),
  (12,[-1,1,0,0],-1,[0,1,0]),
  (12,[0,0,0,0],1,[1,1,0])],
  [([0,0,0],1),([1,1,0],1),([1,0,1],1),([1,0,0],-1),([0,1,0],-1),([0,0,1],-1)]),
 ([6,10],[
  (5,[0,0,0,-1],-1,[0,1,1]),
  (5,[0,0,1,-2],1,[0,0,2]),
  (6,[0,0,0,0],1,[1,1,0]),
  (6,[0,0,1,-1],-1,[1,0,1]),
  (9,[0,0,0,0],1,[1,0,0]),
  (9,[0,1,0,-1],-1,[0,0,1])],
  [([1,1,0],1),([1,0,1],-1),([1,0,0],1),([0,1,1],-1),([0,0,2],1),([0,0,1],-1)]),
 ([6,7,10],[
  (0,[0,0,-1,1],1,[1,1,0]),
  (0,[0,0,0,0],-1,[1,0,1]),
  (0,[0,1,-2,1],-1,[0,2,0]),
  (0,[0,1,-1,0],1,[0,1,1]),
  (4,[0,0,-1,0],1,[0,1,0]),
  (7,[0,0,0,0],-1,[1,0,0])],
  [([1,1,0],1),([1,0,1],-1),([1,0,0],-1),([0,2,0],-1),([0,1,1],1),([0,1,0],1)])]

def validRow (Q0 : List Nat) (r : Row) : Bool :=
  let (v,d,_,_) := r
  d.length == 4 && (caps.zip d).all (fun (c,t) => -c <= t && t <= c+1) &&
  d.sum + (interior Q0 v).sum == 3 &&
  (List.range 16).all (fun w =>
    let G := gap Q0 v w d
    G >= 0 && (G != 0 || (flips w d).sum <= 0))

def terms (Q0 : List Nat) (r : Row) : List (Key × Int) :=
  let (v,d,a,e) := r
  (List.range 16).flatMap fun w =>
    if gap Q0 v w d != 0 then [] else
    let z := flips w d
    let s := z.sum
    let ex := e.zipWith (· + ·) (z.drop 1)
    let v' := v ^^^ w
    if s == -1 then [((v',0,ex),a)]
    else if s == 0 then
      ((v',1,ex),a) :: ((z.take 3).zipIdx.map fun (t,j) => ((v',2+j,ex),a*t))
    else []

def zeroCoeffs {α : Type} [BEq α] (ts : List (α × Int)) : Bool :=
  ts.all fun (k,_) => ((ts.filter fun (l,_) => k == l).map Prod.snd).sum == 0

def validCert (c : Cert) : Bool :=
  let (Q0,rs,want) := c
  rs.all (validRow Q0) && zeroCoeffs (rs.flatMap (terms Q0)) &&
  zeroCoeffs ((rs.map fun (_,_,a,e) => (e,a)) ++ (want.map fun (e,a) => (e,-a)))

theorem exact_24_profiles : certs.all validCert = true := by decide
#print axioms exact_24_profiles

end GoodCross10
