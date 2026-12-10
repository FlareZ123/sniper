import Std
namespace EvenOffpath21
abbrev Stat := Nat × Nat

def next (a b : Stat) : Stat := (a.1+b.1,a.2+b.2+a.1+b.1)
def counts (j : Nat) : List Stat :=
  (List.range j).foldl (fun xs _ => next (xs[1]!) (xs[2]!) :: xs) [(1,1),(1,0),(1,0)]
def pathStat (j : Nat) : Stat :=
  if j < 2 then (1,0) else (counts (j-2)).head!
-- Exact unreduced fractions; comparison by cross multiplication. All denominators
-- in these checks are positive (including those of inverses used below).
structure R where
  n : Int
  d : Int
  deriving Inhabited
instance : OfNat R k where ofNat := ⟨Int.ofNat k,1⟩
instance : Neg R where neg a := ⟨-a.n,a.d⟩
instance : Add R where add a b := ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩
instance : Sub R where sub a b := ⟨a.n*b.d-b.n*a.d,a.d*b.d⟩
instance : Mul R where mul a b := ⟨a.n*b.n,a.d*b.d⟩
instance : Div R where div a b := ⟨a.n*b.d,a.d*b.n⟩
def pow (a : R) (k : Nat) : R := ⟨a.n^k,a.d^k⟩
def le (a b : R) : Bool := a.d>0 && b.d>0 && a.n*b.d≤b.n*a.d
def lt (a b : R) : Bool := a.d>0 && b.d>0 && a.n*b.d<b.n*a.d
def eq (a b : R) : Bool := le a b && le b a
def alpha (j : Nat) : R := let (n,w):=pathStat j; ⟨Int.ofNat w,Int.ofNat n⟩
def beta (j : Nat) : R := if j==6 then 5/2 else alpha j

def l : R := 132471795/100000000
def u : R := 132471796/100000000
def ell (r : R) : R := (r+1)/(2*r+3)
def el : R := ell l
def eu : R := ell u
def gl : R := 2*el+l/(l+1)*el-1-(2*u/(2*u+3))*eu
def gu : R := 2*eu+u/(u+1)*eu-1-(2*l/(2*l+3))*el
def eps : R := 1/100000

theorem rootBracket : (lt (pow l 3-l-1) 0 && lt 0 (pow u 3-u-1)) = true := by decide
theorem slopeBounds : (le (41/100) el && le el eu && le eu (103/250)) = true := by decide
theorem tailBounds : (le (-9/50) (gl-eps) && le (gu+eps) (-1/20) &&
  le (4*pow (2/3) 49*(7+2*49)/(1-4*pow (2/3) 49)) eps) = true := by decide

def finite (j : Nat) : Bool :=
  let x : R := ⟨Int.ofNat j,1⟩
  le (-1/4) (alpha j-x*eu) && le (alpha j-x*el) (-1/20) &&
    (j<7 || le (-9/50) (alpha j-x*eu))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finiteBounds : ((List.range 46).map (·+3)).all finite = true := by decide

def smallPair (a b : Nat) : Bool :=
  le (beta a+beta b) (beta (a+b+1)) && le (beta a+beta b+1/2) (beta (a+b+2))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem smallPairs : (List.range 7).all (fun a => (List.range 7).all (smallPair a)) = true := by decide

theorem specialValues : (eq (alpha 6) (9/4) && eq (beta 6) (5/2) && eq (alpha 10) 4 && le (11/2) (beta 14)) = true := by decide

theorem intervalMargins : (lt (1/2) (2*(41/100:R)-1/4-1/25) &&
 lt 0 (3*(41/100:R)-1-13/100) &&
 lt (1/2) (4*(41/100:R)-1-13/100) &&
 lt 0 ((41/100:R)-1/4-2/25) &&
 lt (1/2) (2*(41/100:R)-1/4+1/100) &&
 lt (2*(103/250:R)-1/10+1/4) 1 &&
 lt (2*(103/250:R)+1/25-1/20+9/50) 1 &&
 lt (2*(3*(103/250:R)+1/5-1)) 1) = true := by decide

#print axioms rootBracket
#print axioms slopeBounds
#print axioms tailBounds
#print axioms finiteBounds
#print axioms smallPairs
#print axioms specialValues
#print axioms intervalMargins
end EvenOffpath21
