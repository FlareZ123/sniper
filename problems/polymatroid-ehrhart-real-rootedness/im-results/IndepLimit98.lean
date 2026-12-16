import Std
namespace IndepLimit98

def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*fac k

-- Common denominator 61!*90!: exact integer arithmetic for all
-- terms k <= 61, l <= 2, derivative order r <= 2.
def den : Nat := fac 61 * fac 90

def scaledTerm (k l r : Nat) : Nat :=
  if l ≤ k ∧ r ≤ k then
    fac 27 * (fac k / fac (k-r)) * 292^(k-r) *
      (fac 61 / fac (k-l)) * (fac 90 / fac (27+k+l))
  else 0

def term (k r : Nat) : Int := Int.ofNat (scaledTerm k 0 r+scaledTerm k 1 r+scaledTerm k 2 r)

def psum (r : Nat) : Nat → Int
  | 0 => 0
  | k+1 => psum r k + (if k%2=0 then term k r else -term k r)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem scaled_exact : ∀ (k : Fin 62) (l r : Fin 3), l.val ≤ k.val → r.val ≤ k.val →
    scaledTerm k.val l.val r.val * (fac (k.val-r.val)*fac (k.val-l.val)*fac (27+k.val+l.val)) =
    den * fac 27 * fac k.val * 292^(k.val-r.val) := by decide

-- All three derivative tails have term ratio <=1/10 after term 61.
theorem ratio_bound (k l r : Nat) (hk : k ≥ 61) (hl : l ≤ 2) (hr : r ≤ 2) :
    10*292*(k+1) ≤ (k+1-r)*(k+1-l)*(28+k+l) := by
  have h1 : k-1 ≤ k+1-r := by omega
  have h2 : k-1 ≤ k+1-l := by omega
  have h3 : 28+k ≤ 28+k+l := by omega
  have h4 : 60 ≤ k-1 := by omega
  have h5 : 89 ≤ 28+k := by omega
  have h6 : k+1 ≤ 2*(k-1) := by omega
  have h7 : 10*292*(k+1) ≤ 3212*(k-1) := by omega
  have h8 : 3212 ≤ (k-1)*(28+k) := by
    have hh := Nat.mul_le_mul h4 h5
    omega
  calc
    10*292*(k+1) ≤ 3212*(k-1) := h7
    _ ≤ ((k-1)*(28+k))*(k-1) := Nat.mul_le_mul_right _ h8
    _ = (k-1)*(k-1)*(28+k) := by ac_rfl
    _ ≤ (k+1-r)*(k+1-l)*(28+k+l) := Nat.mul_le_mul (Nat.mul_le_mul h1 h2) h3

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem partial_zero : 9*1000000000*psum 0 61 - 10*1000000000*term 61 0 > 27*Int.ofNat den := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem partial_one_upper : 9*1000000000*psum 1 61 + 10*1000000000*term 61 1 < 9*Int.ofNat den := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem partial_one_lower : 9*1000000000*psum 1 61 - 10*1000000000*term 61 1 > -9*Int.ofNat den := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem partial_two : 9*2000000000*psum 2 61 - 10*2000000000*term 61 2 > 9*Int.ofNat den := by decide
-- Uniform coefficient majorant M_k = 27! 2^k/[k! (27+k)!].
-- This is den times its r-th derivative monomial at x=292.
def scaledMajor (k r : Nat) : Nat :=
  if r ≤ k then fac 27 * 2^k * 292^(k-r) *
    (fac 61 / fac (k-r)) * (fac 90 / fac (27+k)) else 0

def majorSum (r : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => majorSum r k + scaledMajor k r

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem major_exact : ∀ (k : Fin 62) (r : Fin 3), r.val ≤ k.val →
    scaledMajor k.val r.val * (fac (k.val-r.val)*fac (27+k.val)) =
    den * fac 27 * 2^k.val * 292^(k.val-r.val) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem major_partial : ∀ r : Fin 3, majorSum r.val 61 < 20000000*den := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem major_tail : ∀ r : Fin 3, 8*10^20*scaledMajor 61 r.val < 7*den := by decide

theorem major_ratio (k r : Nat) (hk : k ≥ 61) (hr : r ≤ 2) :
    8*584 ≤ (k+1-r)*(28+k) := by
  have h1 : 60 ≤ k+1-r := by omega
  have h2 : 89 ≤ 28+k := by omega
  have h3 := Nat.mul_le_mul h1 h2
  omega

theorem finite_margin : (101:Nat)^2 < 299*49 := by decide

#print axioms scaled_exact
#print axioms major_exact
#print axioms major_partial
#print axioms major_tail
#print axioms major_ratio
#print axioms finite_margin
#print axioms ratio_bound
#print axioms partial_zero
#print axioms partial_one_upper
#print axioms partial_one_lower
#print axioms partial_two
end IndepLimit98
