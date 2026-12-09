import Std

def qb (a k : Int) := 1+a*(a-1)*k
def qd (a k : Int) := k*(a*k-1)
def target (a k : Int) := 1+(a-1)*qd a k*(1+(a-1)*(k-1))
def quad (a k z : Int) := 1+(a-1)*z+(k-1)*z*(z-1)

theorem quad_factor (a k : Int) : quad a k (qb a k) = a*target a k := by
  simp [quad,qb,qd,target]
  grind

theorem terminal_factor (a k c : Int) :
  quad a k (qb a k)+c*qb a k*(qb a k-1)*(qb a k-a) =
  a*(1+(a-1)*qd a k*(1+(a-1)*(k-1+c*qb a k))) := by
  simp [quad,qb,qd]
  grind

theorem target_shift (a k : Int) :
    target a k-1-(a-1)*qd a k = (a-1)^2*qd a k*(k-1) := by
  simp [target]; grind

theorem target_mod_b (a k : Int) : qb a k ∣ a*target a k-1 := by
  refine ⟨(a-1)+(k-1)*(qb a k-1),?_⟩
  rw [← quad_factor]
  simp [quad]
  grind

theorem b_adjacent (a k : Int) : qb a k-(a-1)*(a*k-1)=a := by
  simp [qb]; grind

theorem b_mod_k (a k : Int) : qb a k-1=k*(a*(a-1)) := by
  simp [qb]; grind

theorem b_mod_q (a k : Int) : qb a k-1=(a-1)*(a*k) := by
  simp [qb]; grind

theorem lift_linear (D Q u : Int) (h : Q ∣ D) (n : Nat) :
    Q*D ∣ (1+D*u)^n-(1+D*u*(n:Int)) := by
  obtain ⟨v,hv⟩ := h
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨w,hw⟩ := ih
    refine ⟨w*(1+D*u)+v*u^2*(n:Int),?_⟩
    rw [Int.pow_succ]
    push_cast
    grind

#print axioms quad_factor
#print axioms terminal_factor
#print axioms target_shift
#print axioms target_mod_b
#print axioms b_adjacent
#print axioms b_mod_k
#print axioms b_mod_q
#print axioms lift_linear
