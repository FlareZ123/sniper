import Std
namespace MaximalMatchingPeaks24

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem fact_four (n : Nat) :
    (n+4)*(n+3)*(n+2)*(n+1) ≤ fact (n+4) := by
  have h : 1 ≤ fact n := fact_pos n
  calc
    (n+4)*(n+3)*(n+2)*(n+1) = ((n+4)*(n+3)*(n+2)*(n+1))*1 := by simp
    _ ≤ ((n+4)*(n+3)*(n+2)*(n+1))*fact n := Nat.mul_le_mul_left _ h
    _ = fact (n+4) := by simp [fact, Nat.mul_assoc]

-- If b=2d+1+d*L, the left adjacent coefficient ratio is d exactly.
def L (d : Nat) : Nat := (2*d+2)*(2*d+3)*(2*d+4)
def bval (d : Nat) : Nat := 2*d+1+d*L d

theorem left_ratio (d : Nat) : bval d - (2*d+1) = d*L d := by
  simp [bval]

-- The right-ratio numerator already exceeds d times its denominator
-- using just the all-A-covered contribution. No asymptotics needed.
theorem right_ratio_lower (d : Nat) (hd : 1 ≤ d) :
    d*(bval d-2*d) < (2*d+1)*fact (2*d+2)*4^d := by
  let K := (d*d)*((2*d+2)*(2*d+1)*(2*d+1))
  have hdf : d ≤ d*d := by
    simpa using Nat.mul_le_mul_left d hd
  have hK : d ≤ K := by
    have hp : 0 < (2*d+2)*(2*d+1)*(2*d+1) := Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)
    exact Nat.le_trans hdf (Nat.le_mul_of_pos_right _ hp)
  have h1 : 2*d+3 ≤ 2*(2*d+1) := by omega
  have h2 : 2*d+4 ≤ 2*(2*d+1) := by omega
  have hprod : d*d*L d ≤ 4*K := by
    unfold L K
    calc
      d*d*((2*d+2)*(2*d+3)*(2*d+4)) ≤
          d*d*((2*d+2)*(2*(2*d+1))*(2*(2*d+1))) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul (Nat.mul_le_mul_left _ h1) h2)
      _ = 4*(d*d*((2*d+2)*(2*d+1)*(2*d+1))) := by
        rw [show (4:Nat)=2*2 by decide]
        ac_rfl
  have hbd : bval d-2*d = 1+d*L d := by
    unfold bval
    omega
  have hden : d*(bval d-2*d) ≤ 5*K := by
    rw [hbd, Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc]
    omega
  have hf : (2*d+2)*(2*d+1)*(2*d)*(2*d-1) ≤ fact (2*d+2) := by
    have h := fact_four (2*d-2)
    rwa [show 2*d-2+4=2*d+2 by omega,
         show 2*d-2+3=2*d+1 by omega,
         show 2*d-2+2=2*d by omega,
         show 2*d-2+1=2*d-1 by omega] at h
  have hpair2 : 2*(d*d) ≤ (2*d)*(2*d-1) := by
    have h := Nat.mul_le_mul_left (2*d) (show d ≤ 2*d-1 by omega)
    simpa [Nat.mul_assoc] using h
  have hpow : 4 ≤ 4^d := by
    simpa using Nat.pow_le_pow_right (show 4>0 by decide) hd
  have hnum : 8*K ≤ (2*d+1)*fact (2*d+2)*4^d := by
    unfold K
    calc
      8*(d*d*((2*d+2)*(2*d+1)*(2*d+1))) =
          (2*d+1)*((2*d+2)*(2*d+1)*(2*(d*d)))*4 := by
        rw [show (8:Nat)=2*4 by decide]
        ac_rfl
      _ ≤ (2*d+1)*((2*d+2)*(2*d+1)*((2*d)*(2*d-1)))*4^d :=
        Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hpair2)) hpow
      _ = (2*d+1)*((2*d+2)*(2*d+1)*(2*d)*(2*d-1))*4^d := by
        simp [Nat.mul_assoc]
      _ ≤ (2*d+1)*fact (2*d+2)*4^d :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hf)
  omega

-- A dominant leaf-choice multiplier preserves every strict integer comparison.
theorem perturbation_preserves {p q r s M : Nat}
    (hpq : q < p) (hM : s < M) : M*q+s < M*p+r := by
  have h : M*(q+1) ≤ M*p := Nat.mul_le_mul_left M (by omega)
  rw [Nat.mul_add, Nat.mul_one] at h
  omega

-- Strict comparisons with a prescribed integer ratio survive a dominant
-- common multiplier and any nonnegative error with smaller scaled size.
theorem ratio_perturbation {p q r s M R : Nat}
    (hpq : R*q < p) (hM : R*s < M) : R*(M*q+s) < M*p+r := by
  have h : M*(R*q+1) ≤ M*p := Nat.mul_le_mul_left M (by omega)
  rw [Nat.mul_add, Nat.mul_one] at h
  rw [Nat.mul_add, ← Nat.mul_assoc R M q, Nat.mul_comm R M, Nat.mul_assoc M R q]
  omega

-- An independent arithmetic certificate for finitely many separated peaks.
def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k)/(k+1)

def scaled (b d j : Nat) : Nat :=
  choose b (d+j) * (1 + if 1 ≤ j ∧ j ≤ d then fact (2*j)*choose (d+j) (2*j)*4^j else 0)

def conv (f g : Nat → Nat) (s : Nat) : Nat :=
  (List.range (s+1)).foldl (fun acc i => acc+choose (2*s) (2*i)*f i*g (s-i)) 0

def D2 : Nat → Nat := conv (scaled 5996 3) (scaled 5996 3)
def D3 : Nat → Nat := conv (conv (scaled 17044 4) (scaled 17044 4)) (scaled 17044 4)

def greater (f : Nat → Nat) (i j : Nat) : Bool :=
  decide (f i*fact (2*j) > f j*fact (2*i))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem three_peaks :
    greater D2 6 7 = true ∧ greater D2 13 7 = true ∧
    greater D2 13 18 = true ∧ greater D2 20 18 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem four_peaks :
    greater D3 12 13 = true ∧ greater D3 23 13 = true ∧
    greater D3 23 28 = true ∧ greater D3 34 28 = true ∧
    greater D3 34 42 = true ∧ greater D3 44 42 = true := by decide

#print axioms fact_pos
#print axioms fact_four
#print axioms left_ratio
#print axioms right_ratio_lower
#print axioms perturbation_preserves
#print axioms ratio_perturbation
#print axioms three_peaks
#print axioms four_peaks
end MaximalMatchingPeaks24
