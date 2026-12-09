import Std

/- Integer certificates for the exact S_n-invariant sextic Laplacian threshold
   on H_n = {x : sum x_i = 0}. Each row is a positive quadrature for the
   minimum fourth-moment endpoint. -/
namespace InvariantSexticThresholdAgent61

abbrev Atom := Nat × Nat × Nat × Nat × Nat × Nat
abbrev Row := Nat × Nat × List Atom

def rows : List Row := [
  (3, 2, [(1, 1, 1, 0, 1, 1), (1, 1, 1, 1, 1, 1)]),
  (4, 21, [(1, 1, 2, 0, 1, 13), (1, 2, 1, 1, 1, 8)]),
  (5, 729, [(1, 1, 3, 1, 1, 64), (1, 3, 1, 1, 1, 152), (2, 1, 2, 1, 1, 513)]),
  (6, 81, [(1, 2, 3, 0, 1, 9), (1, 4, 1, 1, 1, 8), (2, 2, 2, 1, 1, 64)]),
  (7, 1451520, [(1, 4, 2, 1, 1, 294750), (2, 2, 3, 1, 1, 417605), (2, 3, 2, 1, 1, 489118), (3, 1, 3, 1, 1, 250047)]),
  (8, 176, [(1, 6, 1, 1, 1, 3), (2, 4, 2, 1, 1, 92), (3, 2, 3, 1, 1, 81)]),
  (9, 426060, [(1, 3, 5, 0, 1, 78425), (2, 5, 2, 1, 1, 223803), (3, 2, 4, 1, 1, 29791), (3, 3, 3, 1, 1, 94041)]),
  (10, 195, [(2, 6, 2, 1, 1, 44), (3, 4, 3, 1, 1, 135), (4, 2, 4, 1, 1, 16)]),
  (11, 2015090, [(1, 4, 6, 0, 1, 125625), (2, 7, 2, 1, 1, 287496), (3, 4, 4, 1, 1, 384104), (3, 5, 3, 1, 1, 1217865)]),
  (12, 864, [(1, 10, 1, 1, 1, 1), (3, 6, 3, 1, 1, 738), (5, 2, 5, 1, 1, 125)]),
  (13, 1474200, [(3, 7, 3, 1, 1, 961470), (4, 4, 5, 1, 1, 317057), (4, 5, 4, 1, 1, 145048), (6, 1, 6, 1, 1, 50625)]),
  (15, 104552063280, [(2, 9, 4, 1, 1, 3519854397), (3, 9, 3, 1, 1, 12213497250), (4, 1, 10, 1, 1, 370639633), (4, 7, 4, 1, 1, 88448072000)]),
  (16, 1824, [(3, 10, 3, 1, 1, 27), (4, 8, 4, 1, 1, 1672), (5, 6, 5, 1, 1, 125)])]

def moment (v : Atom) (k : Nat) : Int :=
  let (a,b,c,s,t,_) := v
  let (a,b,c,s,t) : Int × Int × Int × Int × Int := (a,b,c,s,t)
  a*(-(b+c)*s-c*t)^k + b*(a*s-c*t)^k + c*(a*s+(a+b)*t)^k

def weight (v : Atom) : Int := v.2.2.2.2.2

def nums (v : Atom) : List Int :=
  let p := moment v
  [(p 2)^3, p 2*p 4, (p 3)^2, p 6]

def denom (v : Atom) : Int := (moment v 2)^3

def valid (n : Nat) (v : Atom) : Bool :=
  let (a,b,c,s,t,w) := v
  a+b+c==n && a>0 && b>0 && c>0 && s+t>0 && w>0 &&
    moment v 1==0 && denom v>0

def target (n : Int) (p q : Int) : List Int :=
  [6*(n+3)*n*q, 12*(n-1)*q+2*(n+7)*n*p, 18*(n*p-q), 30*(n-1)*p]

def check (r : Row) : Bool :=
  let (n,w,atoms) := r
  let k : Int := (n*n/4 : Nat)
  let N : Int := n
  let H := (atoms.map denom).foldl (·*·) 1
  let T := target N (N*N-3*k) (N*k)
  atoms.all (valid n) && w>0 &&
  (atoms.map weight).sum == Int.ofNat w &&
  (List.range 4).all (fun j =>
    T[0]! * ((atoms.map (fun v => weight v*(H/denom v)*(nums v)[j]!)).sum) ==
      Int.ofNat w * H * T[j]!)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem lowerCertificates : rows.all check = true := by decide

theorem exactCoverage : rows.map Prod.fst == [3,4,5,6,7,8,9,10,11,12,13,15,16] := by decide

/- Check the upper-endpoint rational identity on the required finite range.
   The accompanying proof gives the uniform symbolic formula. -/
def upperCheck (n : Nat) : Bool :=
  let N : Int := n
  let p := N*N-3*N+3
  let q := N*(N-1)
  let W := 3*N*(N-1)*(N+3)
  let w1 := (16-N)*(N-1)^2
  let w2 := 2*(N-2)^3
  let w0 := 2*N^3
  let v1 : Atom := (1,1,n-2,1,0,1)
  let v2 : Atom := (2,1,n-3,1,0,1)
  let v0 : Atom := (1,n-2,1,1,1,1)
  let H := denom v1*denom v2*denom v0
  let T := target N p q
  w1>=0 && w2>=0 && w0>=0 && w1+w2+w0==W &&
  (List.range 4).all (fun j => T[0]! *
    (w1*(H/denom v1)*(nums v1)[j]!+w2*(H/denom v2)*(nums v2)[j]!+
      w0*(H/denom v0)*(nums v0)[j]!) == W*H*T[j]!)

-- n=3 uses the same two-level profile for k=1 and k=2 by sign reversal.
set_option maxHeartbeats 0 in
theorem upperCertificates : ((List.range 14).map (·+3)).all upperCheck = true := by decide

/- n=17: absence of zeros of the simplex-endpoint SOS with c=61/136.
   With two distinct levels, k(17-k)=136/5 is impossible. With three
   distinct roots, they are proportional to (b-c,c-a,a-b). -/
def rootCheck (a b c : Int) : Bool :=
  let x := b-c
  let y := c-a
  let z := a-b
  let S := x*x+y*y+z*z
  let M := a*x*x+b*y*y+c*z*z
  S>0 && 68*S != 61*M

def triples17 : List (Nat × Nat × Nat) :=
  ((List.range 17).flatMap (fun a => (List.range 17).map (fun b => (a,b,17-a-b)))).filter
    (fun (a,b,c) => a>0 && b>0 && c>0 && a+b+c==17)

set_option maxHeartbeats 0 in
theorem simplexNoThreeZeros : triples17.all (fun (a,b,c) => rootCheck a b c) = true := by decide

theorem simplexNoTwoZeros : ((List.range 16).map (·+1)).all (fun k => 5*k*(17-k)!=136) = true := by decide

#print axioms lowerCertificates
#print axioms exactCoverage
#print axioms upperCertificates
#print axioms simplexNoThreeZeros
#print axioms simplexNoTwoZeros
end InvariantSexticThresholdAgent61
