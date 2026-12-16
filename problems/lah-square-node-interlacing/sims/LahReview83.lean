import Std

/- Exact rational checks supporting the derivative bounds in the independent
   review of the Lah saddle certificate. These do not formalize complex
   analysis, interval arithmetic, or the full interlacing theorem. -/
namespace LahReview83

structure Q where
  n : Int
  d : Int
  deriving Repr
instance (n : Nat) : OfNat Q n := ⟨⟨n,1⟩⟩
def ofN (n : Nat) : Q := ⟨n,1⟩
instance : Add Q := ⟨fun a b => ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.n*b.d-b.n*a.d,a.d*b.d⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.n*b.n,a.d*b.d⟩⟩
instance : Div Q := ⟨fun a b =>
  if b.n < 0 then ⟨-a.n*b.d,-a.d*b.n⟩ else ⟨a.n*b.d,a.d*b.n⟩⟩
def qlt (a b : Q) : Bool := decide (a.n*b.d < b.n*a.d)
def qle (a b : Q) : Bool := decide (a.n*b.d ≤ b.n*a.d)
def qeq (a b : Q) : Bool := decide (a.n*b.d = b.n*a.d)
def qmax (a b : Q) : Q := if qlt a b then b else a
def sq (a : Q) : Q := a*a

instance : Neg Q := ⟨fun a => ⟨-a.n,a.d⟩⟩
def qpow (a : Q) : Nat → Q | 0 => 1 | n+1 => a * qpow a n
instance : HPow Q Nat Q := ⟨qpow⟩
instance : LT Q := ⟨fun a b => a.n*b.d < b.n*a.d⟩
instance : LE Q := ⟨fun a b => a.n*b.d ≤ b.n*a.d⟩
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.n*b.d < b.n*a.d))
instance (a b : Q) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.n*b.d ≤ b.n*a.d))

-- Use explicit integer cross-products, not floating arithmetic.
def a : Q := 51/10
def b : Q := 50
def c : Q := 1000
def lam : Q := 54/100
def t : Q := 13/10
def u : Q := 27/10
def u1 : Q := 2*t*u
def u2 : Q := 4*t*t*u+2*u*u
def u3 : Q := 8*t*t*t*u+16*t*u*u

theorem bound_E1 : (u1*a+a+lam*a*a)/2 < 30 := by decide
theorem bound_E2 : (u2*a*a+u1*b+2*a*a+lam*(a*a*a+a*b))/2 < 800 := by decide
theorem bound_E3 : (u3*a*a*a+3*u2*a*b+u1*c+3*(a*a*a+a*b)+lam*(a*a*a*a+3*a*a*b+a*c))/2 < 35000 := by decide
theorem amplitude2 : a*a+b < 77 := by decide
theorem amplitude3 : a*a*a+3*a*b+c < 1900 := by decide
-- At |t|>=11, divide the third-derivative polynomial by t^6.
theorem tail_polynomial : (1900 : Q)/11^6+54170/11^4+85770/11^2+27000 < 30000 := by decide
-- Local-to-outer quadratic comparison is concave, so endpoint checks suffice.
theorem local_endpoint1 : (175:Q)/1000*(1/2)^2+175/1000*(1/2)-4375/100000 >= (3/10)*(1/2)^2 := by decide
theorem local_endpoint2 : (175:Q)/1000+175/1000-4375/100000 >= 3/10 := by decide
theorem outer_drop : (3:Q)/10*(86/100)^2 > 22/100 := by decide
theorem far_drop : (4:Q)-322/100 >= 4/6 := by decide
theorem small_log_derivative : (6:Q)/11-(6/10)*11 < -6 := by decide
theorem far_log_derivative : (6:Q)/4-(256/6-1) < -40 := by decide
theorem middle_monotone : (7:Q)/(2*256)-22/100 < 0 := by decide
theorem far_monotone : (7:Q)/(2*256)-4/6 < 0 := by decide

-- Rational alternating Machin brackets: a separate exact check of the
-- rational pi constants in the pinned C++ interval certificate.
def atanTerm (x : Q) (k : Nat) : Q :=
  (if k % 2 == 0 then 1 else -1) * x^(2*k+1) / ofN (2*k+1)
def atanSum (x : Q) (n : Nat) : Q :=
  (List.range n).foldl (fun s k => s + atanTerm x k) 0
-- 20 terms give a lower bound, 21 an upper, for positive x<1.
def piLo : Q := 16*atanSum (1/5) 20 - 4*atanSum (1/239) 21
def piHi : Q := 16*atanSum (1/5) 21 - 4*atanSum (1/239) 20
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pi_lower : (3141592653589793:Q)/1000000000000000 < piLo := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pi_upper : piHi < (3141592653589794:Q)/1000000000000000 := by decide

#print axioms bound_E1
#print axioms bound_E2
#print axioms bound_E3
#print axioms amplitude2
#print axioms amplitude3
#print axioms tail_polynomial
#print axioms local_endpoint1
#print axioms local_endpoint2
#print axioms outer_drop
#print axioms far_drop
#print axioms small_log_derivative
#print axioms far_log_derivative
#print axioms middle_monotone
#print axioms far_monotone
#print axioms pi_lower
#print axioms pi_upper
end LahReview83
