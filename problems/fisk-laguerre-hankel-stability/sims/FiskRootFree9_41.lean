import Std

/- Exact finite algebra in the odd-order root-free Taylor certificate.
   No analytic, MPFR, or full winding claim is encoded here. -/
namespace FiskRootFree9_41
abbrev GI := Int × Int
abbrev P := List GI

def ga (x y : GI) : GI := (x.1+y.1,x.2+y.2)
def gm (x y : GI) : GI := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1)
def gr (z : Int) : GI := (z,0)
def ip (n : Int) : GI :=
  match n % 4 with
  | 0 => (1,0) | 1 => (0,1) | 2 => (-1,0) | _ => (0,-1)
def gp (a : GI) : Nat → GI
  | 0 => (1,0) | n+1 => gm a (gp a n)
def coeffAt (p : P) (j : Nat) : GI := p[j]?.getD (0,0)
def pa (p q : P) : P := (List.range (max p.length q.length)).map (fun j => ga (coeffAt p j) (coeffAt q j))
def ps (c : GI) (p : P) : P := p.map (gm c)
def pm (p q : P) : P :=
  (List.range (p.length+q.length-1)).map fun j =>
    ((List.range (j+1)).map fun l => gm (coeffAt p l) (coeffAt q (j-l))).foldl ga (0,0)
def pp (p : P) : Nat → P
  | 0 => [(1,0)] | n+1 => pm p (pp p n)
def mono (a : Nat) (c : GI) : P := List.replicate a (0,0) ++ [c]
def xp : P := [(0,1),(1,0)]
def xm : P := [(0,-1),(1,0)]
def binom : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

def coeff : List (List Int) := [[0,-10,-20,-24,-16],[-10,-10,-4,8,16],[0,6,12,8,-16],[6,6,-4,-24,16],[0,-10,-20,40,-16],[-10,-10,60,-56,16],[0,70,-116,72,-16]]
def pf (a : Nat) : P :=
  ((List.range 5).map fun j =>
    let c := (coeff[a-1]?.getD [])[j]?.getD 0
    ps (gm (gr c) (ip (Int.ofNat a+Int.ofNat (j+1)))) (pm (pp xm 5) (pp xp (4-j)))) |>.foldl pa []
def pfCheck : Bool := (List.range 7).all fun j =>
  let a := j+1
  let p := pf a
  (List.range 10).all fun k => (coeffAt p k).1 == (if k=a then 256 else 0)

/-- Cross-multiplied real partial fractions for the p=5 rational weight. -/
theorem partialFractionTable : pfCheck = true := by decide

-- The coefficient of delta^d for one node, with the binomial factor removed.
def jetRhs (a d : Nat) : P :=
  let sign : Int := if a%2=1 then -1 else 1
  ((List.range (a+1)).map fun l =>
    let p := 9+d-a+l
    let s : Int := if (p-1)%2=0 then 1 else -1
    let c := gm (gr (sign*s*Int.ofNat (binom a l))) (ip (Int.ofNat a-9+Int.ofNat p))
    ps c (pp xp (a-l))) |>.foldl pa []
def jetCheck : Bool := (List.range 7).all fun j =>
  (List.range 7).all fun d =>
    let a := j+1
    jetRhs a d == mono a (ip (-Int.ofNat d))

/-- All 49 cross-multiplied Riccati-power-sum to Taylor-moment identities used by P=6. -/
theorem momentJetTable : jetCheck = true := by decide

/-- All finite continued-fraction coefficients belong to [0,2] after scaling. -/
theorem positiveFractionCoefficients (N r : Nat) (h : r < N) :
  0 < N-r ∧ 2*(N-r) ≤ 2*N+9 ∧ 2*N+9 ≤ 2*(N+9+r) ∧ 2*(N+9+r) ≤ 2*(2*N+9) := by omega

/-- Exact geometric majorant ratio for order nine, rank four, P=6. -/
theorem remainderRatio (d : Nat) (h : 7 ≤ d) : 8*(36+d) ≤ 43*(d+1) := by omega

-- The integer coefficient in the first omitted Taylor term.
theorem remainderBinomial : binom 42 7 = 26978328 := by decide

#print axioms partialFractionTable
#print axioms momentJetTable
#print axioms positiveFractionCoefficients
#print axioms remainderRatio
#print axioms remainderBinomial
end FiskRootFree9_41
