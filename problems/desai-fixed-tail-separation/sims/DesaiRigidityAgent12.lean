import Std

/-! Exact rational arithmetic for the endpoint-beta moment cancellation.
No claim of formalization of Watson asymptotics, analytic continuation,
integer power-series rigidity, or the combinatorial asymptotic estimates. -/
namespace DesaiRigidityAgent12
set_option maxHeartbeats 2000000

def fac : Nat → Rat
  | 0 => 1
  | t+1 => ((t:Rat)+1)*fac t

theorem fac_pos (t : Nat) : 0 < fac t := by
  induction t with
  | zero => decide
  | succ t ih => exact Rat.mul_pos (by grind) ih

def beta (a b : Nat) : Rat := fac a * fac b / fac (a+b+1)

theorem beta_both (a b : Nat) :
    (((a:Rat)+(b:Rat)+2)*((a:Rat)+(b:Rat)+3))*beta (a+1) (b+1) =
      ((a:Rat)+1)*((b:Rat)+1)*beta a b := by
  unfold beta
  rw [show (a+1)+(b+1)+1=(a+b+1)+2 by omega]
  rw [show fac (a+1)=((a:Rat)+1)*fac a from rfl,
      show fac (b+1)=((b:Rat)+1)*fac b from rfl,
      show fac ((a+b+1)+2)=((((a+b+1)+1:Nat):Rat)+1)*fac ((a+b+1)+1) from rfl,
      show fac ((a+b+1)+1)=(((a+b+1:Nat):Rat)+1)*fac (a+b+1) from rfl]
  have he1 : (((a+b+1:Nat):Rat)+1)=(a:Rat)+(b:Rat)+2 := by grind
  have he2 : ((((a+b+1)+1:Nat):Rat)+1)=(a:Rat)+(b:Rat)+3 := by grind
  rw [he1,he2]
  have h1 := Rat.ne_of_gt (fac_pos (a+b+1))
  have h2 : (a:Rat)+(b:Rat)+2 ≠ 0 := by grind
  have h3 : (a:Rat)+(b:Rat)+3 ≠ 0 := by grind
  grind [Rat.div_def]

-- Adjacent exponents at fixed total: b+1 decreases to b.
theorem beta_adjacent (a b : Nat) :
    ((b:Rat)+1)*beta (a+1) b = ((a:Rat)+1)*beta a (b+1) := by
  unfold beta
  rw [show (a+1)+b+1=a+(b+1)+1 by omega]
  rw [show fac (a+1)=((a:Rat)+1)*fac a from rfl,
      show fac (b+1)=((b:Rat)+1)*fac b from rfl]
  grind [Rat.div_def]

def ratio (m h : Rat) : Rat := 4*(h+1)*(m-h+1)/((m+2)*(m+3))

theorem ratio_step (m h : Rat) :
    ratio m (h+1)-ratio m h = 4*(m-2*h-1)/((m+2)*(m+3)) := by
  unfold ratio
  grind [Rat.div_def]

theorem beta_ratio (a b : Nat) :
    4*beta (a+1) (b+1) = ratio ((a:Rat)+(b:Rat)) (a:Rat)*beta a b := by
  have h := beta_both a b
  unfold ratio
  have h1 : (a:Rat)+(b:Rat)+2 ≠ 0 := by grind
  have h2 : (a:Rat)+(b:Rat)+3 ≠ 0 := by grind
  grind [Rat.div_def]

-- The two factorial-integral columns are always independent after scaling.
theorem factorial_matrix (x r A : Rat) :
    x*(x*(r+1)*(r+2)*A*A) - (x*(r+1)*A)*(x*(r+1)*A)
      = x*x*(r+1)*A*A := by grind

-- The selected linear combination cancels the second exponent exactly.
theorem kill_neighbor (a b u0 u1 v0 v1 r : Rat) (h : v1=r*v0) :
    (a*u1+b*v1)-r*(a*u0+b*v0) = a*(u1-r*u0) := by grind

#print axioms beta_both
#print axioms beta_adjacent
#print axioms ratio_step
#print axioms beta_ratio
#print axioms factorial_matrix
#print axioms kill_neighbor
end DesaiRigidityAgent12
