import Std

/-! Exact arithmetic certificate for the all-degree conditional-cap tail.
    The induction proving the analytic tail envelope is documented in the
    problem manuscript; this file checks its finite rational premises and
    the complete finite degree dual. -/
namespace EnhancedShortCycle48

structure Q where
  num : Int
  den : Int

instance (n : Nat) : OfNat Q n := ⟨⟨(n : Int),1⟩⟩
instance : Add Q := ⟨fun a b => ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.num*b.num,a.den*b.den⟩⟩
instance : Div Q := ⟨fun a b => ⟨a.num*b.den,a.den*b.num⟩⟩
instance : Neg Q := ⟨fun a => ⟨-a.num,a.den⟩⟩
instance : Pow Q Nat := ⟨fun a n => ⟨a.num^n,a.den^n⟩⟩
instance : LE Q := ⟨fun a b => a.num*b.den ≤ b.num*a.den⟩
instance : LT Q := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance (a b : Q) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.num*b.den ≤ b.num*a.den))
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
def eqQ (a b : Q) : Prop := a.num*b.den = b.num*a.den
instance (a b : Q) : Decidable (eqQ a b) := inferInstanceAs (Decidable (a.num*b.den = b.num*a.den))
infix:50 " ≈q " => eqQ

def qmin (a b : Q) : Q := if a ≤ b then a else b
def fromNat (n : Nat) : Q := ⟨(n : Int),1⟩
def p : Q := 77/500
def s : Q := 423/500
def u : Q := 8/25
def v : Q := 61/250
def lam : Q := 97/1000

def F1 (c : Nat) : Q := 1-s^c
def F2 (c : Nat) : Q := F1 c-(fromNat c)*p*s^(c-1)
def B (c l : Nat) (z : Q) : Q :=
  z^c*s^l*(1+(fromNat c)*(1-z)/z+(fromNat l)*p/s)

def gain (d c : Nat) (r : Bool) : Q :=
  let U := if r then v else u
  if c=d then qmin (F2 c) (U*F2 c/F2 (c-1))
  else if c+1=d then qmin (F1 c/2) (U*F1 c/F1 (c-1))
  else qmin U (F1 c/2)

def value (d c : Nat) (r : Bool) : Q :=
  let t := d=3 && c=2
  let z := if t then v else u
  p+s*B c (d-c) z-gain d c r-
    lam*((if r then 1 else 0)-(if t then 2 else 0))

def weight (i : Fin 7) : Q :=
  match i.val with
  | 0 => 508079227/976562500
  | 1 => 4186868923/31250000000
  | 2 => 57792826341/3906250000000
  | 3 => -207678789629289/3125000000000000
  | 4 => -6489963257854207/48828125000000000
  | 5 => -3167725097301263/19073486328125000
  | _ => -403015620197524339/2384185791015625000

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dual_types : ∀ (i : Fin 7) (c : Fin 10) (r : Bool),
    let d := i.val+3
    d/2+1 ≤ c.val → c.val ≤ d → (d-c.val ≥ 2 → r=true) →
    value d c.val r ≤ weight i := by decide

theorem dual_denominators : ∀ (i : Fin 7) (c : Fin 10) (r : Bool),
    0 < (value (i.val+3) c.val r).den ∧ 0 < (weight i).den := by decide

theorem degree8_tail : ∀ (c : Fin 10) (r : Bool),
    8/2+1 ≤ c.val → c.val ≤ 8 → (8-c.val ≥ 2 → r=true) →
    value 8 c.val r ≤ p-u := by decide

theorem degree9_tail : ∀ (c : Fin 10) (r : Bool),
    9/2+1 ≤ c.val → c.val ≤ 9 → (9-c.val ≥ 2 → r=true) →
    value 9 c.val r ≤ p-u := by decide

theorem degree_histogram_order :
    p-u ≤ weight 2 ∧ p-u ≤ weight 3 ∧ p-u ≤ weight 4 := by decide

theorem constants : 0 < v ∧ v < u ∧ u < 1/2 ∧ 0 < p ∧ p < 1 ∧ 0 ≤ lam := by decide

