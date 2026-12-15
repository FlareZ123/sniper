import Std

namespace Pentagram137

-- Exact unreduced integer-pair rationals. All concrete denominators below
-- are positive; no floating or native_decide evaluation is used.
structure Q where
  num : Int
  den : Int

def q (a b : Int) : Q := ⟨a,b⟩
def add (a b : Q) : Q := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def neg (a : Q) : Q := q (-a.num) a.den
def sub (a b : Q) : Q := add a (neg b)
def mul (a b : Q) : Q := q (a.num*b.num) (a.den*b.den)
def pow (a : Q) (n : Nat) : Q := q (a.num^n) (a.den^n)
def lt (a b : Q) : Prop := a.num*b.den < b.num*a.den
local infixl:65 " +q " => add
local infixl:65 " -q " => sub
local infixl:70 " *q " => mul
local infixr:80 " ^q " => pow
local infix:50 " <q " => lt

def term (d : Int) (i : Nat) : Q :=
  q (if i%2=0 then 1 else -1) ((2*(i:Int)+1)*d^(2*i+1))
def atanTrunc (d : Int) : Nat → Q
  | 0 => q 0 1
  | n+1 => atanTrunc d n +q term d n
def atanLo (d : Int) := atanTrunc d 32
def atanHi (d : Int) := atanLo d +q term d 32
def piLo := q 16 1 *q atanLo 5 -q q 4 1 *q atanHi 239
def piHi := q 16 1 *q atanHi 5 -q q 4 1 *q atanLo 239

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pi_lower : q 884279719003555 281474976710656 <q piLo := by unfold lt; decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pi_upper : piHi <q q 7074237752028441 2251799813685248 := by unfold lt; decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pi_upper_simple : piHi <q q 3142 1000 := by unfold lt; decide

def fac : Nat → Int
  | 0 => 1
  | n+1 => (n+1 : Nat) * fac n

theorem sine_remainder : (q 1571 1000)^q 22 *q q 1 (fac 23) <q
    q 1298074214633707 1298074214633706907132624082305024 := by unfold lt; decide
theorem cosine_remainder : (q 1571 1000)^q 22 *q q 1 (fac 22) <q
    q 2028240960365167 20282409603651670423947251286016 := by unfold lt; decide
theorem gauss_node_lower : (q 1300077228592327 4503599627370496)^q 2 <q q 1 12 := by unfold lt; decide
theorem gauss_node_upper : q 1 12 <q (q 5200308914369309 18014398509481984)^q 2 := by unfold lt; decide

-- The rational factor q/(alpha+q) in the original monotone root.
theorem qfactor_strict (a x y : Int) (ha : 0 < a) (hxy : x < y) :
    x*(a+y) < y*(a+x) := by
  have h := Int.mul_pos ha (show 0 < y-x by omega)
  grind

-- The derivative lower bound 4/h+3/(1-h)>=13, cleared of denominators
-- with h=H/(H+K). The identity is valid without sign assumptions.
theorem derivative_identity (H K : Int) :
    (4*K+3*H)*(H+K)-13*H*K = 3*(H-K)*(H-K)+K*K := by grind

theorem derivative13 (H K : Int) :
    13*H*K ≤ (4*K+3*H)*(H+K) := by
  have square_nonneg (x : Int) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h := square_nonneg (H-K)
  have j := square_nonneg K
  have d := derivative_identity H K
  grind

-- B >= Y*v implies Y*Z*v <= B*(B+Z), for nonnegative rational
-- quantities after a common denominator has been cleared.
theorem derivative_compensation (Y Z v B : Nat) (h : Y*v ≤ B) :
    Y*Z*v ≤ B*(B+Z) := by
  calc
    Y*Z*v = (Y*v)*Z := by ac_rfl
    _ ≤ B*Z := Nat.mul_le_mul_right Z h
    _ ≤ B*(B+Z) := by rw [Nat.mul_add]; omega

-- Fresh original certificate (CI replay), independent limiting certificate,
-- and explicit uniform large-n cutoff.
theorem original_ci_strict : (576449202868863716 : Nat) < 2^59 := by decide

theorem limit_upper : (574039571790050736 : Nat) * 10000 < 4979*2^60 := by decide

theorem limit_lower : (4974 : Nat)*2^60 < 573507365638955833*10000 := by decide

theorem eventual_cutoff : q 7 65 *q q 420 (148*149) +q
    q 332640000 (148*149*150*151*152*153) <q q 21 10000 := by unfold lt; decide

#print axioms pi_lower
#print axioms pi_upper
#print axioms pi_upper_simple
#print axioms sine_remainder
#print axioms cosine_remainder
#print axioms gauss_node_lower
#print axioms gauss_node_upper
#print axioms qfactor_strict
#print axioms derivative_identity
#print axioms derivative13
#print axioms derivative_compensation
#print axioms original_ci_strict
#print axioms limit_upper
#print axioms limit_lower
#print axioms eventual_cutoff
end Pentagram137
