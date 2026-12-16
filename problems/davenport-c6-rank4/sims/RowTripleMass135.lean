import Lean
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace RowTripleMass135

def E : List Nat := [4,5,6,8]
def U : List Nat := (List.range 16).filter (fun g => g >= 4 && !(E.contains g))
def hit (w g : Nat) : Bool :=
  ((List.range 4).map (fun i => (w / 2^i % 2) * (g / 2^i % 2))).sum % 2 == 1
def dot (a b : List Int) : Int := (a.zipWith (· * ·) b).sum
def mask (w : Nat) (G : List Nat) : List Int := G.map fun g => if hit w g then 1 else 0
def flips (w : Nat) (d : List Int) : List Int :=
  (mask w E).zipWith (fun h t => if h == 1 then 1-t else t) d
def interior (Q0 : List Nat) (v : Nat) : List Int :=
  U.map fun g => if (Q0.contains g) != hit v g then 1 else 0
def gap (Q0 : List Nat) (v w : Nat) (d : List Int) : Int :=
  dot (mask w U) ((interior Q0 v).map fun t => 1-2*t) + dot (mask w E) (d.map fun t => 1-2*t)
abbrev Row := Nat × List Int × Nat × Int × List Int
abbrev Key := Nat × Nat × List Int
structure Cert where
  Q0 : List Nat
  caps : List Int
  effective : Bool
  j : Nat
  rows : List Row
  rhs : List (List Int × Int)