theorem tail_gain_constants :
    F2 9 > u ∧ F1 8 > 2*u ∧ F1 6/2 > v := by decide

def q : Q := u/s
def A0 (c : Nat) : Q := s*q^(c-2)*(u+(fromNat c)*(1-u))/((p^2)*(fromNat c-1))
def A1 (c : Nat) : Q := q^(c-2)*(s*(u+(fromNat c)*(1-u))+u*p)/p

theorem tail_contraction : q*(3/2) < 1 := by decide
theorem tail_base_ratios : A0 10 < 1 ∧ A1 9 < 1 := by decide
theorem tail_protected_slack : lam-(u-v) > s*B 6 0 u := by decide

theorem F1_step (c : Nat) : (F1 (c+1)-F1 c) ≈q p*s^c := by
  simp [F1, eqQ, pow_succ, s, p, Q]

theorem F2_step (c : Nat) : (F2 (c+1)-F2 c) ≈q (fromNat c)*p^2*s^(c-1) := by
  simp [F2, F1, eqQ, pow_succ, s, p, Q]

theorem A0_step (c : Nat) :
    A0 (c+1) ≈q A0 c*q*(u+(fromNat (c+1))*(1-u))/(u+(fromNat c)*(1-u))*(fromNat c-1)/(fromNat c) := by
  simp [A0, q, eqQ, pow_succ, fromNat, Q]

theorem A1_step (c : Nat) :
    A1 (c+1) ≈q A1 c*q*(s*(u+(fromNat (c+1))*(1-u))+u*p)/(s*(u+(fromNat c)*(1-u))+u*p) := by
  simp [A1, q, eqQ, pow_succ, fromNat, Q]

def A0Middle (c : Nat) : Q := (u+(fromNat (c+1))*(1-u))/(u+(fromNat c)*(1-u))
def A1Middle (c : Nat) : Q := (s*(u+(fromNat (c+1))*(1-u))+u*p)/(s*(u+(fromNat c)*(1-u))+u*p)
def A0Last (c : Nat) : Q := (fromNat c-1)/(fromNat c)

theorem A0Middle_bound (c : Nat) (hc : 2 ≤ c) : A0Middle c ≤ 3/2 := by
  simp [A0Middle, Q, fromNat, u]
  omega

theorem A1Middle_bound (c : Nat) (hc : 2 ≤ c) : A1Middle c ≤ 3/2 := by
  simp [A1Middle, Q, fromNat, u, s, p]
  omega

theorem A0Last_bound (c : Nat) (hc : 2 ≤ c) : A0Last c ≤ 1 := by
  simp [A0Last, Q, fromNat]
  omega



def total : Q := weight 0+weight 1+weight 2+weight 3+weight 4+3*(p-u)
theorem exact_sum : total ≈q -11063969794894781/390625000000000000 := by decide
theorem strict_sixteen_margin : total+(25803/62500)/16 < 0 := by decide
theorem strict_65_per_1000_margin : total+(25803/62500)*(65/1000) < 0 := by decide
theorem strict_68_per_1000_margin : total+(25803/62500)*(68/1000) < 0 := by decide
theorem exact_threshold :
    total+(25803/62500)*(11063969794894781/161268750000000000) ≈q 0 := by decide

theorem short_cycle_charge : s*(2*v) ≈q 25803/62500 := by decide
theorem charge_dominates_other_case : 2*v > 3*u/2 := by decide

#print axioms dual_types
#print axioms dual_denominators
#print axioms degree8_tail
#print axioms degree9_tail
#print axioms degree_histogram_order
#print axioms constants
#print axioms tail_gain_constants
#print axioms tail_contraction
#print axioms tail_base_ratios
#print axioms tail_protected_slack
#print axioms F1_step
#print axioms F2_step
#print axioms A0_step
#print axioms A1_step
#print axioms A0Middle_bound
#print axioms A1Middle_bound
#print axioms A0Last_bound
#print axioms exact_sum
#print axioms strict_sixteen_margin
#print axioms strict_65_per_1000_margin
#print axioms strict_68_per_1000_margin
#print axioms exact_threshold
#print axioms short_cycle_charge
#print axioms charge_dominates_other_case
end EnhancedShortCycle48
