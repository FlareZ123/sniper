import Std
def block (x r : Nat) : Nat := 729*r - (380*x+312)
theorem blockInvariant (x r : Nat) (h : 7*r = 4*x+3) :
    7*block x r = 4*(64*x)+3 := by
  unfold block
  omega
def residual : Nat → Nat
  | 0 => 1
  | t+1 => block (64^t) (residual t)
theorem residualFormula (t : Nat) : 7*residual t = 4*64^t+3 := by
  induction t with
  | zero => decide
  | succ t ih =>
    simp only [residual, Nat.pow_succ]
    have h := blockInvariant (64^t) (residual t) ih
    omega
theorem digitFormula (t : Nat) : residual (t+1) = 64*residual t-27 := by
  have h := residualFormula t
  have h' := residualFormula (t+1)
  simp only [Nat.pow_succ] at h'
  omega
theorem digitFormula2 (t : Nat) : residual (t+1) = 64*(residual t-1)+37 := by
  have h := residualFormula t
  have h' := digitFormula t
  omega
theorem residualUpper (t : Nat) : residual t ≤ 64^t := by
  have h := residualFormula t
  have pos : 0 < 64^t := Nat.pow_pos (by decide)
  omega
theorem cubeGap (t : Nat) : 8^t < 9^t ∨ t=0 := by
  cases t with
  | zero => simp
  | succ t =>
    apply Or.inl
    exact Nat.pow_lt_pow_left (by decide) (by omega)
#print axioms blockInvariant
#print axioms residualFormula
#print axioms digitFormula2
#print axioms residualUpper
#print axioms cubeGap