def certs : List Cert := [
  { Q0 := [7], caps := [2,2,2,0], effective := true, j := 0,
    rows := [
      (12,[0,0,-1,1],0,1,[2,1,0,0]),
      (12,[0,-1,0,1],0,-1,[1,2,0,0]),
      (12,[-2,1,0,1],0,1,[1,0,0,0]),
      (12,[-2,0,1,1],0,-1,[0,1,0,0]),
      (12,[-1,0,0,1],0,1,[0,2,0,0]),
      (12,[-1,0,0,1],0,-1,[2,0,0,0]),
      (12,[0,0,-1,1],0,-1,[0,1,0,0]),
      (12,[0,-1,0,1],0,1,[1,0,0,0]),
      (12,[-1,1,0,0],0,-1,[1,0,1,0]),
      (10,[1,0,-2,1],0,-1,[1,2,0,0]),
      (10,[0,1,-2,1],0,1,[0,2,0,0]),
      (10,[1,0,-1,0],0,1,[1,1,1,0]),
      (10,[0,1,-1,0],0,-1,[0,1,1,0]),
      (12,[-1,0,1,0],0,1,[0,1,1,0]),
      (9,[1,-2,0,1],0,1,[2,1,0,0]),
      (9,[0,-2,1,1],0,-1,[2,0,0,0]),
      (9,[1,-1,0,0],0,-1,[1,1,1,0]),
      (9,[0,-1,1,0],0,1,[1,0,1,0])],
    rhs := [([0,1,0,0],-2),([0,2,0,0],2),([1,0,0,0],2),([1,2,0,0],-2),([2,0,0,0],-2),([2,1,0,0],2)] },
  { Q0 := [7], caps := [2,2,2,0], effective := true, j := 0,
    rows := [
      (12,[0,0,0,0],0,1,[0,2,1,0]),
      (12,[0,0,0,0],0,-1,[0,0,1,0]),
      (12,[0,-1,0,1],0,1,[1,0,0,0]),
      (9,[1,-2,0,1],0,1,[2,1,0,0]),
      (9,[0,-2,1,1],0,-1,[2,0,0,0]),
      (9,[1,-1,0,0],0,-1,[1,1,1,0]),
      (9,[0,-1,1,0],0,1,[1,0,1,0]),
      (12,[0,-1,0,1],0,-1,[1,2,0,0])],
    rhs := [([0,0,1,0],-1),([0,2,1,0],1),([1,0,0,0],1),([1,0,1,0],1),([1,1,1,0],-1),([1,2,0,0],-1),([2,0,0,0],-1),([2,1,0,0],1)] },
  { Q0 := [10,12], caps := [2,2,2,0], effective := true, j := 0,
    rows := [
      (13,[0,0,0,0],0,1,[2,0,1,0]),
      (13,[0,0,0,0],0,-1,[0,0,1,0]),
      (13,[0,0,-1,1],0,-1,[2,1,0,0]),
      (11,[1,0,-2,1],0,1,[1,2,0,0]),
      (13,[0,0,-1,1],0,1,[0,1,0,0]),
      (10,[0,0,-2,1],0,-1,[0,2,0,0]),
      (10,[0,0,-1,0],0,1,[0,1,1,0]),
      (11,[1,0,-1,0],0,-1,[1,1,1,0])],
    rhs := [([0,0,1,0],-1),([0,1,0,0],1),([0,1,1,0],1),([0,2,0,0],-1),([1,1,1,0],-1),([1,2,0,0],1),([2,0,1,0],1),([2,1,0,0],-1)] },
  { Q0 := [7], caps := [2,2,2,0], effective := false, j := 0,
    rows := [
      (4,[-1,0,0,0],1,1,[0,0,0,0]),
      (4,[-1,0,0,0],0,-1,[0,0,0,1]),
      (4,[-1,-1,1,0],1,-1,[1,-1,0,0]),
      (4,[-1,-1,1,0],0,1,[1,-1,0,1])],
    rhs := [([0,0,0,0],1),([0,0,0,1],-1),([1,-1,0,0],-1),([1,-1,0,1],1)] },
  { Q0 := [7], caps := [2,2,2,0], effective := false, j := 0,
    rows := [
      (4,[0,-1,0,0],1,1,[1,0,0,0]),
      (4,[0,-1,0,0],0,-1,[1,0,0,1]),
      (4,[-1,-1,1,0],1,-1,[1,-1,0,0]),
      (4,[-1,-1,1,0],0,1,[1,-1,0,1])],
    rhs := [([1,-1,0,0],-1),([1,-1,0,1],1),([1,0,0,0],1),([1,0,0,1],-1)] },
  { Q0 := [7,12], caps := [2,2,2,0], effective := false, j := 0,
    rows := [
      (4,[0,0,0,0],1,1,[0,0,0,0]),
      (4,[-1,0,0,1],1,-1,[0,0,-1,0]),
      (4,[0,0,0,0],0,-1,[0,0,0,1]),
      (4,[-1,0,0,1],0,1,[0,0,-1,1])],
    rhs := [([0,0,-1,0],-1),([0,0,-1,1],1),([0,0,0,0],1),([0,0,0,1],-1)] },
  { Q0 := [12], caps := [2,2,2,0], effective := false, j := 0,
    rows := [
      (6,[-1,0,0,1],1,1,[0,1,-1,0]),
      (6,[-1,0,0,1],0,-1,[0,1,-1,1]),
      (5,[-1,0,0,1],1,1,[1,0,-1,0]),
      (5,[-1,0,0,1],0,-1,[1,0,-1,1]),
      (4,[-1,0,0,0],1,-1,[0,0,0,0]),
      (4,[-1,0,0,0],0,1,[0,0,0,1])],
    rhs := [([0,0,0,0],-1),([0,0,0,1],1),([0,1,-1,0],1),([0,1,-1,1],-1),([1,0,-1,0],1),([1,0,-1,1],-1)] },
  { Q0 := [], caps := [2,2,2,1], effective := false, j := 3,
    rows := [
      (4,[-1,-1,0,0],1,1,[1,0,0,1]),
      (4,[-1,-1,0,0],0,-1,[1,0,0,0]),
      (3,[1,-1,-1,0],0,-1,[1,1,0,0]),
      (3,[1,-2,0,0],0,1,[2,0,0,0]),
      (3,[1,-1,-1,0],1,1,[1,1,0,1]),
      (3,[1,-2,0,0],1,-1,[2,0,0,1])],
    rhs := [([1,0,0,0],-1),([1,0,0,1],1),([1,1,0,0],-1),([1,1,0,1],1),([2,0,0,0],1),([2,0,0,1],-1)] },
  { Q0 := [], caps := [2,2,2,1], effective := false, j := 3,
    rows := [
      (4,[-1,0,-1,0],1,1,[0,1,0,1]),
      (3,[1,-1,-1,0],0,-1,[1,1,0,0]),
      (3,[1,-1,-1,0],1,1,[1,1,0,1]),
      (3,[1,0,-2,0],0,1,[0,2,0,0]),
      (3,[1,0,-2,0],1,-1,[0,2,0,1]),
      (4,[-1,0,-1,0],0,-1,[0,1,0,0])],
    rhs := [([0,1,0,0],-1),([0,1,0,1],1),([0,2,0,0],1),([0,2,0,1],-1),([1,1,0,0],-1),([1,1,0,1],1)] }]

