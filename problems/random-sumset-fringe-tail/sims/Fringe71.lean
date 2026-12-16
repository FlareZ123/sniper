import Std

namespace Fringe71

-- The exact deterministic shift of a sumset, for arbitrary predicates on Nat.
def Shift (j : Nat) (A : Nat → Prop) (x : Nat) : Prop :=
  ∃ t, A t ∧ x = j + t

def Sumset (A : Nat → Prop) (x : Nat) : Prop :=
  ∃ a b, A a ∧ A b ∧ a + b = x

theorem shift_sumset (A : Nat → Prop) (j x : Nat) :
    Sumset (Shift j A) x ↔ Shift (2*j) (Sumset A) x := by
  constructor
  · rintro ⟨a,b,⟨a',ha,heqa⟩,⟨b',hb,heqb⟩,hab⟩
    exact ⟨a'+b', ⟨a',b',ha,hb,rfl⟩, by omega⟩
  · rintro ⟨t,⟨a,b,ha,hb,hab⟩,ht⟩
    exact ⟨j+a,j+b,⟨a,ha,rfl⟩,⟨b,hb,rfl⟩,by omega⟩

-- If zero is occupied, every missing sum is a missing site.
theorem anchored_absent {A : Nat → Prop} (h0 : A 0) {x : Nat}
    (hm : ¬ Sumset A x) : ¬ A x := by
  intro hx
  exact hm ⟨0,x,h0,hx,Nat.zero_add x⟩

-- The exact deterministic stopping-count decomposition used in the renewal.
def AnchorShift (L : Nat) (C : Nat → Prop) (x : Nat) : Prop :=
  x = 0 ∨ Shift L C x

theorem anchor_shift_sumset (C : Nat → Prop) (L x : Nat) :
    Sumset (AnchorShift L C) x ↔
    x = 0 ∨ Shift L C x ∨ Shift (2*L) (Sumset C) x := by
  constructor
  · rintro ⟨a,b,ha,hb,hab⟩
    rcases ha with ha | ha
    · rcases hb with hb | hb
      · left; omega
      · right; left
        rcases hb with ⟨z,hz,hb⟩
        exact ⟨z,hz,by omega⟩
    · rcases hb with hb | hb
      · right; left
        rcases ha with ⟨z,hz,ha⟩
        exact ⟨z,hz,by omega⟩
      · right; right
        exact (shift_sumset C L x).mp ⟨a,b,ha,hb,hab⟩
  · rintro (h | h | h)
    · exact ⟨0,0,Or.inl rfl,Or.inl rfl,by omega⟩
    · exact ⟨0,x,Or.inl rfl,Or.inr h,Nat.zero_add x⟩
    · rcases (shift_sumset C L x).mpr h with ⟨a,b,ha,hb,hab⟩
      exact ⟨a,b,Or.inr ha,Or.inr hb,hab⟩

theorem rat_pow_add (q : Rat) (a b : Nat) : q^(a+b) = q^a * q^b := by
  induction b with
  | zero => simp [Rat.pow_zero, Rat.mul_one]
  | succ b ih => rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

-- The geometric-product law on the whole finite diagonal, no truncation.
theorem geometric_pair (p q : Rat) (s j : Nat) (hj : j ≤ s) :
    (p*q^j)*(p*q^(s-j)) = p*p*q^s := by
  have h : j+(s-j)=s := by omega
  have hp : q^j * q^(s-j) = q^s := by
    calc
      q^j * q^(s-j) = q^(j+(s-j)) := (rat_pow_add q j (s-j)).symm
      _ = q^s := by rw [h]
  calc
    (p*q^j)*(p*q^(s-j)) = (p*p)*(q^j*q^(s-j)) := by grind
    _ = p*p*q^s := by rw [hp]

