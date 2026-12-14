import GoodCross10

namespace GoodCrossOutlier10
open GoodCross10

-- A polynomial identity for x=0 requires rescaling the coefficient of d_5.
def scaledTerms (Q0 : List Nat) (r : Row) : List (Key × Int) :=
  (terms Q0 r).filterMap fun ((v,k,e),a) =>
    if a == 0 then none else
    if k == 3 then some ((v,k,(e.head! - 1) :: e.tail),a)
    else some ((v,k,e),a)

def scaledCert (c : Cert) : Bool :=
  let (Q0,rs,want) := c
  validCert c &&
  rs.all (fun (_,_,_,e) => e.head! >= 0) &&
  (rs.flatMap (scaledTerms Q0)).all (fun ((_,_,e),_) => e.head! >= 0) &&
  zeroCoeffs (rs.flatMap (scaledTerms Q0)) &&
  want.all (fun (e,_) => e.head! >= 0)

theorem zero_effective_projection : certs.all scaledCert = true := by decide

abbrev Orow := Nat × List Int × Nat × Int × List Int
abbrev Ocert := Nat × List Nat × List Orow × List (List Int × Int)

def oCerts : List Ocert := [
  (0,[6,10],[
   (5,[0,0,0,-1],0,-1,[0,0,1,1]),
   (5,[0,0,0,-1],1,1,[0,0,1,0]),
   (6,[0,0,0,0],0,1,[1,0,0,1]),
   (6,[0,0,0,0],1,-1,[1,0,0,0])],
   [([0,0,1,0],1),([0,0,1,1],-1),([1,0,0,0],-1),([1,0,0,1],1)]),
  (0,[6,7],[
   (4,[-1,1,0,0],0,-1,[0,0,0,1]),
   (4,[-1,1,0,0],1,1,[0,0,0,0]),
   (4,[0,0,0,0],0,1,[1,0,0,1]),
   (4,[0,0,0,0],1,-1,[1,0,0,0])],
   [([0,0,0,0],1),([0,0,0,1],-1),([1,0,0,0],-1),([1,0,0,1],1)]),
  (0,[6,7],[
   (4,[-1,0,0,1],0,-1,[0,0,0,1]),
   (4,[-1,0,0,1],1,1,[0,0,0,0]),
   (4,[0,0,0,0],0,1,[0,0,1,1]),
   (4,[0,0,0,0],1,-1,[0,0,1,0]),
   (12,[0,0,0,0],0,1,[0,1,0,1]),
   (12,[0,0,0,0],1,-1,[0,1,0,0])],
   [([0,0,0,0],1),([0,0,0,1],-1),([0,0,1,0],-1),([0,0,1,1],1),([0,1,0,0],-1),([0,1,0,1],1)]),
  (2,[6,10],[
   (5,[0,0,0,-1],0,-1,[0,0,1,1]),
   (5,[0,0,0,-1],1,1,[0,0,1,0]),
   (6,[0,0,0,0],0,1,[1,0,0,1]),
   (6,[0,0,0,0],1,-1,[1,0,0,0])],
   [([0,0,1,0],1),([0,0,1,1],-1),([1,0,0,0],-1),([1,0,0,1],1)]),
  (2,[6,7,9],[
   (0,[0,1,-1,0],0,1,[0,0,0,1]),
   (0,[0,1,-1,0],1,-1,[0,0,0,0]),
   (0,[1,0,-1,0],0,-1,[1,0,0,1]),
   (0,[1,0,-1,0],1,1,[1,0,0,0]),
   (4,[0,0,-1,0],0,1,[0,0,1,1]),
   (4,[0,0,-1,0],1,-1,[0,0,1,0])],
   [([0,0,0,0],-1),([0,0,0,1],1),([0,0,1,0],-1),([0,0,1,1],1),([1,0,0,0],1),([1,0,0,1],-1)])]

def validORow (j : Nat) (Q0 : List Nat) (r : Orow) : Bool :=
  let (v,d,b,a,e) := r
  validRow Q0 (v,d,a,e.take 3) && b <= 1 && e.length == 4 && e[3]! >= 0 &&
  0 <= 2+d[j]!-(b : Int) && 2+d[j]!-(b : Int) <= 4 &&
  (List.range 16).all (fun w =>
    let t := flips w d
    let b' := if hit w E[j]! then 1-b else b
    gap Q0 v w d != 0 || (0 <= 2+t[j]!-(b' : Int) && 2+t[j]!-(b' : Int) <= 4))

def oTerms (j : Nat) (Q0 : List Nat) (r : Orow) : List (Key × Int) :=
  let (v,d,b,a,e) := r
  (List.range 16).flatMap fun w =>
    if gap Q0 v w d != 0 then [] else
    let z := flips w d
    let s := z.sum
    let b' := if hit w E[j]! then 1-b else b
    let ex := e.zipWith (· + ·) (z.drop 1 ++ [(b' : Int)])
    let v' := v ^^^ w
    if s == -1 then [((v',0,ex),a)]
    else if s == 0 then
      ((v',1,ex),a) :: ((z.take 3).zipIdx.map fun (t,h) => ((v',2+h,ex),a*t)) ++
      (if b' == 1 then [((v',5,e.zipWith (· + ·) (z.drop 1 ++ [0])),a)] else [])
    else []

def validOCert (c : Ocert) : Bool :=
  let (j,Q0,rs,want) := c
  rs.all (validORow j Q0) &&
  (rs.flatMap (oTerms j Q0)).all (fun ((_,_,e),_) => e[3]! >= 0) &&
  zeroCoeffs (rs.flatMap (oTerms j Q0)) &&
  zeroCoeffs ((rs.map fun (_,_,_,a,e) => (e,a)) ++ (want.map fun (e,a) => (e,-a)))

theorem exceptional_24_profiles : oCerts.all validOCert = true := by decide
#print axioms zero_effective_projection
#print axioms exceptional_24_profiles

end GoodCrossOutlier10
