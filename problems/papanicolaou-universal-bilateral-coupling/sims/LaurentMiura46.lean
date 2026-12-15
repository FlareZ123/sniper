import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace LaurentMiura46
-- Exact sparse polynomials. For formal differential variables use base 16;
-- for four amplitude/inverse variables use base 64. Degree bounds and
-- no-carry tests are given in the relevant declarations and generator.
abbrev Poly := List (Nat × Int)
def insertTerm (t : Nat × Int) : Poly → Poly
  | [] => if t.2 == 0 then [] else [t]
  | u::us => if t.2 == 0 then u::us else if t.1 == u.1 then
      let c := u.2 + t.2
      if c == 0 then us else (u.1,c)::us
    else if t.1 < u.1 then t::u::us else u::insertTerm t us
def norm (p : Poly) : Poly := p.foldl (fun acc t => insertTerm t acc) []
def scale (c : Int) (p : Poly) : Poly := p.map (fun (n,a) => (n,c*a))
def mul (p q : Poly) : Poly := norm (p.flatMap (fun (n,a) => q.map (fun (k,b) => (n+k,a*b))))

-- Symbolic free differential algebra: digit i counts delta^i W. The weight
-- of that variable is i+1. The recurrence through w_7 has weight <=8,
-- so none of these digit operations carry and the largest derivative is 7.
def derivTerm (t : Nat × Int) : Poly :=
  (List.range 7).filterMap fun j =>
    let b := 16^j
    let a := t.1 / b % 16
    if a==0 then none else some (t.1-b+16*b,Int.ofNat a*t.2)
def deriv (p : Poly) : Poly := norm (p.flatMap derivTerm)
def riccati (N : Nat) : List Poly :=
  (List.range (N-1)).foldl (fun ws j =>
    let k := j+1
    let prod := (List.range (k-1)).flatMap (fun a => mul ws[a+1]! ws[k-a-1]!)
    ws ++ [norm (scale (-1) (deriv ws[k]! ++ prod))])
    [[],[(2,1),(16,-1)]] -- w_1 = W^2-delta W

def density (j : Nat) : Poly :=
  match j with
  | 1 => [(2,1)]
  | 3 => [(4,-1),(32,-1)]
  | 5 => [(6,2),(34,10),(512,1)]
  | 7 => [(8,-5),(36,-70),(64,7),(514,-14),(8192,-1)]
  | _ => []
def primitive (j : Nat) : Int × Poly :=
  match j with
  | 1 => (1,[(1,-1)])
  | 2 => (1,[(16,1),(2,-1)])
  | 3 => (3,[(256,-3),(17,6),(3,2)])
  | 4 => (1,[(4096,1),(257,-2),(18,-4),(4,2)])
  | 5 => (5,[(65536,-5),(4097,10),(33,50),(258,30),(19,-60),(5,-6)])
  | 6 => (3,[(1048576,3),(512,-3),(48,-32),(65537,-6),(273,-108),(4098,-24),(34,60),(259,48),(20,48),(6,-16)])
  | 7 => (7,[(16777216,-7),(4352,14),(288,490),(1048577,14),(513,266),(4113,392),(49,-196),(65538,70),(274,-504),(4099,-140),(35,-700),(260,-210),(21,420),(7,20)])
  | _ => (0,[])
def identity (j : Nat) : Bool :=
  let (D,p) := primitive j
  D > 0 && norm (scale D ((riccati j)[j]! ++ scale (-1) (density j))) == deriv p
-- These are literal free differential-polynomial identities, not sampled
-- evaluations. Taking the Laurent constant term kills the total derivative.
theorem density1 : identity 1 = true := by decide
theorem density2 : identity 2 = true := by decide
theorem density3 : identity 3 = true := by decide
theorem density4 : identity 4 = true := by decide
theorem density5 : identity 5 = true := by decide
theorem density6 : identity 6 = true := by decide
theorem density7 : identity 7 = true := by decide

-- Arithmetic for general first-even-return moment identities.
theorem next_factor (n : Int) :
  3*(n*(n+1)) + 2*n*(n+1)*(n-1) = n*(n+1)*(2*n+1) := by grind
theorem fourth_factor (n : Int) :
  (n-1)*(45-60*n+4*(-5*n*n+13*n-3)) = -(n-1)*(2*n+3)*(10*n-11) := by grind
theorem fourth_moments (n : Int) :
  12*(2*n-3)-(10*n-11)=14*n-25 ∧ (10*n-11)-6*(2*n-3)=7-2*n := by omega
theorem fourth_slope_nonzero (n : Int) : 7-2*n ≠ 0 := by omega

-- Independent finite coefficient evaluator for densities H_1,H_3,H_5,H_7.
-- The coefficients below are scaled by 24. Ordered marked factors, zero
-- first moment and Newton identities give the moment formulas in the paper.
def rows (L : Nat) : List (List Nat) := (List.range (L+1)).flatMap fun a =>
  (List.range (L-a+1)).flatMap fun b =>
    (List.range (L-a-b+1)).map fun c => [a,b,c,L-a-b-c]
