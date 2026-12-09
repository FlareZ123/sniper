import Std

namespace FractalCap110

def sumPow2 : Nat → Nat
  | 0 => 0
  | n+1 => sumPow2 n + 2^n

theorem sumPow2_closed (n : Nat) : sumPow2 n + 1 = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumPow2, Nat.pow_succ]
    omega

theorem outerGapHead (n a : Nat) : a + a * sumPow2 n = a * 2^n := by
  have h := sumPow2_closed n
  calc
    a + a * sumPow2 n = a * (sumPow2 n + 1) := by simp [Nat.mul_add, Nat.add_comm]
    _ = a * 2^n := by rw [h]

def lowerEnd : Rat := 1/4
def upperEnd : Rat := 3/4
def psi1 (x : Rat) : Rat := (2-x)/5
def psi3 (x : Rat) : Rat := (4-x)/5

theorem lowerEnd_correct : lowerEnd = psi1 upperEnd := by decide +kernel
theorem upperEnd_correct : upperEnd = psi3 lowerEnd := by decide +kernel
theorem centralGap : psi3 upperEnd - psi1 lowerEnd = (3/10 : Rat) := by decide +kernel

def pAllowed : Rat := 2/5
def qEscape : Rat := 1-pAllowed
def powerSlope : Rat := 1-2*(1/5)^2
def threshold : Rat := qEscape/powerSlope

theorem escapeWeight : qEscape = (3/5 : Rat) := by decide +kernel
theorem powerSlope_correct : powerSlope = (23/25 : Rat) := by decide +kernel
theorem threshold_correct : threshold = (15/23 : Rat) := by decide +kernel

theorem tailPrefactor : (3/10 : Rat)/(1-2/5)*(2/5) = 1/5 := by decide +kernel
theorem periodicEndpoints : (1 : Rat)+1/3 = 1/2+(1/3)*(5/2) := by decide +kernel

#print axioms sumPow2_closed
#print axioms outerGapHead
#print axioms lowerEnd_correct
#print axioms upperEnd_correct
#print axioms centralGap
#print axioms escapeWeight
#print axioms powerSlope_correct
#print axioms threshold_correct
#print axioms tailPrefactor
#print axioms periodicEndpoints
end FractalCap110
