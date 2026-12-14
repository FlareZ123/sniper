import Std

namespace RepeatMask54

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem merge_extras (a b : Nat) : fac (a+1)*fac (b+1) ≤ fac (a+b+1) := by
  induction b with
  | zero => simp [fac]
  | succ b ih =>
    rw [show a+(b+1)+1 = (a+b+1)+1 by omega, fac]
    rw [show b+1+1 = (b+1)+1 by rfl, fac]
    calc
      fac (a+1) * ((b+1+1)*fac (b+1)) = (b+1+1)*(fac (a+1)*fac (b+1)) := by ac_rfl
      _ ≤ (a+b+1+1)*fac (a+b+1) := Nat.mul_le_mul (by omega) ih

def multiplicityFactorial : List Nat → Nat
  | [] => 1
  | a::as => fac (a+1)*multiplicityFactorial as

theorem multiplicity_bound (extras : List Nat) :
    multiplicityFactorial extras ≤ fac (extras.sum+1) := by
  induction extras with
  | nil => decide
  | cons a as ih =>
    simp only [multiplicityFactorial, List.sum_cons]
    exact Nat.le_trans (Nat.mul_le_mul_left _ ih) (merge_extras a as.sum)

theorem succ_le_pow (a : Nat) : a+1 ≤ 2^a := by
  induction a with
  | zero => decide
  | succ a ih =>
    rw [Nat.pow_succ]
    calc
      a+1+1 ≤ (a+1)*2 := by omega
      _ ≤ 2^a*2 := Nat.mul_le_mul_right _ ih

def occurrenceProduct : List Nat → Nat
  | [] => 1
  | a::as => (a+1)*occurrenceProduct as

theorem occurrence_bound (extras : List Nat) :
    occurrenceProduct extras ≤ 2^extras.sum := by
  induction extras with
  | nil => decide
  | cons a as ih =>
    simp only [occurrenceProduct, List.sum_cons, Nat.pow_add]
    exact Nat.mul_le_mul (succ_le_pow a) ih

-- The exact rational mask peak: f(v+1) <= f(v) iff s <= (L+1)*v.
theorem peak_equiv (s L v : Nat) :
    L+1+s ≤ (L+1)*(v+1) ↔ s ≤ (L+1)*v := by
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem peak_persists (s L v : Nat) (h : s ≤ (L+1)*v) :
    s ≤ (L+2)*(v+1) :=
  Nat.le_trans h (Nat.mul_le_mul (by omega) (by omega))

-- A one-unit transfer from the higher chain to a lower chain cannot increase
-- the product of factorials. Balancing all chains gives the unconstrained
-- divisor, and the same exchange works when upper capacities are present.
theorem smooth (a b : Nat) (h : a+1 ≤ b) :
    fac (a+1)*fac (b-1) ≤ fac a*fac b := by
  cases b with
  | zero => omega
  | succ b =>
    simp only [Nat.succ_sub_one, fac]
    calc
      ((a+1)*fac a)*fac b = (a+1)*(fac a*fac b) := by ac_rfl
      _ ≤ (b+1)*(fac a*fac b) := Nat.mul_le_mul_right _ (by omega)
      _ = fac a*((b+1)*fac b) := by ac_rfl

-- Counting root and positive-positive adjacency leaves this many nonroot units.
theorem nonroot_units (t B A x z : Nat)
    (hx : A ≤ x+B) (ht : B+x ≤ t) (hz : t-B-x ≤ z) :
    z+A-t ≤ z-(t-B-x) := by omega

-- Explicit r0=15 for B=5. The recurrence for beta uses integer coefficients.
def beta5Iter : Nat → Nat × Nat × Nat × Nat × Nat → Nat × Nat × Nat × Nat × Nat
  | 0, v => v
  | n+1, (a,b,c,d,e) => beta5Iter n
      (a+1, b+2*a+2, c+3*b+6*a+2, d+4*c+12*b+8*a+4, e+5*d+20*c+20*b+20*a+4)

def beta5 (s : Nat) : Nat := (beta5Iter s (0,0,0,0,0)).2.2.2.2

theorem beta5_value : beta5 30 = 32256240 := by decide

theorem r0_five : (16*17*18*19*20)*(beta5 30) ≤ fac 5 * fac 15 := by decide

#print axioms merge_extras
#print axioms multiplicity_bound
#print axioms occurrence_bound
#print axioms peak_equiv
#print axioms peak_persists
#print axioms smooth
#print axioms nonroot_units
#print axioms beta5_value
#print axioms r0_five
end RepeatMask54
