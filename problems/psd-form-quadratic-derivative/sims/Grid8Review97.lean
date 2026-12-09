import Std

/-! Independent A44 grid obstruction review, Lean 4.36.0-rc2.
Real positivity and averaging arguments are written in the manuscript.
The jet calculation replays a 36 x 36 Hessian-evaluation rank minor modulo
101 in independent coordinates (s,x1,x2,y1,...,y5). No native_decide. -/
namespace Grid8Review97

theorem gridSecondCoeff (a b s U V : Rat) :
    s*s + 2*s*(4*a-2*s+4*b-2*s) + (2*U-s*s)+(2*V-s*s)
      +(4*a-2*s)*(4*b-2*s) = 2*U+2*V-5*s*s+16*a*b := by grind

theorem gridCorrection (N R S : Rat) :
    4*N*R+(32-10*N)*S+(4*N+1)*(2*S-R) = -R+(34-2*N)*S := by grind

theorem gridND (N R S : Rat) (hN : 17 ≤ N) (hS : 0 ≤ S) (hR : 0 < R) :
    -R+(34-2*N)*S < 0 := by
  have h := Rat.mul_le_mul_of_nonneg_right (a := 34-2*N) (b := 0) (by grind) hS
  grind

theorem pairSix (x y : Rat) :
    (x+y)^6+(x-y)^6 = 2*x^6+30*x^4*y^2+30*x^2*y^4+2*y^6 := by grind

theorem pairDiag (N : Rat) : 2*(N-1)+2*(16-N)=30 := by grind

theorem explicitConstants :
    (9*15*21+13*27+7*27*20+729 : Nat) ≤ 8000 ∧
    240+8*(13+7*5) ≤ (1000 : Nat) ∧
    (1:Rat)/4320/2000=1/8640000 := by decide +kernel

def bigM : Rat := 1000*(8640000:Rat)^6
def ep : Rat := 1/4320
def eta : Rat := 1/(1+360*(8000+21*bigM))
def corr0 : Rat := -((-5376)+(73/6:Rat)*192+(73/12:Rat)*480+ep*20736 +
  eta*(256+(73/6:Rat)*(256/3)+(73/12:Rat)*(-320/3)+ep*5760+bigM*(896/27))) / (3240+eta*720)
def corr1 : Rat := -(3456+(73/6:Rat)*(-288)+ep*34560 +
  eta*(768+(73/6:Rat)*(-64)+ep*11520+bigM*(832/27))) / (6912+eta*2304)
def corr2 : Rat := -(8640+(73/12:Rat)*(-1440)+ep*69120 +
  eta*(640+(73/12:Rat)*(-320)+ep*28800+bigM*(18880/27))) / (16200+eta*15120)

theorem correctionSigns : 0 < corr0 ∧ 0 < corr1 ∧ 0 < corr2 := by decide +kernel

def p : Int := 101
def md (x : Int) : Int := x % p

def congruentRat (x : Rat) (a : Int) : Bool :=
  md (x.num-a*(Int.ofNat x.den)) == 0 && md (Int.ofNat x.den) != 0

theorem correctionResidues :
    congruentRat corr0 21 = true ∧ congruentRat corr1 58 = true ∧
    congruentRat corr2 82 = true ∧ congruentRat ep 79 = true ∧
    congruentRat bigM 63 = true ∧ congruentRat (73/6) 29 = true ∧
    congruentRat (73/12) 65 = true ∧ congruentRat (1/2) 51 = true ∧
    congruentRat (1/3) 34 = true ∧ congruentRat (1/6) 17 = true := by decide +kernel

structure Jet where
  v : Int
  a : Int
  b : Int
  c : Int
  deriving Repr, Inhabited

def jc (x : Int) : Jet := ⟨md x,0,0,0⟩
def ja (x y : Jet) : Jet := ⟨md (x.v+y.v),md (x.a+y.a),md (x.b+y.b),md (x.c+y.c)⟩
def jn (x : Jet) : Jet := ⟨md (-x.v),md (-x.a),md (-x.b),md (-x.c)⟩
def js (x y : Jet) : Jet := ja x (jn y)
def jm (x y : Jet) : Jet := ⟨md (x.v*y.v),md (x.a*y.v+x.v*y.a),md (x.b*y.v+x.v*y.b),md (x.c*y.v+x.a*y.b+x.b*y.a+x.v*y.c)⟩
def jscale (a : Int) (x : Jet) : Jet := jm (jc a) x
def j2 (x : Jet) : Jet := jm x x
def j3 (x : Jet) : Jet := jm (j2 x) x
def jsum (xs : List Jet) : Jet := xs.foldl ja (jc 0)
def pairProds : List Jet → List Jet
  | [] => []
  | x::xs => (xs.map (jm x)) ++ pairProds xs
def triples : List Jet → List Jet
  | [] => []
  | x::xs => ((pairProds xs).map (jm x)) ++ triples xs

def formJet (zs : List Jet) : Jet :=
  let s := zs[0]!
  let xx := zs.drop 1 |>.take 2
  let yy := zs.drop 3
  let xs := xx ++ [js s (jsum xx)]
  let ys := yy ++ [js s (jsum yy)]
  let S := j2 s
  let U := jsum (xs.map j2)
  let V := jsum (ys.map j2)
  let R := ja U V
  let F := jm S (jm (js (jscale 2 U) S) (js (jscale 2 V) S))
  let tx := triples xs
  let ty := triples ys
  let G := jm (j3 s) (jsum tx)
  let H := jm (j3 s) (jsum ty)
  let B := jsum ((tx++ty).map j2)
  let r0 := jscale 51 S
  let r1 := js U (jscale 34 S)
  let r2 := js V (jscale 17 S)
  jsum [F,jscale 29 G,jscale 65 H,jscale 79 (j3 R),jscale 63 B,
      jscale 21 (j3 r0),jscale 58 (j3 r1),jscale 82 (j3 r2)]

def hess (w : List Int) (i j : Nat) : Int :=
  (formJet ((List.range 8).map fun k =>
    ⟨md w[k]!, if k==i then 1 else 0, if k==j then 1 else 0, 0⟩)).c

def pairs : List (Nat × Nat) := (List.range 8).flatMap fun i =>
  (List.range (8-i)).map fun j => (i,i+j)

#print axioms gridSecondCoeff
#print axioms gridCorrection
#print axioms gridND
#print axioms pairSix
#print axioms pairDiag
#print axioms explicitConstants
#print axioms correctionSigns
#print axioms correctionResidues

end Grid8Review97