def dot (s : List Int) (m : List Nat) : Int := (s.zip m).foldl (fun x (a,b) => x + a*(Int.ofNat b)) 0
def moment (s : List Int) (m : List Nat) (k : Nat) : Int := dot (s.map (· ^ k)) m
def fact (n : Nat) : Nat := (List.range n).foldl (fun v i => v*(i+1)) 1
def multinomial (m : List Nat) : Int := Int.ofNat (fact m.sum / (m.map fact).foldl (· * ·) 1)
def weight (j d : Nat) (Q2 Q4 Q6 : Int) : Int :=
  match j,d with
  | 1,2 => 24
  | 3,2 => 12*Q2
  | 3,4 => -24
  | 5,2 => 12*Q4
  | 5,4 => -20*Q2
  | 5,6 => 48
  | 7,2 => 12*Q6
  | 7,4 => -7*(Q2*Q2+2*Q4)
  | 7,6 => 56*Q2
  | 7,8 => -120
  | _,_ => 0
def pack (a b c d : Nat) : Nat := a + 64*b + 4096*c + 262144*d
def digits (x : Nat) : List Nat := [x%64,x/64%64,x/4096%64,x/262144]
def packList (m : List Nat) : Nat := pack m[0]! m[1]! m[2]! m[3]!
def scaledMean (s : List Int) (j : Nat) : Poly :=
  norm (([2,4,6,8].filter (· ≤ j+1)).flatMap fun d =>
    ((rows d).filter (fun m => dot s m == 0)).filterMap fun m =>
      let c := multinomial m * weight j d (moment s m 2) (moment s m 4) (moment s m 6)
      if c==0 then none else some (packList m,c))

-- Constant case: W=c+a*z^p+b*z^-p+d*z^q, a=1, b=-c^2/2.
-- Multiply by a common 2^K to retain integer coefficients.
def substConstant (h : Poly) : Poly :=
  let K := (h.map (fun t => (digits t.1)[2]!)).foldl max 0
  norm (h.map fun (m,v) =>
    let x := digits m
    (pack (x[0]!+2*x[2]!) x[3]! 0 0, v * ((-1 : Int)^x[2]!) * (2 : Int)^(K-x[2]!)))
-- Opposite-pair case: W=a*z^p+b*z^-p+c*z^q+d*z^-q, a=1, b=-cd.
def substPairs (h : Poly) : Poly :=
  norm (h.map fun (m,v) =>
    let x := digits m
    (pack (x[1]!+x[2]!) (x[1]!+x[3]!) 0 0, v * ((-1 : Int)^x[1]!)))
-- On the nonzero amplitude torus, common monomials and positive integer
-- content do not change the zero set.
def normalize (h : Poly) : Poly :=
  if h.isEmpty then [] else
  let a := (h.map (fun t => t.1%64)).foldl min 63
  let b := (h.map (fun t => t.1/64%64)).foldl min 63
  let g := (h.map (fun t => t.2.natAbs)).foldl Nat.gcd 0
  norm (h.map (fun (m,v) => (m-pack a b 0 0,v / Int.ofNat g)))
def inputs (constant : Bool) (p q : Nat) : List Poly :=
  let s := if constant then [0,Int.ofNat p,-Int.ofNat p,Int.ofNat q]
    else [Int.ofNat p,-Int.ofNat p,Int.ofNat q,-Int.ofNat q]
  let hs := [1,3,5,7].map (scaledMean s)
  let h := hs.map (if constant then substConstant else substPairs)
  [(0,-1),(pack 1 1 1 0,1)] :: (h.filter (fun f => !f.isEmpty)).map normalize

def constantCases : List (Nat × Nat) := (List.range 5).flatMap fun i =>
  let p:=i+1
  ((List.range (6-p)).map (·+1)).filterMap fun q =>
    if p != q && Nat.gcd p q == 1 then some (p,q) else none
def pairCases : List (Nat × Nat) := (List.range 5).flatMap fun i =>
  let p:=i+1
  ((List.range (6-p)).map (·+1)).filterMap fun q =>
    if p < q && Nat.gcd p q == 1 && ((p+q)%2==0 || 2*(p+q)≤6) then some (p,q) else none

theorem constant_census : constantCases = [(1,2),(1,3),(1,4),(1,5),(2,1),(2,3),(3,1),(3,2),(4,1),(5,1)] := by decide
theorem pair_census : pairCases = [(1,2),(1,3),(1,5)] := by decide

def noCarry (F C : List Poly) : Bool :=
  (F.zip C).all fun (p,q) => p.all fun (u,_) => q.all fun (v,_) =>
    u < 64^4 && v < 64^4 && ((digits u).zip (digits v)).all fun (a,b) => a+b < 64
def explicitIdentity (F C : List Poly) (D : Int) : Bool :=
  (0 < D) && (F.length == C.length) && noCarry F C &&
  (norm ((F.zip C).flatMap (fun (p,q) => p.flatMap (fun (i,a) => q.map (fun (j,b) => (i+j,a*b))))) == [(0,D)])
end LaurentMiura46
