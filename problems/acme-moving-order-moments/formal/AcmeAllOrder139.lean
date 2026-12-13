import Lean

/- The algebraic core of the all-order finite saddle bound. -/
namespace AcmeAllOrder139

/-- The selected prefix crosses the weight threshold by at most K-1. -/
theorem weight_crossing (xs : List Nat) (L K : Nat)
    (hL : 0 < L) (hw : ∀ x ∈ xs, 0 < x ∧ x ≤ K)
    (hs : L ≤ xs.sum) :
    ∃ ys zs : List Nat, xs = ys ++ zs ∧ L ≤ ys.sum ∧ ys.sum < L + K := by
  induction xs generalizing L with
  | nil => simp at hs; omega
  | cons x xs ih =>
    have hx := hw x (by simp)
    by_cases h : L ≤ x
    · refine ⟨[x], xs, by simp, ?_, ?_⟩ <;> simp <;> omega
    · have hrest : ∀ y ∈ xs, 0 < y ∧ y ≤ K := by
        intro y hy
        exact hw y (by simp [hy])
      have hs' : L - x ≤ xs.sum := by simp at hs; omega
      have hp : 0 < L - x := by omega
      obtain ⟨ys, zs, h1, h2, h3⟩ := ih (L-x) hp hrest hs'
      refine ⟨x :: ys, zs, ?_, ?_, ?_⟩
      · simpa only [List.cons_append] using congrArg (List.cons x) h1
      · simp; omega
      · simp; omega

/-- Degree of a cumulant monomial equals its weight plus twice its multiplicity. -/
theorem degree_weight (xs : List Nat) :
    (xs.map (fun x => x+2)).sum = xs.sum + 2 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem degree_parity (xs : List Nat) :
    (xs.map (fun x => x+2)).sum % 2 = xs.sum % 2 := by
  rw [degree_weight]; omega

/-- The even Gaussian moments (standard variance), via their recurrence. -/
def df : Nat → Nat
  | 0 => 1
  | n+1 => (2*n+1) * df n

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem factorial_split (a b : Nat) : fac a * fac b ≤ fac (a+b) := by
  induction b with
  | zero => simp [fac]
  | succ b ih =>
    change fac a * ((b+1) * fac b) ≤ (a+b+1) * fac (a+b)
    calc
      fac a * ((b+1) * fac b) = (b+1) * (fac a * fac b) := by ac_rfl
      _ ≤ (a+b+1) * (fac a * fac b) := Nat.mul_le_mul_right _ (by omega)
      _ ≤ (a+b+1) * fac (a+b) := Nat.mul_le_mul_left _ ih

/-- Monomial integral coefficient (even J), with cumulant factorials. -/
def evenGaussianCoeff (ns : List (Nat × Nat)) : Rat :=
  let deg := (ns.map (fun (j,k) => j*k)).sum
  if deg % 2 = 1 then 0 else
    ((-1 : Rat) ^ (deg/2) * (df (deg/2) : Rat)) /
      (ns.foldl (fun acc (j,k) => acc * (fac j : Rat)^k * (fac k : Rat)) 1)

/-- Weight two = the first Edgeworth correction. -/
theorem E2a : evenGaussianCoeff [(4,1)] = 1/8 := by decide +kernel

theorem E2b : evenGaussianCoeff [(3,2)] = -5/24 := by decide +kernel

/-- Weight four = the second Edgeworth correction. -/
theorem E4a : evenGaussianCoeff [(6,1)] = -1/48 := by decide +kernel

theorem E4b : evenGaussianCoeff [(3,1),(5,1)] = 7/48 := by decide +kernel

theorem E4c : evenGaussianCoeff [(4,2)] = 35/384 := by decide +kernel

theorem E4d : evenGaussianCoeff [(3,2),(4,1)] = -35/64 := by decide +kernel

theorem E4e : evenGaussianCoeff [(3,4)] = 385/1152 := by decide +kernel

/-- Finite exact comparison underlying log-remainder majorant. -/
theorem log_constant (m : Nat) (hm : 1 ≤ m) :
    m + m + 1 ≤ 3*m := by omega

/-- The universal leading coefficient of the weight-four correction. -/
theorem weight_four_identity (a : Int) :
  -24*a*(a+1)*(a+2)*(a+3)+168*a^2*(a+1)*(a+2)+
  105*a^2*(a+1)^2-630*a^3*(a+1)+385*a^4 =
  a*(2*a-3)*(2*a^2-27*a+48) := by grind

/-- The weight-four sign polynomial is strictly decreasing on beta in [0,1]. -/
theorem sign_polynomial_difference (a b : Int) :
  (2*a^2-19*a+2)-(2*b^2-19*b+2) = (a-b)*(2*(a+b)-19) := by grind

theorem log_remainder_constant : (1/4 : Rat) + 1/6 + 3/2 < 2 := by decide +kernel

#print axioms weight_four_identity
#print axioms sign_polynomial_difference
#print axioms factorial_split
#print axioms log_remainder_constant
#print axioms weight_crossing
#print axioms degree_weight
#print axioms degree_parity
#print axioms E2a
#print axioms E2b
#print axioms E4a
#print axioms E4b
#print axioms E4c
#print axioms E4d
#print axioms E4e
#print axioms log_constant
end AcmeAllOrder139
