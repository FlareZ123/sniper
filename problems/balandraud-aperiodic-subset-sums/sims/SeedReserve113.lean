import Std

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

namespace SeedReserve113

def F (m : Nat) : Nat := 1 + (m+1)^2/4

theorem literal_threshold (m n : Nat) : F m ≤ n ↔ m*(m+2)+4 ≤ 4*n := by
  have hsq : (m+1)^2 = m*(m+2)+1 := by grind
  have hr : (m*(m+2))%4 = 0 ∨ (m*(m+2))%4 = 3 := by
    have hc : m%4=0 ∨ m%4=1 ∨ m%4=2 ∨ m%4=3 := by omega
    rw [Nat.mul_mod, Nat.add_mod]
    rcases hc with h|h|h|h <;> simp [h]
  rw [F, hsq]
  omega

/-- Rounding-safe deletion loss in the literal conjecture's threshold. -/
theorem deletion_loss (t d : Nat) :
    4*(F (t+d)-F t) ≤ d*(2*t+d+2)+4 := by
  have h : (t+d+1)^2 = (t+1)^2+d*(2*t+d+2) := by grind
  unfold F
  omega

/-- Unreduced positive rational arithmetic for small kernel-checked constants.
All divisions have positive denominators and all subtractions below have
nonnegative rational results. No native arithmetic oracle is used. -/
structure Q where
  num : Nat
  den : Nat

instance (n : Nat) : OfNat Q n := ⟨⟨n,1⟩⟩
instance : Add Q := ⟨fun a b => ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.num*b.num,a.den*b.den⟩⟩
instance : Div Q := ⟨fun a b => ⟨a.num*b.den,a.den*b.num⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩⟩
instance : Pow Q Nat := ⟨fun a n => ⟨a.num^n,a.den^n⟩⟩
instance : LT Q := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
def Q.eqv (a b : Q) : Prop := a.num*b.den = b.num*a.den
instance (a b : Q) : Decidable (Q.eqv a b) := inferInstanceAs (Decidable (a.num*b.den = b.num*a.den))

/-- Conservative inverse-square-root bounds; all constants below are exact. -/
def s17 : Q := 4123/1000
def s23 : Q := 4795/1000

def loss (delta X : Q) : Q := delta-delta^2/4+delta/(2*X)+1/X^2

def loGain : Q := 1/2-1/17
def lineGain : Q := 1/2-1/34

theorem root_bounds : s17^2 < 17 ∧ 4 < s17 ∧ s23^2 < 23 := by decide

/-- Sufficient uniform normalized deletion budgets and their exact margins.
    Rows follow the manuscript: high-order small quotient, high-order line,
    D=5, D=6 balanced, D>=7, cyclic D=4, and cyclic D=3. -/
theorem budget_bounds :
    2/s17+1/(17*s17) < (1/2 : Q) ∧
    2/17+1/s17 < (3/8 : Q) ∧
    2/s17+2/(17*s17)+2/(17^2)+1/(17^2*s17) < (21/40 : Q) ∧
    2/s17+1/(17*s17)+2/(17^2*s17) < (251/500 : Q) ∧
    2/s17+19/(17^3) < (1/2 : Q) ∧
    9/20+2/(17*s17)+1/(17^3) < (12/25 : Q) ∧
    2/s17+2/(17^2) < (1/2 : Q) ∧
    2/s17+2/(17*s17)+1/(17^2) < (13/25 : Q) ∧
    1/3+2/17+1/(17^2) < (23/50 : Q) ∧
    3/(2*s17)+1/17 < (43/100 : Q) ∧
    2/s17+1/17 < (11/20 : Q) ∧
    2/s23+2/23 < (51/100 : Q) ∧
    (2+1/34)/s17 < (99/200 : Q) ∧
    (9/4+1/34)/s17 < (111/200 : Q) ∧
    (5/2+1/34)/s17 < (31/50 : Q) := by decide

theorem loss_margins :
    loss (1/2) 1000 < loGain ∧
    loss (3/8) 1000 < loGain ∧
    loss (21/40) 1000 < lineGain ∧
    loss (251/500) 1000 < loGain ∧
    loss (12/25) 1000 < loGain ∧
    loss (13/25) 289 < lineGain ∧
    loss (23/50) 289 < loGain ∧
    loss (43/100) 289 < loGain ∧
    loss (11/20) 289 < (9/16-1/17 : Q) ∧
    loss (51/100) 70 < lineGain ∧
    loss (99/200) 70 < loGain ∧
    loss (111/200) 70 < (9/16-1/17 : Q) ∧
    loss (31/50) 70 < (49/64-1/17 : Q) := by decide

/-- Large-half saturation and reserve supply inequalities. -/
theorem reserve_constants :
    1-2/s17-2/70 > 1/s17 ∧
    1-2/17-1/s17 > 2/s17 ∧
    7/5-2/s17-1/(17*s17) > (21/40 : Q) ∧
    7/5-2/s17-6/(17*s17) > (0 : Q) ∧
    5/(17*s17) < (9/20 : Q) ∧
    2*17 > 6 ∧
    7/5-2/s17-1/17 > (2/3+2/289 : Q) ∧
    7/5-2/s17-1/17 > 2/s17+1/289 ∧
    7/5*s17-3 > (2 : Q) ∧
    7/5*s17-5 > (1/2 : Q) ∧
    (17 : Q)^2 > 15*(17+1) ∧
    17*(9/20 : Q)^2/4+9/40 > 1 ∧
    9/20-2/17 > (1/17 : Q) ∧
    Q.eqv ((4 : Q)^2+9/4) ((9/2)*4+1/4) := by decide

/-- Exact D=3, h=p scalar check for the two primes where the coarse
    square-root estimate is replaced by the actual integer a and F(a). -/
def lineRow (p m a : Nat) : Bool :=
  if m*m < 4*p^3 ∧ p^3+1 < 2*F m ∧ 0 < a ∧ F a < p then
    decide (a+2*p-1 < m ∧
      F m ≤ F (m-(a+2*p-1)) + p^2*(max (F a) ((p+1)/2)-1))
  else true

def allLineRows (p : Nat) : Bool :=
  (List.range (2*p^2)).all fun m =>
    (List.range (2*p)).all fun a => lineRow p m a

theorem line17 : allLineRows 17 = true := by decide

theorem line19 : allLineRows 19 = true := by decide

theorem line17_each (m a : Nat) (hm : m < 2*17^2) (ha : a < 2*17) :
    lineRow 17 m a = true := by
  have hh := List.all_eq_true.mp line17 m (List.mem_range.mpr hm)
  exact List.all_eq_true.mp hh a (List.mem_range.mpr ha)

theorem line19_each (m a : Nat) (hm : m < 2*19^2) (ha : a < 2*19) :
    lineRow 19 m a = true := by
  have hh := List.all_eq_true.mp line19 m (List.mem_range.mpr hm)
  exact List.all_eq_true.mp hh a (List.mem_range.mpr ha)

end SeedReserve113

#print axioms SeedReserve113.literal_threshold
#print axioms SeedReserve113.deletion_loss
#print axioms SeedReserve113.root_bounds
#print axioms SeedReserve113.budget_bounds
#print axioms SeedReserve113.loss_margins
#print axioms SeedReserve113.reserve_constants
#print axioms SeedReserve113.line17
#print axioms SeedReserve113.line19
#print axioms SeedReserve113.line17_each
#print axioms SeedReserve113.line19_each