-- Twice the sum over all possible splits of a fixed total is the
-- product of the total and the number of splits.
theorem sum_twice_range (n : Nat) :
    2 * (List.range (n+1)).sum = n * (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [List.range_succ, List.sum_append]
    simp only [List.sum_cons, List.sum_nil, Nat.add_zero]
    rw [Nat.mul_add, ih]
    grind

-- Finite truncated mass and twice-index moment: each actual diagonal
-- consists of s+1 terms.  These formulas hold for all rational p,q.
def diagMass (p q : Rat) (s : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => diagMass p q s n + (p*q^n)*(p*q^(s-n))

def diagMoment (p q : Rat) (s : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => diagMoment p q s n + (2*(n : Rat))*((p*q^n)*(p*q^(s-n)))

theorem diagonal_mass (p q : Rat) (s n : Nat) (hn : n ≤ s+1) :
    diagMass p q s n = (n : Rat)*(p*p*q^s) := by
  induction n with
  | zero => simp [diagMass, Rat.zero_mul]
  | succ n ih =>
    rw [diagMass, ih (by omega), geometric_pair p q s n (by omega)]
    rw [Rat.natCast_add]
    grind

theorem diagonal_moment (p q : Rat) (s n : Nat) (hn : n ≤ s+1) :
    diagMoment p q s n = (n : Rat)*((n : Rat)-1)*(p*p*q^s) := by
  induction n with
  | zero => simp [diagMoment, Rat.zero_mul]
  | succ n ih =>
    rw [diagMoment, ih (by omega), geometric_pair p q s n (by omega)]
    rw [Rat.natCast_add]
    grind

theorem complete_diagonal (p q : Rat) (s : Nat) :
    diagMoment p q s (s+1) = (s : Rat)*diagMass p q s (s+1) := by
  rw [diagonal_moment p q s (s+1) (by omega), diagonal_mass p q s (s+1) (by omega)]
  rw [Rat.natCast_add]
  grind

-- Renewal with increments 1 and 2, including its exact geometric
-- convergence identity. No division or nonzero assumption is needed.
def hit (a b : Rat) : Nat → Rat
  | 0 => 1
  | 1 => a
  | n+2 => a*hit a b (n+1) + b*hit a b n

theorem renewal_identity (a b : Rat) (hab : a+b=1) (n : Nat) :
    (1+b)*hit a b n = 1+b*(-b)^n := by
  match n with
  | 0 => simp [hit, Rat.pow_zero, Rat.mul_one]
  | 1 => simp [hit, Rat.pow_succ, Rat.pow_zero, Rat.one_mul]; grind
  | n+2 =>
    have h0 := renewal_identity a b hab n
    have h1 := renewal_identity a b hab (n+1)
    rw [hit, Rat.pow_succ, Rat.pow_succ]
    calc
      (1+b)*(a*hit a b (n+1)+b*hit a b n) =
          a*((1+b)*hit a b (n+1))+b*((1+b)*hit a b n) := by grind
      _ = a*(1+b*(-b)^(n+1))+b*(1+b*(-b)^n) := by rw [h0,h1]
      _ = 1+b*((-b)^n*(-b)*(-b)) := by rw [Rat.pow_succ]; grind

-- Algebra of the direct exponential-moment iteration.  Parameters
-- are represented by cross-multiplied identities, so these assertions
-- require no field-division or positivity axioms.
theorem tilt_invariance (p x a p' : Rat)
    (ha : a=p+x) (hp : a*p'=p) : (1-p')*a=x := by
  grind

theorem iterate_parameter (p p' x c : Rat) (n : Nat)
    (hp : p*(1-c*x^n)=1-x) (hstep : p'*(p+x)=p) :
    p'*(1-c*x^(n+1))=1-x := by
  rw [Rat.pow_succ]
  calc
    p'*(1-c*(x^n*x)) = p'*(p+x)*(1-c*x^n) := by grind
    _ = 1-x := by rw [hstep,hp]

theorem product_factor (p x c : Rat) (n : Nat)
    (hp : p*(1-c*x^n)=1-x) :
    (1-x*(p+x))*(1-c*x^n) = (1-x)*(1-(1+x)*c*x^n) := by
  grind

-- Critical inequality for the auxiliary density at the original pole.
-- Here a*a=p*a+1 and a*alpha=p encode the positive solution.
theorem auxiliary_density_identity (p a alpha : Rat)
    (ha : a*a=p*a+1) (hp : a*alpha=p) :
    a*a*((1-alpha)*a*(alpha+(1-alpha)*a))=p+1 := by
  grind

#print axioms shift_sumset
#print axioms anchored_absent
#print axioms anchor_shift_sumset
#print axioms geometric_pair
#print axioms sum_twice_range
#print axioms diagonal_mass
#print axioms diagonal_moment
#print axioms complete_diagonal
#print axioms renewal_identity
#print axioms tilt_invariance
#print axioms iterate_parameter
#print axioms product_factor
#print axioms auxiliary_density_identity
end Fringe71
