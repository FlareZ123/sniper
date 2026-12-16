import Std
open Lean.Grind Std
namespace IndepUniform111
set_option maxHeartbeats 0
set_option maxRecDepth 200000
set_option exponentiation.threshold 10000

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def den : Int := Int.ofNat (fac 90 * fac 129)
def margin : Int := (den^2 + 10^24-1)/10^24
-- A = 564*(1+u), t=u/A, X=519-21000*t, S=A*X.
-- The following are the homogenized, factorial-scaled binomial products.
def cprod (u A : Int) : Nat → Int
  | 0 => Int.ofNat (fac 129)
  | n+1 => cprod u A n * (A+(36-Int.ofNat n)*u)/Int.ofNat (n+1)

structure State where
  b0 : Int
  b1 : Int
  b2 : Int
  b3 : Int
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  p0 : Int
  p1 : Int
  p2 : Int
  xp : Int
  xprev : Int

def coeff (u b0 b1 b2 b3 c0 c1 c2 c3 : Int) : Int :=
  Int.ofNat (fac 37) * (
  u^4*b3*c0 + 3*u^3*(b3*c1+b2*c0) +
  3*u^2*(b3*c2+b2*c1+b1*c0) + u*(b3*c3+b2*c2+b1*c1+b0*c0) +
  3*u^2*b2*c1 + 3*u*(b2*c2+b1*c1) + (b2*c3+b1*c2+b0*c1))

def init (u A : Int) : State :=
  let b0 := Int.ofNat (fac 90)
  let c0 := cprod u A 36
  let c1 := c0*(A+0*u)/37
  let c2 := c1*(A-u)/38
  let c3 := c2*(A-2*u)/39
  ⟨b0,0,0,0,c0,c1,c2,c3,coeff u b0 0 0 0 c0 c1 c2 c3,0,0,1,0⟩

-- If positive=true, all signs in the sums are made positive.  At u=1,
-- this bounds the l1 norm of the signed polynomial's coefficient vector.
def step (u A S : Int) (positive : Bool) (k : Nat) (s : State) : State :=
  let K := Int.ofNat k
  let b := s.b0*(A-(K+2)*u)/K
  let c := s.c3*(A-(K+2)*u)/(K+39)
  let h := coeff u b s.b0 s.b1 s.b2 s.c1 s.c2 s.c3 c
  let x := if positive then S*s.xp else -S*s.xp
  let d := if positive then K*h*s.xp*A else -K*h*s.xp*A
  ⟨b,s.b0,s.b1,s.b2,s.c1,s.c2,s.c3,c,
    s.p0*A^3+h*x, s.p1*A^3+d, s.p2*A^3+K*(K-1)*h*s.xprev*A^2,
    x,s.xp⟩

def run (u A S : Int) (positive : Bool) : Nat → State
  | 0 => init u A
  | k+1 => step u A S positive (k+1) (run u A S positive k)

def sums (u : Int) (positive : Bool) : State :=
  let A := 564*(1+u)
  let S := 519*A-21000*u
  run u A S positive 90

def packed (u : Int) : Int :=
  let A := 564*(1+u)
  let s := sums u false
  0 - (s.p1^2-s.p0*s.p2+margin*A^614)

def normBound : Int :=
  let s := sums 1 true
  s.p1^2+s.p0*s.p2+margin*1128^614

def base : Nat := 2^8704

def digitsGood (b : Nat) : Nat → Nat → Bool
  | 0, v => v == 0
  | n+1, v =>
    let r := v % b
    decide (0 < r ∧ 2*r < b) && digitsGood b n (v/b)

def packedNat : Nat := (packed (Int.ofNat base)).toNat

-- Degree bound 614: each term has homogeneous degree 37+2k;
-- multiplication by S^(k-r) and A^(3*(90-k)+r) gives degree 307.
-- The two Laguerre products and margin therefore have degree <=614.
-- A strict l1 norm below base/2 makes balanced base digits unique.
theorem l1_norm_bound : normBound < Int.ofNat (base/2) := by decide

theorem positive_packed_digits : digitsGood base 615 packedNat = true := by decide

-- Majorant for the coefficients of the normalized reversal (and its
-- first two derivatives): U(k,r)=37! 2^k 520^(k-r)/((k-r)!(37+k)!).
-- A common denominator permits exact natural-number arithmetic.
def majorDen : Nat := fac 91 * fac 128

def majorNum (k r : Nat) : Nat :=
  if r≤k then fac 37 * 2^k * 520^(k-r) * (majorDen/(fac (k-r)*fac (37+k))) else 0

def sumMaj (r : Nat) : Nat := ((List.range 91).map fun k => majorNum k r).sum

theorem majorant_total : ∀ r : Fin 3, sumMaj r.val < 4000000000*majorDen := by decide

theorem tail_first : ∀ r : Fin 3, 10 * majorNum 91 r.val * (5*10^37) < 9*majorDen := by decide

-- Check the exact ratio for every k>=91 and derivative order <=2:
-- 1040/((k+1-r)(38+k)) < 1/10.  It implies a geometric tail.
theorem tail_ratio (k r : Nat) (hk : 91≤k) (hr : r≤2) :
    10400 < (k+1-r)*(38+k) := by
  have h1 : 90≤k+1-r := by omega
  have h2 : 129≤38+k := by omega
  have h := Nat.mul_le_mul h1 h2
  omega

def wpow : Nat := ((List.range 37).map fun i => 565+i).prod

theorem W_bound : wpow < 4*564^37 := by decide

-- Margin 10^-24; each exact derivative differs from its truncation
-- by < 10^-37 and each truncation has absolute value < 2*10^10.
-- The product-error bound 4*2*10^10*10^-37 + 2*10^-74 < 10^-24.
theorem error_margin : (8*10^47+2 : Nat) < 10^50 := by decide

#print axioms l1_norm_bound
#print axioms positive_packed_digits
#print axioms majorant_total
#print axioms tail_first
#print axioms tail_ratio
#print axioms W_bound
#print axioms error_margin
end IndepUniform111
