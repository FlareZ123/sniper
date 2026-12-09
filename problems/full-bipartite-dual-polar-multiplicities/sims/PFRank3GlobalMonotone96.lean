import Std
namespace PFRank3GlobalMonotone96

-- Dense coefficient arrays in u=q-2,w=v-1. No floating-point arithmetic.
abbrev Poly := Array (Array Int)
def coeff (p : Poly) (i j : Nat) : Int := (p.getD i #[]).getD j 0
def nr (p : Poly) := p.size
def nc (p : Poly) := (p.getD 0 #[]).size
def mk (n m : Nat) (f : Nat → Nat → Int) : Poly :=
  (List.range n).toArray.map fun i => (List.range m).toArray.map fun j => f i j
def cst (x : Int) : Poly := #[#[x]]
def add (p s : Poly) : Poly := mk (max (nr p) (nr s)) (max (nc p) (nc s)) (fun i j => coeff p i j + coeff s i j)
def smul (a : Int) (p : Poly) : Poly := p.map (fun r => r.map (fun x => a*x))
def sub (p s : Poly) : Poly := add p (smul (-1) s)
def mul (p s : Poly) : Poly := Id.run do
  let mut out := mk (nr p+nr s-1) (nc p+nc s-1) (fun _ _ => 0)
  for i in [:nr p] do
    for j in [:nc p] do
      let a := coeff p i j
      if a != 0 then
        for k in [:nr s] do
          for l in [:nc s] do
            let b := coeff s k l
            if b != 0 then
              let row := out.getD (i+k) #[]
              out := out.set! (i+k) (row.set! (j+l) (row.getD (j+l) 0 + a*b))
  return out

def ppow (p : Poly) : Nat → Poly
  | 0 => cst 1
  | n+1 => mul p (ppow p n)
def diff (p : Poly) (axis : Nat) : Poly :=
  if axis=0 then mk (max 1 (nr p-1)) (nc p) (fun i j => (Int.ofNat (i+1))*coeff p (i+1) j)
  else mk (nr p) (max 1 (nc p-1)) (fun i j => (Int.ofNat (j+1))*coeff p i (j+1))
def psum (ps : List Poly) : Poly := ps.foldl add (cst 0)
def positiveCoeffs (p : Poly) : Bool := (p.all fun r => r.all fun x => x >= 0) && (coeff p 0 0 > 0)

def Q : Poly := #[#[2],#[1]]
def V : Poly := #[#[1,1]]
def A : Poly := mul V (psum [cst 1,Q,ppow Q 2])
def b2 : Poly := mul (sub Q (cst 1)) (add V (cst 2))
def b3 : Poly := mul (sub (ppow Q 2) (cst 1)) (add (cst 1) (mul (add V (cst 1)) Q))
def B : Poly := psum [mul (ppow V 2) (psum [Q,ppow Q 2,ppow Q 3]),b2,b3]
def C : Poly := psum [mul (ppow V 3) (ppow Q 3),mul (mul b2 V) (ppow Q 2),mul b3 V]
def m : Array Poly := #[cst 1,A,add B (cst 3),add C (smul 2 A),add B (cst 3),A,cst 1]
def M (k : Nat) : Poly := m.getD k (cst 0)
def DK (k axis : Nat) : Poly := sub (smul (Int.ofNat k) (mul (diff A axis) (M k))) (mul A (diff (M k) axis))
def F (axis : Nat) : Poly := sub (smul 2 (mul A (DK 2 axis))) (smul 5 (DK 3 axis))
def G (axis : Nat) : Poly := sub (smul 2 (mul A (DK 4 axis))) (smul 5 (DK 5 axis))

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n
def choose (n k : Nat) : Int := if k≤n then Int.ofNat (fact n / (fact k * fact (n-k))) else 0
def isum (n : Nat) (f : Nat → Int) : Int := (List.range n).foldl (fun s i => s+f i) 0

-- Multiply P((a+x)/8,(b+y)/8) by a positive common denominator.
def shift8 (p : Poly) (a b : Int) : Poly :=
  let n := nr p-1; let m := nc p-1
  mk (n+1) (m+1) (fun k l => isum (n+1) fun i => isum (m+1) fun j =>
    if i>=k && j>=l then coeff p i j * choose i k * choose j l * a^(i-k)*b^(j-l)*(8:Int)^(n+m-i-j) else 0)

def Tc : Array Poly := #[C,smul (-1) B,A,cst (-1)]
def centerN (axis : Nat) : Poly := if axis=0 then mul Q (ppow (add Q (cst 1)) 2) else B
def centerF (axis k : Nat) : Poly :=
  let n := centerN axis; let t := Tc.getD k (cst 0)
  sub (mul n (diff t axis)) (mul (diff n axis) t)
-- coefficient of t^j in (2t-2)^k(1+t)^(3-k)
def homogen (k j : Nat) : Int := isum (k+1) fun l =>
  if l≤j then choose k l * (2:Int)^l * (-2:Int)^(k-l) * choose (3-k) (j-l) else 0
def centerPoly (axis j : Nat) : Poly := psum ((List.range 4).map fun k => smul (homogen k j) (centerF axis k))
def centersOK : Bool := [0,1].all fun axis => (List.range 4).all fun j => positiveCoeffs (centerPoly axis j)
def ratioGlobalOK : Bool := [0,1].all (fun axis => [2,3,4,5,6].all (fun k => positiveCoeffs (DK k axis)) && positiveCoeffs (G axis)) && positiveCoeffs (F 1)
def vnums : Array Nat := #[31,27,23,21,18,16,14,12,11,10]
def stairsOK : Bool := positiveCoeffs (shift8 (F 0) 10 0) &&
  (List.range 10).all (fun j => positiveCoeffs (shift8 (F 0) (Int.ofNat j) (Int.ofNat (vnums.getD j 8)-8)))

-- Exact upper-corner root brackets, on denominator 2048.
def slo : Array Nat := #[10014,8971,7907,7381,6553,5994,5415,4809,4509,4198]
def corner (j : Nat) : Bool :=
  let q : Rat := (Int.ofNat (17+j) : Rat)/8
  let v : Rat := (Int.ofNat (vnums.getD j 8) : Rat)/8
  let a := v*(1+q+q*q)
  let b₂ := (q-1)*(v+2)
  let b₃ := (q*q-1)*(1+(v+1)*q)
  let b := v*v*(q+q*q+q^3)+b₂+b₃
  let c := v^3*q^3+b₂*v*q*q+b₃*v
  let delta := a*a*b*b-4*b^3-4*a^3*c-27*c*c+18*a*b*c
  let t (s : Rat) := -s^3+a*s*s-b*s+c
  let lo : Rat := (Int.ofNat (slo.getD j 0) : Rat)/2048
  let hi := lo+1/2048
  let y : Rat := 361/100
  decide (delta<0 ∧ lo>0 ∧ a>hi ∧ t lo>0 ∧ t hi<0 ∧ y*y-(c/hi+4)*y+(a-lo)^2<0)
def cornersOK : Bool := (List.range 10).all corner && decide (((111:Rat)/50)^2 < 5)

-- H_r is the coefficient of t^r in 1/P(-t).
def hs : Nat → Array Poly
  | 0 => #[cst 1]
  | n+1 =>
    let h := hs n
    h.push (psum ((List.range (min 6 (n+1))).map fun k =>
      smul (if k%2=0 then 1 else -1) (mul (M (k+1)) (h.getD (n-k) (cst 0)))))
def edgeD (h : Poly) (r : Nat) : Poly := sub (mul A (diff h 0)) (smul (Int.ofNat r) (mul (diff A 0) h))

-- Initial Bernstein net on [2,13/4] x [1,31/8], times a positive integer scale.
def bern (p : Poly) : Poly :=
  let n := nr p-1; let m := nc p-1
  let a := mk (n+1) (m+1) (fun i j => coeff p i j * (10:Int)^i*(23:Int)^j*(8:Int)^(n+m-i-j))
  let b := mk (n+1) (m+1) (fun k j => isum (k+1) fun i => coeff a i j * (Int.ofNat (fact i * fact (n-i))) * choose k i)
  mk (n+1) (m+1) (fun k l => isum (l+1) fun j => coeff b k j * (Int.ofNat (fact j * fact (m-j))) * choose l j)
def trans (p : Poly) : Poly := mk (nc p) (nr p) (fun i j => coeff p j i)
-- Exact de Casteljau midpoint restriction; both children use additional scale 2^n.
def splitQ (p : Poly) : Poly × Poly := Id.run do
  let n := nr p-1
  let mut a := p
  let mut l : Poly := #[]
  let mut r : Poly := #[]
  for k in [:n+1] do
    l := l.push ((a.getD 0 #[]).map (fun x => x*(2:Int)^(n-k)))
    r := r.push ((a.getD (a.size-1) #[]).map (fun x => x*(2:Int)^(n-k)))
    a := mk (nr a-1) (nc a) (fun i j => coeff a i j + coeff a (i+1) j)
  return (l,r.reverse)
def split (p : Poly) (axis : Nat) : Poly × Poly := if axis=0 then splitQ p else
  let (l,r) := splitQ (trans p); (trans l,trans r)
def allPos (p : Poly) : Bool := p.all fun row => row.all fun x => x>0
def allNeg (p : Poly) : Bool := p.all fun row => row.all fun x => x<0
inductive Tree where
  | leaf (tag : Nat)
  | split (axis : Nat) (l r : Tree)
open Tree
-- nets = H_2,...,H_r, A*d_q H_r-r*A_q H_r.
-- tag 0: derivative positive; 1/2: H_r positive/negative; j+1: earlier H_j negative.
def checkTree (nets : Array Poly) : Tree → Bool
  | leaf tag =>
    if tag=0 then allPos (nets.getD (nets.size-1) #[])
    else if tag=1 then allPos (nets.getD (nets.size-2) #[])
    else if tag=2 then allNeg (nets.getD (nets.size-2) #[])
    else (tag-3 < nets.size-2) && allNeg (nets.getD (tag-3) #[])
  | Tree.split axis l r =>
    let pairs := nets.map (fun p => PFRank3GlobalMonotone96.split p axis)
    checkTree (pairs.map Prod.fst) l && checkTree (pairs.map Prod.snd) r

def finiteCheck (r : Nat) (t : Tree) : Bool :=
  let h := hs r
  let nets := (List.range (r-1)).toArray.map (fun k => bern (h.getD (k+2) (cst 0)))
  checkTree (nets.push (bern (edgeD (h.getD r (cst 0)) r))) t
def tree3 : Tree := (Tree.leaf 0)
def tree4 : Tree := (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.leaf 0)) (Tree.leaf 0)) (Tree.leaf 0))
def tree5 : Tree := (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.leaf 0))) (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0))) (Tree.leaf 0)) (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0))) (Tree.leaf 0)))
def tree6 : Tree := (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 5) (Tree.leaf 2)) (Tree.split 1 (Tree.leaf 6) (Tree.split 0 (Tree.leaf 2) (Tree.leaf 0)))) (Tree.leaf 0)) (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 6) (Tree.leaf 0)) (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0))) (Tree.leaf 0)))
def tree7 : Tree := (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 5) (Tree.leaf 2)) (Tree.split 1 (Tree.leaf 6) (Tree.leaf 2))) (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.leaf 0)) (Tree.leaf 0)) (Tree.leaf 0))) (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 6) (Tree.leaf 2)) (Tree.split 1 (Tree.leaf 6) (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.leaf 0)))) (Tree.leaf 0)))
def tree8 : Tree := (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 5) (Tree.leaf 7)) (Tree.split 1 (Tree.leaf 6) (Tree.leaf 2))) (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.leaf 0)) (Tree.leaf 0)))) (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 6) (Tree.leaf 2)) (Tree.split 1 (Tree.leaf 6) (Tree.split 0 (Tree.leaf 2) (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0))))) (Tree.leaf 0)))
def tree9 : Tree := (Tree.split 0 (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 5) (Tree.leaf 7)) (Tree.split 1 (Tree.leaf 6) (Tree.leaf 8))) (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.split 0 (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0)) (Tree.leaf 0))) (Tree.split 1 (Tree.split 0 (Tree.leaf 2) (Tree.split 1 (Tree.leaf 2) (Tree.leaf 0))) (Tree.leaf 0)))) (Tree.split 1 (Tree.split 0 (Tree.split 1 (Tree.leaf 6) (Tree.leaf 8)) (Tree.split 1 (Tree.leaf 6) (Tree.leaf 2))) (Tree.leaf 0)))

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option maxRecDepth 100000 in
theorem center_certificate : centersOK = true := by decide +kernel
#print axioms center_certificate
theorem ratios_certificate : ratioGlobalOK = true := by decide +kernel
#print axioms ratios_certificate
theorem stair_certificate : stairsOK = true := by decide +kernel
#print axioms stair_certificate
theorem corner_certificate : cornersOK = true := by decide +kernel
#print axioms corner_certificate
theorem edge3_certificate : finiteCheck 3 tree3 = true := by decide +kernel
#print axioms edge3_certificate
theorem edge4_certificate : finiteCheck 4 tree4 = true := by decide +kernel
#print axioms edge4_certificate
-- Exact executable replay; kernel reduction of this larger tree is not claimed.
#eval finiteCheck 5 tree5
-- Exact executable replay; kernel reduction of this larger tree is not claimed.
#eval finiteCheck 6 tree6
-- Exact executable replay; kernel reduction of this larger tree is not claimed.
#eval finiteCheck 7 tree7
-- Exact executable replay; kernel reduction of this larger tree is not claimed.
#eval finiteCheck 8 tree8
-- Exact executable replay; kernel reduction of this larger tree is not claimed.
#eval finiteCheck 9 tree9
end PFRank3GlobalMonotone96
