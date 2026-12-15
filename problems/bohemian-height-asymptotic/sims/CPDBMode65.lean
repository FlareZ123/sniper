import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CPDBMode65

/-- Arithmetic in Q(sqrt(5)); (a,b) denotes a+b sqrt(5). -/
abbrev Q5 := Rat × Rat

def q (a : Rat) : Q5 := (a,0)
def add (u v : Q5) : Q5 := (u.1+v.1,u.2+v.2)
def neg (u : Q5) : Q5 := (-u.1,-u.2)
def sub (u v : Q5) : Q5 := add u (neg v)
def mul (u v : Q5) : Q5 := (u.1*v.1+5*u.2*v.2,u.1*v.2+u.2*v.1)
def inv (u : Q5) : Q5 := (u.1/(u.1^2-5*u.2^2), -u.2/(u.1^2-5*u.2^2))
def scale (a : Rat) (u : Q5) : Q5 := (a*u.1,a*u.2)
def pow (u : Q5) : Nat → Q5
  | 0 => q 1
  | n+1 => mul u (pow u n)

def sum (xs : List Q5) : Q5 := xs.foldl add (q 0)
def get (xs : List Q5) (k : Nat) : Q5 := xs[k]?.getD (q 0)
def prod (xs ys : List Q5) (k : Nat) : Q5 :=
  sum ((List.range (k+1)).map fun j => mul (get xs j) (get ys (k-j)))
def seriesMul (xs ys : List Q5) (n : Nat) : List Q5 :=
  (List.range (n+1)).map (prod xs ys)

def expS : List Q5 := [q 1,q 1,q (1/2),q (1/6),q (1/24),q (1/120)]
def exp2S : List Q5 := [q 1,q 2,q 2,q (4/3),q (2/3),q (4/15)]

-- Derivatives of log lambda(e^s) and log a(e^s) at s=0,
-- converted to Taylor coefficients.
def mu : Q5 := (1/2,-1/10)
def v : Q5 := (0,3/25)
def k3 : Q5 := (0,11/125)
def k4 : Q5 := (0,-3/125)
def k5 : Q5 := (0,-173/625)
def alpha : Q5 := (-1/5,1/5)
def beta : Q5 := (-8/25,4/25)
def a3 : Q5 := (-48/125,8/125)
def L : List Q5 := [q 0,mu,scale (1/2) v,scale (1/6) k3,scale (1/24) k4,scale (1/120) k5]
def J : List Q5 := [q 0,alpha,scale (1/2) beta,scale (1/6) a3]

/-- Generate a Taylor series f from its constant and logarithmic series,
    using f' = f (log f)'. -/
def fromLog (logS : List Q5) (f0 : Q5) (n : Nat) : List Q5 :=
  (List.range n).foldl (fun fs k => fs ++ [scale (1/(k+1 : Nat))
    (sum ((List.range (k+1)).map fun j =>
      mul (get fs j) (scale (k+1-j : Nat) (get logS (k+1-j)))))]) [f0]

def lam : List Q5 := fromLog L (3/2,1/2) 5
def aa : List Q5 := fromLog J (1/2,1/10) 3

def lamResidual (k : Nat) : Q5 :=
  add (sub (prod lam lam k) (add (prod expS lam k) (scale 2 (get lam k)))) (get expS k)

def twiceAMinusOne : List Q5 := (List.range 4).map fun k =>
  sub (scale 2 (get aa k)) (if k = 0 then q 1 else q 0)
def exp2PlusFour : List Q5 := (List.range 4).map fun k =>
  add (get exp2S k) (if k = 0 then q 4 else q 0)
def aResidual (k : Nat) : Q5 :=
  sub (prod (seriesMul twiceAMinusOne twiceAMinusOne 3) exp2PlusFour k) (get exp2S k)

/-- Polynomial equation for lambda through degree five. -/
theorem lambda_series_check : (List.range 6).map lamResidual = List.replicate 6 (q 0) := by decide +kernel
/-- Algebraic equation for a through degree three. -/
theorem amplitude_series_check : (List.range 4).map aResidual = List.replicate 4 (q 0) := by decide +kernel

-- Gaussian expectation functional on even monomials, normalized to E[1]=1.
def oddDoubleFact : Nat → Nat
  | 0 => 1
  | j+1 => (2*j+1)*oddDoubleFact j

def gaussianMoment (j : Nat) : Q5 :=
  if j%2=0 then scale (oddDoubleFact (j/2) : Nat) (pow (inv v) (j/2)) else q 0

def expect (ps : List Q5) : Q5 :=
  sum (ps.zipIdx |>.map fun (a,j) => mul a (gaussianMoment j))
def pad (n : Nat) (xs : List Q5) : List Q5 := List.replicate n (q 0) ++ xs

def dStar : Q5 := sub alpha (scale (1/2) (mul k3 (inv v)))
def B : Q5 := sub (add (scale (-1/2) (mul beta (inv v))) (scale (1/8) (mul k4 (pow (inv v) 2))))
  (scale (1/12) (mul (pow k3 2) (pow (inv v) 3)))
def W : List Q5 := [q 0,sub alpha dStar,q 0,scale (-1/6) k3]
def Y : List Q5 := [q 0,q 0,scale (-1/2) beta,q 0,scale (1/24) k4]
def Z : List Q5 := [q 0,q 0,q 0,scale (-1/6) a3,q 0,scale (1/120) k5]
def W3 : List Q5 := seriesMul (seriesMul W W 6) W 9

def delta2 : Q5 :=
  sub (sub (add (expect (pad 1 Z)) (expect (pad 1 (seriesMul W Y 7))))
    (scale (1/6) (expect (pad 1 W3)))) (scale (1/24) (expect (pad 3 W)))
def shift : Q5 := mul v delta2

theorem dStar_check : dStar = (-17/30,1/5) := by decide +kernel
theorem B_check : B = (-2/3,487/3240) := by decide +kernel
theorem shift_check : shift = (2/9,-79/2025) := by decide +kernel

/-- The gap to the nearest negative quadratic norm is 56, not 4. -/
theorem norm_identity (n k : Int) :
  (15*n-2-30*k)^2 - 5*(3*(n-2))^2 =
  60*(3*n^2+2*n+15*k^2+2*k-15*n*k-3)+4 := by
  grind

theorem negative_norm_gap (n k : Int)
    (h : (15*n-2-30*k)^2 - 5*(3*(n-2))^2 < 0) :
    (15*n-2-30*k)^2 - 5*(3*(n-2))^2 ≤ -56 := by
  rw [norm_identity] at h ⊢
  omega

-- Exact rational square comparisons establish 0 < shift and
-- 180 sqrt(5) shift = 40 sqrt(5)-316/9 < 56.
theorem positive_shift_square : (79 : Rat)^2 * 5 < (450 : Rat)^2 := by decide +kernel
theorem upper_shift_square : (360 : Rat)^2 * 5 < (820 : Rat)^2 := by decide +kernel

#print axioms lambda_series_check
#print axioms amplitude_series_check
#print axioms dStar_check
#print axioms B_check
#print axioms shift_check
#print axioms norm_identity
#print axioms negative_norm_gap
#print axioms positive_shift_square
#print axioms upper_shift_square

end CPDBMode65
