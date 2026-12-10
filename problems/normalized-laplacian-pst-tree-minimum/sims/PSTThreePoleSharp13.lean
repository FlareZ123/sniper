import Std

namespace PSTThreePoleSharp13

-- Integer polynomial coefficients in ascending order.
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (a : Int) (p : Poly) : Poly := p.map (fun x=>a*x)
def shift (p : Poly) : Poly := 0::p
def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (shift (mul p q))
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def norm (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
def eqp (p q : Poly) : Bool := norm p == norm q

def pOne : Poly := [1]
def X : Poly := [0,1]

def eval (p : Poly) (x : Int) : Int := p.foldr (fun a z=>a+x*z) 0

structure Branch where
  num : Poly
  den : Poly
  size : Nat
  height : Nat
  deriving DecidableEq, Repr

-- The actual grounded graph resolvent h_B(X) is 1/[X(d-sum h_C)].
-- A child certificate (count, branch, scaled numerator) asserts
-- h_C = scaled/common. The checks verify polynomial equality without
-- numerical eigenvalues, total vertices and maximum depth.
abbrev Child := Nat × Branch × Poly

def validNode (b : Branch) (cs : List Child) (common : Poly) : Bool :=
  let d := 1+(cs.map (fun t=>t.1)).sum
  let total := cs.foldl (fun p t=>add p (scale (Int.ofNat t.1) t.2.2)) []
  let childrenOK := cs.all (fun t=>t.1>0 &&
    eval t.2.1.num 1 == 1 && eval t.2.1.den 1 == 1 &&
    eqp (mul t.2.1.num common) (mul t.2.2 t.2.1.den))
  let count := 1+(cs.map (fun t=>t.1*t.2.1.size)).sum
  let depth := cs.foldl (fun h t=>max h (1+t.2.1.height)) 0
  childrenOK && eval common 1 == 1 && eval b.num 1 == 1 && eval b.den 1 == 1 &&
    b.size == count && b.height == depth &&
    eqp (mul b.num (shift (sub (scale (Int.ofNat d) common) total))) (mul b.den common)

def leaf : Branch := ⟨[1],X,1,0⟩
def lin (L : Nat) : Poly := [1-(L:Int),L]
def star (L : Nat) : Branch := ⟨[1],lin L,L,1⟩

theorem leaf_valid : validNode leaf [] [1] = true := by decide

theorem stars_valid :
    validNode (star 2) [(1,leaf,[1])] X = true ∧
    validNode (star 3) [(2,leaf,[1])] X = true ∧
    validNode (star 5) [(4,leaf,[1])] X = true ∧
    validNode (star 6) [(5,leaf,[1])] X = true ∧
    validNode (star 10) [(9,leaf,[1])] X = true := by decide +kernel

-- Standard two-pole branch: a leaf children, b rooted stars on L vertices.
def pair (L a b : Nat) : Branch :=
  let A := L*(a+b+1)
  let D := (L-1)*a
  ⟨lin L,[D,1-(A:Int)-D,A],1+a+b*L,2⟩

def pairOK (L a b : Nat) : Bool :=
  validNode (pair L a b) [(a,leaf,lin L),(b,star L,X)] (shift (lin L))

-- All shallow two-pole nodes used in the witness.
theorem pairs_valid :
    pairOK 2 4 20 = true ∧ pairOK 5 1 8 = true ∧
    pairOK 2 2 12 = true ∧ pairOK 3 1 8 = true ∧
    pairOK 2 1 13 = true ∧ pairOK 10 1 13 = true ∧
    pairOK 2 1 3 = true ∧ pairOK 2 5 9 = true := by decide +kernel

-- A zero-supported one-pole node, then a depth-three two-pole node.
def Z : Branch := ⟨lin 2,shift (lin 6),5,2⟩
def deepPair : Branch := ⟨lin 6,[1,-30,30],24,3⟩
theorem Z_valid : validNode Z [(2,star 2,[1])] (lin 2) = true := by decide +kernel
theorem deepPair_valid :
    validNode deepPair [(3,star 6,X),(1,Z,lin 2)] (shift (lin 6)) = true := by decide +kernel

-- Intermediate positive-denominator quadratics, all normalized at 1.
def M1 : Poly := [4,-53,50]
def M2 : Poly := [2,-31,30]
def M3 : Poly := [1,-30,30]
def M0 : Poly := [1,-10,10]
def NA : Poly := [17,-166,150]
def NB : Poly := [9,-158,150]
def NC : Poly := [5,-34,30]
def ND : Poly := M0

def Q : Poly := [-9,230,-970,750]

-- Zero-supported two-positive-pole child types.
def A1 : Branch := ⟨M1,shift NA,88,3⟩
def A2 : Branch := ⟨M2,shift NA,106,3⟩
def A3 : Branch := ⟨M3,shift NA,105,4⟩
def C0 : Branch := ⟨M0,shift NC,17,3⟩

theorem A1_valid :
    validNode A1 [(1,pair 2 4 20,lin 2),(1,pair 5 1 8,lin 5)] M1 = true := by decide +kernel
theorem A2_valid :
    validNode A2 [(1,pair 2 2 12,lin 2),(3,pair 3 1 8,lin 3)] M2 = true := by decide +kernel
theorem A3_valid :
    validNode A3 [(2,pair 2 1 13,lin 2),(2,deepPair,lin 6)] M3 = true := by decide +kernel
theorem C0_valid :
    validNode C0 [(2,pair 2 1 3,lin 2)] M0 = true := by decide +kernel

-- Four zero-free three-pole branch types, with a common cubic denominator.
def A : Branch := ⟨NA,Q,406,5⟩
def B : Branch := ⟨NB,Q,398,3⟩
def C : Branch := ⟨NC,Q,514,4⟩
def D : Branch := ⟨ND,Q,530,3⟩

theorem A_valid :
    validNode A [(1,A1,M1),(2,A2,M2),(1,A3,M3)] (shift NA) = true := by decide +kernel
theorem B_valid :
    validNode B [(1,leaf,NB),(3,pair 10 1 13,shift (lin 10))] (shift NB) = true := by decide +kernel
theorem C_valid :
    validNode C [(9,C0,M0),(15,pair 2 5 9,shift (lin 2))] (shift NC) = true := by decide +kernel
theorem D_valid :
    validNode D [(9,leaf,ND),(65,pair 2 1 3,shift (lin 2))] (shift ND) = true := by decide +kernel

def top : List (Nat×Branch) := [(1,A),(4,B),(6,C),(2,D)]
def topSum : Poly := top.foldl (fun p t=>add p (scale (Int.ofNat t.1) t.2.num)) []
def P : Poly := sub (mul [-2,15] Q) (shift topSum)
def target : Poly := mul (mul (mul [-2,2] [-1,9]) [-9,25]) [-1,25]

theorem top_shape :
    (top.map (fun t=>t.1)).sum+2=15 ∧
    3+(top.map (fun t=>t.1*t.2.size)).sum=6145 ∧
    (top.foldl (fun h t=>max h (1+t.2.height)) 0)=6 ∧
    top.all (fun t=>t.2.den==Q && eval t.2.den 0 != 0)=true := by decide +kernel

theorem top_factor : eqp P target = true := by decide +kernel

theorem top_coefficients : P=[18,-680,6412,-17000,11250] := by decide +kernel

-- Exact signs at the three support squares, with denominators cleared.
def scaledCubic (p : Poly) (u v : Int) : Int :=
  match p with
  | [d,c,b,a] => a*u*u*u + b*u*u*v + c*u*v*v + d*v*v*v
  | _ => 0

theorem interlace_signs :
    scaledCubic Q 1 25 < 0 ∧ scaledCubic Q 1 9 > 0 ∧
    scaledCubic Q 9 25 < 0 ∧ eval Q 1 = 1 := by decide +kernel

theorem edge_product : 2*(25-1)*(9-1)*(25-9)=6144 := by decide

end PSTThreePoleSharp13
#print axioms PSTThreePoleSharp13.leaf_valid
#print axioms PSTThreePoleSharp13.stars_valid
#print axioms PSTThreePoleSharp13.pairs_valid
#print axioms PSTThreePoleSharp13.Z_valid
#print axioms PSTThreePoleSharp13.deepPair_valid
#print axioms PSTThreePoleSharp13.A1_valid
#print axioms PSTThreePoleSharp13.A2_valid
#print axioms PSTThreePoleSharp13.A3_valid
#print axioms PSTThreePoleSharp13.C0_valid
#print axioms PSTThreePoleSharp13.A_valid
#print axioms PSTThreePoleSharp13.B_valid
#print axioms PSTThreePoleSharp13.C_valid
#print axioms PSTThreePoleSharp13.D_valid
#print axioms PSTThreePoleSharp13.top_shape
#print axioms PSTThreePoleSharp13.top_factor
#print axioms PSTThreePoleSharp13.top_coefficients
#print axioms PSTThreePoleSharp13.interlace_signs
#print axioms PSTThreePoleSharp13.edge_product
