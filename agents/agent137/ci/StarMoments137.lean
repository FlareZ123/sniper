import Std
namespace StarMoments137

-- A subset describes the sum of those coordinates in a six-gap simplex.
abbrev Term := Int × List Nat
abbrev Expr := List Term

def rising (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rising a n * (a+n)

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

-- Common-denominator moment numerator E[S_I^p S_J^q]*(6)_(p+q).
-- Split I,J into the two disjoint differences and their common part.
def pairMoment (I J : List Nat) (p q : Nat) : Nat :=
  let a := (I.filter fun i => !(J.contains i)).length
  let b := (J.filter fun j => !(I.contains j)).length
  let c := (I.filter fun i => J.contains i).length
  ((List.range (p+1)).map fun i =>
    ((List.range (q+1)).map fun j =>
      choose p i * choose q j * rising a i * rising b j * rising c (p+q-i-j)).sum).sum

def meanNum (E : Expr) (p : Nat) : Int :=
  (E.map fun z => z.1 * (rising z.2.length p : Int)).sum

def prodNum (E F : Expr) (p q : Nat) : Int :=
  (E.map fun z => (F.map fun w => z.1*w.1*(pairMoment z.2 w.2 p q : Int)).sum).sum

def negExpr (E : Expr) : Expr := E.map fun z => (-z.1,z.2)

-- Coordinate order x,t,y,w,z,v. Y=y+w, Z=z+v, X=x+z.
def pos0 : Expr := [(1,[2,3,4,5]),(1,[1,2,3,4,5]),(5,[2,3]),(2,[5]),(2,[0,4])]
def neg0 : Expr := [(2,[0,2,3,4]),(2,[4]),(2,[4,5]),(1,[1,2,3])]
def pos1 : Expr := [(1,[2,3,4,5]),(1,[1,4,5]),(1,[2,3]),(2,[5]),(2,[0,4])]
def neg1 : Expr := [(2,[0,2,3,4]),(4,[2,3]),(2,[4]),(2,[4,5]),(1,[1])]
def D0 := pos0 ++ negExpr neg0
def D1 := pos1 ++ negExpr neg1
def A : Expr := [(1,[2,3,4,5]),(7,[2,3]),(-1,[4,5])]
def P4 := pos0
def N4 := neg0 ++ [(4,[2,3])]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem D_square_moment :
  (prodNum D0 D0 2 2 + prodNum D1 D1 2 2)*189 = 355*(rising 6 4 : Int) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem A_square_moment : prodNum A A 2 2 *21 = 65*(rising 6 4 : Int) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem R_first_moment : (meanNum P4 4 + meanNum N4 4)*18 = 37*(rising 6 4 : Int) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem R_square_moment :
  (prodNum P4 P4 4 4 + prodNum N4 N4 4 4)*45045 = 136228*(rising 6 8 : Int) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem R_diff_square_moment :
  (prodNum P4 P4 4 4 + prodNum N4 N4 4 4 - 2*prodNum P4 N4 4 4)*45045 = 14566*(rising 6 8 : Int) := by decide

-- Exact cross-multiplied rational arithmetic for the cutoff.
structure Q where
  num : Int
  den : Int

def q (a b : Int) : Q := ⟨a,b⟩
def add (a b : Q) : Q := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def mul (a b : Q) : Q := q (a.num*b.num) (a.den*b.den)
def pow (a : Q) (n : Nat) : Q := q (a.num^n) (a.den^n)
def lt (a b : Q) : Prop := a.num*b.den < b.num*a.den
local infixl:65 " +q " => add
local infixl:70 " *q " => mul
local infixr:80 " ^q " => pow
local infix:50 " <q " => lt

theorem cs_D : q 355 189 <q (q 7 5)^q 2 := by unfold lt; decide
theorem cs_A : q 65 21 <q (q 9 5)^q 2 := by unfold lt; decide
theorem cs_R : q 136228 45045 <q (q 7 4)^q 2 := by unfold lt; decide
theorem cs_diff : q 14566 45045 <q (q 3 5)^q 2 := by unfold lt; decide
theorem R_max_mean : (q 37 18 +q q 3 5) *q q 1 2 <q q 4 3 := by unfold lt; decide

-- S <= 21/10 and pi > 157/50 give this log-sinc remainder constant.
def rr := q 24649 (180*(24649-11025))
def C4 := q 4 (3*12) *q rr +q q 63 (25*5184) +q q 355 (189*3456)
def C6 := q 63 (20*864) *q rr +q q 49 (20*288) *q rr
def C8 := q 49 (16*96) *q rr ^q 2

def Sbound (n p : Nat) := (q 22 7)^q p *q q (rising 6 p) (rising n p)
def tailNum (n : Nat) : Nat := ((List.range 6).map fun j => choose (n-1) j*147^j*73^(n-1-j)).sum
def err (n : Nat) := C4 *q Sbound n 4 +q C6 *q Sbound n 6 +q C8 *q Sbound n 8 +q q (2*tailNum n) (220^(n-1))

-- Signed exact interval endpoint from the independent kappa integration.
theorem kappa_negative : (-11710907760195 : Int) < 0 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem cutoff23 : err 23 <q q 21 10000 := by unfold lt; decide

#print axioms D_square_moment
#print axioms A_square_moment
#print axioms R_first_moment
#print axioms R_square_moment
#print axioms R_diff_square_moment
#print axioms cs_D
#print axioms cs_A
#print axioms cs_R
#print axioms cs_diff
#print axioms R_max_mean
#print axioms kappa_negative
#print axioms cutoff23
end StarMoments137
