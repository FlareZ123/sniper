import Std

/-! Exact finite rational certificate for the conditional-cap extension in
    protected-star-q4-agent48.md. This formalizes the finite local dual and
    strict short-cycle margin; the graph/probability reduction remains analytic. -/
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
def p : Q := 9/50
def u : Q := 17/50
def v : Q := 34/125
def lam : Q := 113/1000

def F1 (c : Nat) : Q := 1-(1-p)^c
def F2 (c : Nat) : Q := F1 c-(fromNat c)*p*(1-p)^(c-1)
def B (c l : Nat) (z : Q) : Q :=
  z^c*(1-p)^l*(1+(fromNat c)*(1-z)/z+(fromNat l)*p/(1-p))

def gain (d c : Nat) (r : Bool) : Q :=
  let U := if r then v else u
  if c=d then qmin (F2 c) (U*F2 c/F2 (c-1))
  else if c+1=d then qmin (F1 c/2) (U*F1 c/F1 (c-1))
  else qmin U (F1 c/2)

def value (d c : Nat) (r : Bool) : Q :=
  let t := d=3 && c=2
  let z := if t then v else u
  p+(1-p)*B c (d-c) z-gain d c r-
    lam*((if r then 1 else 0)-(if t then 2 else 0))

def weight (i : Fin 8) : Q :=
  match i.val with
  | 0 => 44465531/78125000
  | 1 => 44317991/312500000
  | 2 => 551329/7812500000
  | 3 => -15558401159/156250000000
  | 4 => -722978677767/4882812500000
  | 5 => -428345976723107892968641/2360003419921875000000000
  | 6 => -567375991849899997249653269/3181942958544921875000000000
  | _ => -2949965185424147297159955798403/16860663395659179687500000000000

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dual_types : ∀ (i : Fin 8) (c : Fin 11) (r : Bool),
    let d := i.val+3
    d/2+1 ≤ c.val → c.val ≤ d → (d-c.val ≥ 2 → r=true) →
    value d c.val r ≤ weight i := by decide

theorem dual_denominators : ∀ (i : Fin 8) (c : Fin 11) (r : Bool),
    0 < (value (i.val+3) c.val r).den ∧ 0 < (weight i).den := by decide

def total : Q := weight 0+weight 1+weight 2+weight 3+weight 4+weight 5+weight 6+weight 7

theorem exact_sum : total ≈q
    -148744830557405417794869905286335791014254332879/
     2084203694896848476277926208413085937500000000000 := by decide

theorem strict_dual_margin : total < -7/100 := by decide

theorem constants : 0 < v ∧ v < u ∧ u < 1/2 ∧ 0 < p ∧ p < 1 ∧ 0 ≤ lam := by decide

theorem conditional_short_cycle_charge :
    (1-p)*(2*v) ≈q 1394/3125 := by decide

theorem strict_seven_to_one_margin : total+(1394/3125)/7 < 0 := by decide

#print axioms dual_types
#print axioms dual_denominators
#print axioms exact_sum
#print axioms strict_dual_margin
#print axioms constants
#print axioms conditional_short_cycle_charge
#print axioms strict_seven_to_one_margin
end EnhancedShortCycle48
