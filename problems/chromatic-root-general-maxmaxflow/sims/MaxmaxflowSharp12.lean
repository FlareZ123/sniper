import Std
namespace MaxmaxflowSharp12

/-- Pade-type power bound used instead of the loose geometric majorant.
    Denominator-cleared, with no numerical approximation. -/
theorem power_pade (n : Nat) (x : Rat) (hx : 0 ≤ x)
    (hsmall : (n : Rat)*x < 2) :
    (1+x)^n * (2-(n : Rat)*x) ≤ 2+(n : Rat)*x := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [Rat.natCast_add] at hsmall ⊢
    rw [Rat.pow_succ]
    let z := (n : Rat)*x
    have hz : 0 ≤ z := Rat.mul_nonneg Rat.natCast_nonneg hx
    have hz2 : z < 2 := by grind
    have hnext : 0 ≤ 2-z-x := by grind
    have hbase := ih (by grind)
    have hp : 0 ≤ (1+x)*(2-z-x) := Rat.mul_nonneg (by grind) hnext
    have hmul := Rat.mul_le_mul_of_nonneg_right hbase hp
    have hxz := Rat.mul_nonneg hx (Rat.mul_nonneg hx hz)
    have hx2 := Rat.mul_nonneg hx hx
    have hxzz := Rat.mul_nonneg hx (Rat.mul_nonneg hz hz)
    have hcmp : (1+x)*(2+z)*(2-z-x) ≤ (2+z+x)*(2-z) := by grind
    have hfinal : ((1+x)^n*(1+x)*(2-z-x))*(2-z) ≤ (2+z+x)*(2-z) := by grind
    have h := Rat.le_of_mul_le_mul_right hfinal (show 0 < 2-z by grind)
    grind

/-- Rational powers preserve the order of nonnegative bases. -/
theorem pow_mono_base {a b : Rat} (ha : 0 ≤ a) (hab : a ≤ b) (n : Nat) : a^n ≤ b^n := by
  have hb : 0 ≤ b := by grind
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih ha
    have h2 := Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg (n := n) hb)
    exact Rat.le_trans h1 h2

/-- Rational powers of bases at least one preserve the order of exponents. -/
theorem pow_mono_exp {a : Rat} (ha : 1 ≤ a) {m n : Nat} (hmn : m ≤ n) : a^m ≤ a^n := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    simp [hm]
  | succ n ih =>
    by_cases hm : m ≤ n
    · have hp : 0 ≤ a^n := Rat.pow_nonneg (by grind)
      have h := Rat.mul_le_mul_of_nonneg_left ha hp
      have h' := ih hm
      rw [Rat.pow_succ]
      grind
    · have h : m = n+1 := by omega
      simp [h]

/-- One step of the complete k-ary rooted-tree generating function.
    Condition is a rational certificate for the supersolution. -/
theorem tree_step (k : Nat) (z T : Rat) (hz : 0 ≤ z) (hT : 1 ≤ T)
    (hcert : (k : Rat)*z*T*(T+1) ≤ 2*(T-1))
    (hsmall : (k : Rat)*z*T < 2) : (1+z*T)^k ≤ T := by
  have hx : 0 ≤ z*T := Rat.mul_nonneg hz (by grind)
  have hp := power_pade k (z*T) hx (by grind)
  have hcmp : 2+(k : Rat)*(z*T) ≤ T*(2-(k : Rat)*(z*T)) := by grind
  have hmul : (1+z*T)^k*(2-(k : Rat)*(z*T)) ≤ T*(2-(k : Rat)*(z*T)) := Rat.le_trans hp hcmp
  exact Rat.le_of_mul_le_mul_right hmul (by grind)

