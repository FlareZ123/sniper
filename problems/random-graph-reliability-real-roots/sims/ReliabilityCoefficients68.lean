import Std

/-! Arithmetic lemmas supporting the inclusion-exclusion and matching-pole
coefficient calculation for the random reliability proof. No complex-analysis
or probabilistic theorem is formalized here. -/
namespace ReliabilityCoefficients68

def stirling : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 0
  | n + 1, k + 1 => (Int.ofNat (k + 1)) * stirling n (k + 1) + stirling n k

def signedFact : Nat → Int
  | 0 => 1
  | k + 1 => -(Int.ofNat (k + 1)) * signedFact k

def subtotal (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => subtotal n k + signedFact k * stirling n (k + 1)

-- Telescoping the weighted Stirling recurrence: valid for EVERY cutoff.
theorem stirling_telescope (n k : Nat) :
    subtotal (n + 1) k = stirling n 0 - signedFact k * stirling n k := by
  induction k with
  | zero => simp [subtotal, signedFact]
  | succ k ih =>
    rw [subtotal, ih, stirling, signedFact, Int.mul_add]
    have h : signedFact k * (Int.ofNat (k + 1) * stirling n (k + 1)) =
        (Int.ofNat (k + 1) * signedFact k) * stirling n (k + 1) := by ac_rfl
    rw [h, Int.neg_mul, Int.neg_mul]
    omega

-- The triangular support property, needed to remove the terminal term.
theorem stirling_above (n k : Nat) (h : n < k) : stirling n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [stirling, ih (k + 1) (by omega), ih k (by omega)]
      simp

-- The weight of an edge-state with j connected components in (1).
theorem connected_state_weight (n : Nat) :
    subtotal (n + 1) (n + 1) = if n = 0 then 1 else 0 := by
  rw [stirling_telescope, stirling_above n (n + 1) (by omega)]
  simp
  cases n <;> rfl

def fac : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fac n

-- Pascal recursion on the two summands of the upper index: binom(a+b,a).
def binomSum : Nat → Nat → Nat
  | 0, _ => 1
  | _ + 1, 0 => 1
  | a + 1, b + 1 => binomSum a (b + 1) + binomSum (a + 1) b
termination_by a b => a + b

-- The exact factorial normalization in matching pole coefficient (9).
theorem matching_factorial (a b : Nat) :
    fac a * fac b * binomSum a b = fac (a + b) := by
  induction a generalizing b with
  | zero => simp [fac, binomSum]
  | succ a iha =>
    induction b with
    | zero => simp [fac, binomSum]
    | succ b ihb =>
      rw [binomSum, Nat.mul_add]
      have h1 : fac (a + 1) * fac (b + 1) * binomSum a (b + 1) =
          (a + 1) * fac (a + (b + 1)) := by
        rw [← iha (b + 1), fac]
        ac_rfl
      have h2 : fac (a + 1) * fac (b + 1) * binomSum (a + 1) b =
          (b + 1) * fac (a + 1 + b) := by
        rw [← ihb, show fac (b + 1) = (b + 1) * fac b from rfl]
        ac_rfl
      rw [h1, h2]
      have h3 : a + 1 + b = a + (b + 1) := by omega
      have h4 : a + 1 + (b + 1) = (a + (b + 1)) + 1 := by omega
      rw [h3, h4, fac, ← Nat.add_mul]
      have h5 : a + 1 + (b + 1) = a + (b + 1) + 1 := by omega
      rw [h5]

-- Parity of the sign (-1)^(n-1+r-1+M) in (9), n=M+2r.
theorem matching_sign_parity (M r : Nat) (hr : 0 < r) :
    (M + 2*r - 1 + (r - 1) + M) % 2 = r % 2 := by omega

-- Sign in (2), after extracting the all-edges factor (n>=1,m>=n-1).
theorem corank_sign_parity (n m : Nat) (hn : 0 < n) (hm : n - 1 ≤ m) :
    (m + n - 1) % 2 = (m - (n - 1)) % 2 := by omega

-- Exact cross-multiplied arithmetic for the general |u| <= 11/25
-- Rouché disk of radius 19/10 (tail after the linear polynomial).
theorem general_rouche_ratio : (11 : Nat)^3 * 19 < 25^3 * 10 * 4 := by decide

theorem general_rouche_gap :
    let bN := (11 : Nat)*19^2
    let bD := (25 : Nat)*10^2*2
    let cN := (11 : Nat)^3*19^3
    let cD := (25 : Nat)^3*10^3*6
    let hN := (11 : Nat)^3*19
    let hD := (25 : Nat)^3*10*4
    10*(bN*cD*(hD-hN)+cN*hD*bD) < 9*bD*cD*(hD-hN) := by decide

-- At p=1/2, sin(|y|/4)<=2/5 gives c>=229/250 and |u|<=11/15.
theorem half_c_bound : (229 : Nat)^2*25 < 21*250^2 := by decide

theorem half_u_bound : (4 : Nat)*4*21*15^2 < 11^2*25^2 := by decide

-- sqrt(2)<10/7. The quadratic factors have perpendicular directions.
theorem sqrt_two_bound : (2 : Nat)*7^2 < 10^2 := by decide

-- On |z|=8/5, B<=16/25 and A>=916/625.
-- 1+B^2-(10/7)B >= 2167/4375 > (7/10)^2.
theorem half_quadratic_bound : (2167 : Nat)*100 > 49*4375 := by decide

theorem half_A_bound : (916 : Nat)*7 > 10*625 := by decide

theorem half_B_bound : (16 : Nat)*7 < 5*25 := by decide

-- Lower bound for |1+z+uz^2/2| is (916/625-1)*7/10 = 2037/6250.
-- The tail geometric bound is (11/15)^3*(8/5)^3/6 / (1-(11/15)^3*(8/5)/4).
theorem half_rouche_ratio : (11 : Nat)^3*8 < 15^3*5*4 := by decide

theorem half_rouche_gap :
    let cN := (11 : Nat)^3*8^3
    let cD := (15 : Nat)^3*5^3*6
    let hN := (11 : Nat)^3*8
    let hD := (15 : Nat)^3*5*4
    6250*cN*hD < 2037*cD*(hD-hN) := by decide

theorem half_second_case : (2037 : Nat)*25 < 9*6250 := by decide

#print axioms stirling_telescope
#print axioms connected_state_weight
#print axioms matching_factorial
#print axioms matching_sign_parity
#print axioms corank_sign_parity
#print axioms general_rouche_ratio
#print axioms general_rouche_gap
#print axioms half_c_bound
#print axioms half_u_bound
#print axioms sqrt_two_bound
#print axioms half_quadratic_bound
#print axioms half_A_bound
#print axioms half_B_bound
#print axioms half_rouche_ratio
#print axioms half_rouche_gap
#print axioms half_second_case
end ReliabilityCoefficients68
