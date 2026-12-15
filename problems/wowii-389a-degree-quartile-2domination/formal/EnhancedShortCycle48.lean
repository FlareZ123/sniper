import Std

/-! Exact arithmetic certificate for Agent48's December 15 all-degree
conditional-cap tail. The analytic A0/A1 induction and graph/probability
bridges are documented in protected-star-q4-agent48.md. -/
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
def p : Q := 3/20
def s : Q := 17/20
def u : Q := 31/100
def v : Q := 6/25
def lam : Q := 9/100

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
  | 0 => 251889/500000
  | 1 => 50443843/400000000
  | 2 => 368143279/25000000000
  | 3 => -250746907037/4000000000000
  | 4 => -1029622609933/8000000000000
  | 5 => -257731947392417/1600000000000000
  | _ => -1309567424927269/8000000000000000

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

theorem tail_contraction : q*(3/2) ≈q 93/170 ∧ q*(3/2) < 1 := by decide
theorem tail_base_ratios :
    A0 10 ≈q 614934437994961/64916860376953125 ∧ A0 10 < 1 ∧
    A1 9 ≈q 307508487918647/9617312648437500 ∧ A1 9 < 1 := by decide

/- The exact recurrence ratios are bounded by (3/2)q. After clearing
   positive rational denominators, the nontrivial middle factors reduce to
   these linear integer inequalities for every c in the analytic tail. -/
theorem A0_middle_factor (c : Nat) (hc : 10 ≤ c) :
    2 * (31 + 69 * (c + 1)) ≤ 3 * (31 + 69 * c) := by omega
theorem A1_middle_factor (c : Nat) (hc : 9 ≤ c) :
    2 * (17 * (31 + 69 * (c + 1)) + 93) ≤
      3 * (17 * (31 + 69 * c) + 93) := by omega
theorem A0_last_factor (c : Nat) (hc : 10 ≤ c) : c - 1 ≤ c := by omega

theorem tail_protected_slack :
    lam-(u-v) ≈q 1/50 ∧
    s*B 6 0 u ≈q 43315905463/4000000000000 ∧
    lam-(u-v) > s*B 6 0 u := by decide

def total : Q := weight 0+weight 1+weight 2+weight 3+weight 4+3*(p-u)
theorem tail_denominators :
    0 < q.den ∧ 0 < (A0 10).den ∧ 0 < (A1 9).den ∧
    0 < (s*B 6 0 u).den ∧ 0 < total.den := by decide
theorem exact_sum : total ≈q -214209714727/8000000000000 := by decide
theorem strict_65_per_1000_margin :
    total+(51/125)*(65/1000) ≈q -2049714727/8000000000000 ∧
    total+(51/125)*(65/1000) < 0 := by decide
theorem exact_threshold :
    total+(51/125)*(214209714727/3264000000000) ≈q 0 := by decide
theorem short_cycle_charge : s*(2*v) ≈q 51/125 := by decide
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
#print axioms A0_middle_factor
#print axioms A1_middle_factor
#print axioms A0_last_factor
#print axioms tail_protected_slack
#print axioms tail_denominators
#print axioms exact_sum
#print axioms strict_65_per_1000_margin
#print axioms exact_threshold
#print axioms short_cycle_charge
#print axioms charge_dominates_other_case
end EnhancedShortCycle48