def validRow (c : Cert) (rr : Row) : Bool :=
  let (v,d,b,_,e) := rr
  d.length == 4 && e.length == 4 && v < 16 && b <= 1 &&
  (c.caps.zip d).all (fun (k,t) => -k <= t && t <= k+1) &&
  (if c.effective then e.getD 2 0 >= 0 && e.getD 3 0 == 0
   else let k := c.caps.getD c.j 0
        let t := k + d.getD c.j 0 - Int.ofNat b
        0 <= t && t <= 2*k && e.getD 3 0 >= 0) &&
  d.sum + (interior c.Q0 v).sum == 3 &&
  (List.range 16).all (fun w =>
    let G := gap c.Q0 v w d
    let ds := flips w d
    G >= 0 && (G != 0 || (ds.sum <= 0 &&
      (!c.effective || ds.getD 3 0 == 0 || ds.getD 3 0 == 1))))

def terms (c : Cert) (rr : Row) : List (Key × Int) :=
  let (v,d,b,a,e) := rr
  (List.range 16).flatMap fun w =>
    if gap c.Q0 v w d != 0 then [] else
    let ds := flips w d
    let s := ds.sum
    let bb : Int := if c.effective then 0 else
      if hit w (E.getD c.j 0) then 1-Int.ofNat b else Int.ofNat b
    let ex := e.zipWith (· + ·) (ds.drop 1 ++ [bb])
    let ix := v ^^^ w
    if s == -1 then [((ix,0,ex),a)]
    else if s == 0 then
      if c.effective then
        [((ix,1,ex),a),((ix,2,ex),a*ds.getD 0 0),((ix,3,ex),a*ds.getD 1 0)] ++
        (if ds.getD 3 0 == 1 then [((ix,4,ex.zipWith (· - ·) [0,0,1,0]),a)] else [])
      else
        ((ix,1,ex),a) ::
        (((ds.take 3).zipIdx.map fun (t,k) => ((ix,2+k,ex),a*t)) ++
          (if bb == 1 then [((ix,5,ex.take 3 ++ [e.getD 3 0]),a)] else []))
    else []

def zeroCoeffs {α : Type} [BEq α] (ts : List (α × Int)) : Bool :=
  ts.all fun (k,_) => ((ts.filter fun (l,_) => k == l).map Prod.snd).sum == 0

def validCert (c : Cert) : Bool :=
  c.rows.all (validRow c) && zeroCoeffs (c.rows.flatMap (terms c)) &&
  zeroCoeffs ((c.rows.map fun (_,_,_,a,e) => (e,a)) ++ (c.rhs.map fun (e,a) => (e,-a)))

theorem effective_three_certificates : (certs.take 3).all validCert = true := by decide
theorem row_outlier_four_certificates : ((certs.drop 3).take 4).all validCert = true := by decide
theorem outside_outlier_two_certificates : (certs.drop 7).all validCert = true := by decide
#print axioms effective_three_certificates
#print axioms row_outlier_four_certificates
#print axioms outside_outlier_two_certificates
end RowTripleMass135