/-- All finite depths of the rooted-slot tree recursion satisfy the bound. -/
def rootedIter (k : Nat) (z : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => (1+z*rootedIter k z n)^k

theorem rootedIter_bound (k : Nat) (z T : Rat) (hz : 0 ≤ z) (hT : 1 ≤ T)
    (hcert : (k : Rat)*z*T*(T+1) ≤ 2*(T-1))
    (hsmall : (k : Rat)*z*T < 2) (n : Nat) :
    0 ≤ rootedIter k z n ∧ rootedIter k z n ≤ T := by
  induction n with
  | zero => simp [rootedIter]; grind
  | succ n ih =>
    simp only [rootedIter]
    have h1 := Rat.mul_nonneg hz ih.1
    have h2 := Rat.mul_le_mul_of_nonneg_left ih.2 hz
    have h3 : 0 ≤ 1+z*rootedIter k z n := by grind
    have h4 : 1+z*rootedIter k z n ≤ 1+z*T := by grind
    exact ⟨Rat.pow_nonneg h3, Rat.le_trans (pow_mono_base h3 h4 k) (tree_step k z T hz hT hcert hsmall)⟩

/-- The participating-piece cost is total participants minus nonempty pieces. -/
def activeCount : List Nat → Nat
  | [] => 0
  | n::ns => (if n=0 then 0 else 1)+activeCount ns

def pieceCost : List Nat → Nat
  | [] => 0
  | n::ns => n-1+pieceCost ns

theorem cost_identity (ns : List Nat) : pieceCost ns+activeCount ns = ns.sum := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    simp only [pieceCost, activeCount, List.sum_cons]
    by_cases hn : n=0 <;> simp [hn] <;> omega

/-- Charge newly participating pieces separately: one exponent saved for each. -/
theorem marked_cost (ns : List Nat) (m g a u j : Nat)
    (hg : g ≤ m) (hroot : g-a ≤ 1) (ha : a ≤ g)
    (hn : activeCount ns = a+u)
    (hs : ns.sum ≤ m-(g-a)+2*j) :
    pieceCost ns + u ≤ m-g+2*j := by
  have h := cost_identity ns
  omega

/-- Scalar gas uses the same saving with no original marked pieces. -/
theorem scalar_cost (ns : List Nat) (s j : Nat)
    (hs : activeCount ns = s) (h : ns.sum ≤ 2*j) : pieceCost ns+s ≤ 2*j := by
  have h' := cost_identity ns
  omega

/-- Sharp co-occurrence split: unmarked scalar polymers have only k*j cost;
    for the marked numerator the c*k term is paid by the cross-block discount. -/
theorem edge_budget (e c k m j : Nat)
    (hm : m ≤ 2*k) (h : 2*e ≤ min c (2*k)*(m+2*j)) :
    e ≤ c*k+2*k*j := by
  have h1 : min c (2*k) ≤ c := Nat.min_le_left ..
  have h2 : min c (2*k) ≤ 2*k := Nat.min_le_right ..
  have h3 := Nat.mul_le_mul h1 hm
  have h4 := Nat.mul_le_mul_right (2*j) h2
  grind

theorem scalar_edge_budget (e k j : Nat) (h : 2*e ≤ k*(2*j)) : e ≤ k*j := by grind

/-- The gluing discount is controlled by one factor B per cross block. -/
theorem cross_rank_discount (rC d c dsum Lnew : Nat)
    (hcd : d ≤ c) (hidentity : Lnew + dsum = rC+c)
    (hspan : 2*(c-d) ≤ Lnew) :
    dsum+c ≤ rC+2*d := by omega

/-- Exact group-margin algebra for a median with at least two mark groups. -/
theorem groups_margin (D A : Rat) (hD : 1 ≤ D) (hA : D^2 ≤ A)
    (a g : Nat) (hga : a ≤ g) (hg : 2 ≤ g) : D^a ≤ A^(g-1) := by
  have h : a ≤ 2*(g-1) := by omega
  have h1 := pow_mono_exp hD h
  have hpow : D^(2*(g-1)) = (D^2)^(g-1) := by
    generalize (g-1) = n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [show 2*(n+1) = (2*n+1)+1 by omega, Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, ih]
      grind [Rat.pow_succ]
  rw [hpow] at h1
  exact Rat.le_trans h1 (pow_mono_base (Rat.pow_nonneg (by grind)) hA (g-1))

/-- Rational majorant U(x) >= exp(x), x in [0,2), proved analytically by
    comparing Taylor coefficients 1/n! <= 1/2^(n-1). -/
def U (x : Rat) : Rat := (2+x)/(2-x)

structure Parameters where
  R : Rat
  V : Rat
  A : Rat
  B : Rat
  t : Rat
  T0 : Rat
  T1 : Rat

def K (p : Parameters) : Rat := p.B^2+p.B+1+p.R/(p.R-2)
def L0 (p : Parameters) : Rat := p.V*p.A^2*p.B*U (K p/p.R)
def L1 (p : Parameters) : Rat := p.V*p.A^2*p.B*U (2*K p/p.R)
def E0 (p : Parameters) : Rat := U (L0 p/(2*p.R))
def E1 (p : Parameters) : Rat := U (L1 p/(2*p.R))
def u0 (p : Parameters) : Rat := L0 p*E0 p/p.R
def u1 (p : Parameters) : Rat := L1 p*E1 p/p.R
def delta0 (p : Parameters) : Rat := E0 p*(p.T0-1)/p.A
def delta1 (p : Parameters) : Rat := E1 p*(p.T1-1)

def valid (p : Parameters) : Prop :=
  2 < p.R ∧ 0 < p.V ∧ 1 ≤ p.t ∧ p.t ≤ p.A ∧ 1 ≤ p.B ∧
  0 ≤ K p ∧ K p/p.R < 2 ∧ 2*K p/p.R < 2 ∧ U (K p/p.R) ≤ p.B ∧
  0 ≤ L0 p ∧ L0 p/(2*p.R) < 2 ∧ 0 ≤ L1 p ∧ L1 p/(2*p.R) < 2 ∧
  1 ≤ p.T0 ∧ 1 ≤ p.T1 ∧
  u0 p*p.T0 < 2 ∧ u0 p*p.T0*(p.T0+1) ≤ 2*(p.T0-1) ∧
  u1 p*p.T1 < 2 ∧ u1 p*p.T1*(p.T1+1) ≤ 2*(p.T1-1) ∧
  delta0 p ≤ 1-1/p.t ∧ (p.t*(1+delta1 p))^2 ≤ p.A

instance (p : Parameters) : Decidable (valid p) := by unfold valid; infer_instance

def complexAF : Parameters := ⟨58,2,51/32,69/64,35/32,1129/1000,571/500⟩
def chromatic : Parameters := ⟨34,1,103/64,147/128,35/32,563/500,23/20⟩

theorem complexAF_certificate : valid complexAF := by decide +kernel
theorem chromatic_certificate : valid chromatic := by decide +kernel

#print axioms power_pade
#print axioms pow_mono_base
#print axioms pow_mono_exp
#print axioms tree_step
#print axioms rootedIter_bound
#print axioms cost_identity
#print axioms marked_cost
#print axioms scalar_cost
#print axioms edge_budget
#print axioms scalar_edge_budget
#print axioms cross_rank_discount
#print axioms groups_margin
#print axioms complexAF_certificate
#print axioms chromatic_certificate
end MaxmaxflowSharp12
