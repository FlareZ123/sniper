import Std

/-! Agent59: exact arithmetic gates for the degree-20 rooted-cap candidate.
No native_decide, sorry, or opaque rational reduction. The graph-theoretic
metric decomposition and finite Python DP are not formalized here. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace NBEvenCap20Complete59
structure Q where
  n : Int
  d : Int
  deriving Repr

def q (n : Int) (d : Int := 1) : Q := ⟨n,d⟩
def add (x y : Q) : Q := q (x.n*y.d+y.n*x.d) (x.d*y.d)
def neg (x : Q) : Q := q (-x.n) x.d
def sub (x y : Q) : Q := add x (neg y)
def mul (x y : Q) : Q := q (x.n*y.n) (x.d*y.d)
def div (x y : Q) : Q :=
  if y.n < 0 then q (-x.n*y.d) (-x.d*y.n) else q (x.n*y.d) (x.d*y.n)
def le (x y : Q) : Bool := decide (x.n*y.d ≤ y.n*x.d)
def lt (x y : Q) : Bool := decide (x.n*y.d < y.n*x.d)
def eq (x y : Q) : Bool := decide (x.n*y.d = y.n*x.d)
def mx (x y : Q) : Q := if le x y then y else x
instance : Add Q := ⟨add⟩
instance : Sub Q := ⟨sub⟩
instance : Mul Q := ⟨mul⟩
instance : Div Q := ⟨div⟩
instance : Neg Q := ⟨neg⟩
instance : OfNat Q n := ⟨q n⟩
def pow (x : Q) : Nat → Q | 0 => 1 | n+1 => x * pow x n

def D : Int := 20
def lam : Q := q 19 18
def A (k : Int) : Q :=
  let z := D+1-k
  q (z*(z-1)) (D*k*(D+1)) / (1+q D*lam) +
  q z (z+1) / (1+q (k-1)*lam) +
  q (k*(k-2)) (D*(z+1)*(D+2)) / (1+q (D+1)*lam)
def c : Q := (q 2 3-q 1 20+A 18)/22
def M0 (r : Nat) : Q := if r=0 then 0 else
  mx (A (2*Int.ofNat r)-21*c) (q r * (A 2-21*c))
def eps (r : Nat) : Q := q ([0,415,155,400,300,319,339,239,484,0].getD r 0) 10000
def M (r : Nat) : Q := mx (M0 r) (q r 9 * M0 9-eps r)
def h (b : Nat) : Q := q 1 20+c-M (10-b/2)
def R (b : Nat) : Q := h b-M (b/2)
def bs : List Nat := [2,4,6,8,10,12,14,16,18]
def w0 : Q := q 2 21
def A0 : Q := q 3 2-w0
def a : Q := q 1 10
def alpha : Q := (1-a)/2
def sigma : Q := A0/(1+a)-alpha-q 1 2/pow (1+a) 2-a*a/(2*(1+a))
def charge : Q := q 67 1000
def kappa : Q := q 73 500
def base : Q := 3-A0+alpha+sigma

theorem coefficient : eq c (q 262795451 8715538524) &&
    eq (20*c) (q 1313977255 2178884631) = true := by decide

theorem potential_endpoints :
    (eq (M 0) 0 && eq (M 9) (M0 9) && eq (h 2) (q 2 3) &&
    le (-2*(1+q 1 18)/(3*(3+q 2 18))) (M 1) && le (M 1) c) = true := by decide

theorem superadditive :
    ((List.range 10).all fun i => (List.range (10-i)).all fun j =>
      le (M i+M j) (M (i+j))) = true := by decide

theorem root_budget :
    (bs.all fun b => lt (3*R b) (base-charge)) = true := by decide

theorem two_bead_root : lt (3*R 2) (base-2*charge) = true := by decide

theorem series_endpoints :
    (le sigma (alpha+a) && le (sigma+q 1 2/pow (1+a) 2) (2*(alpha+a))) = true := by decide

-- Canonical bead polynomial, independently expressed via the rank-one formula.
def bead (w : Q) : Q :=
  let n : Q := 21
  let k := (2-n*w)/(2*n*(n-2))
  let sw2 := q 171 *w0*w0+38*pow (w0+k) 2+w*w
  let grad := 38*k*k+q 4 21*(q 20 21+2*k)
  let rv := q 2 19*(1-w)
  3*n*h 20-(3-A0)-q 3 2*(sw2+grad)+(1-w)*(w0+rv/2-q 3 2*w)

def B0 : Q := bead 0

theorem bead_positive : lt alpha B0 = true := by decide

theorem bead_coefficients :
    (eq (bead 1) (B0-q 1105 798-q 1 38) &&
     eq (bead (q 1 2)) (B0-q 1105 1596-q 1 152)) = true := by decide

theorem bead_slope :
    (lt (q 2 19*(q 1105 798+q 2 19/(76*(1+a)))) kappa &&
    lt (kappa/(1+a)) (q 1 6/pow (1+a) 2) &&
    lt (kappa/(2*(1+a))) charge) = true := by decide

-- Algebraic interface of the new hybrid reserve: two disjoint costs can
-- be upper-bounded separately. No probabilistic independence is required.
theorem hybrid_additive (reserve base low high lowUpper highUpper : Int)
    (hR : reserve ≥ base-low-high) (hL : low ≤ lowUpper) (hH : high ≤ highUpper) :
    reserve ≥ base-lowUpper-highUpper := by omega

#print axioms coefficient
#print axioms potential_endpoints
#print axioms superadditive
#print axioms root_budget
#print axioms two_bead_root
#print axioms series_endpoints
#print axioms bead_positive
#print axioms bead_coefficients
#print axioms bead_slope
#print axioms hybrid_additive
end NBEvenCap20Complete59
