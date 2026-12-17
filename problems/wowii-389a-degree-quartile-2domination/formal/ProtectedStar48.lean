import Std

/-! Exact rational arithmetic for the Agent48 protected-star and residue-block
    quartile-four arguments. Graph, probability and unbounded-degree reductions
    are in the manuscripts, not formalized by this file. -/
namespace ProtectedStar48

-- Unreduced exact fractions with positive denominators in all uses below.
-- Comparisons and equality are by integer cross multiplication.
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
def u : Q := 63/200
def v : Q := 239/1000
def lam : Q := 23/250

def F1 (c : Nat) (s : Q) : Q := 1 - (1-s)^c
def F2 (c : Nat) (s : Q) : Q := F1 c s - (fromNat c)*s*(1-s)^(c-1)
def B (c l : Nat) (z s : Q) : Q :=
  z^c*(1-s)^l*(1+(fromNat c)*(1-z)/z+(fromNat l)*s/(1-s))

def gain (d c : Nat) (r : Bool) : Q :=
  let U := if r then v else u
  qmin U (if c=d then F2 c p else F1 c p/2)

def value (d c : Nat) (r : Bool) : Q :=
  let t := d=3 && c=2
  let z := if t then v else u
  p + (1-p)*B c (d-c) z p - gain d c r -
    lam*((if r then 1 else 0) - (if t then 2 else 0))

def weight (i : Fin 8) : Q :=
  match i.val with
  | 0 => 101323601/200000000
  | 1 => 419049831/3200000000
  | 2 => 26414663019/1600000000000
  | 3 => -15833778442113/256000000000000
  | 4 => -16439210050453/128000000000000
  | 5 => -8239171547728781/51200000000000000
  | 6 => -5238089013558299/32000000000000000
  | _ => -33698257416913482069603/204800000000000000000000

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dual_types : ∀ (i : Fin 8) (c : Fin 11) (r : Bool),
    let d := i.val+3
    d/2+1 ≤ c.val → c.val ≤ d → (d-c.val ≥ 2 → r=true) →
    value d c.val r ≤ weight i := by decide

theorem dual_denominators : ∀ (i : Fin 8) (c : Fin 11) (r : Bool),
    0 < (value (i.val+3) c.val r).den ∧ 0 < (weight i).den := by decide

theorem weight_monotone : ∀ i : Fin 7,
    weight i.succ ≤ weight (Fin.castLE (by decide : 7 ≤ 8) i) := by decide

def total : Q := weight 0+weight 1+weight 2+weight 3+weight 4+weight 5+weight 6+weight 7

theorem exact_sum : total ≈q -5192838654584919669603/204800000000000000000000 := by decide

theorem strict_margin : total < -1/40 := by decide

theorem constants : 0 < v ∧ v < u ∧ u < 1/2 ∧ 0 < p ∧ p < 1 ∧ 0 ≤ lam := by decide

theorem short_cycle_charge : (1-p)/34 ≈q 1/40 := by decide

theorem transversal_charge : (1+u-p)*(5/233) ≈q 1/40 := by decide

def bip (d : Nat) : Q :=
  let s : Q := 1/5
  let z : Q := 2/5
  s+(1-s)*B d 0 z s-qmin z (F2 d s)

theorem bipartite_margin : bip 3+bip 4+bip 5+bip 6+bip 7+bip 8+bip 9+bip 10 < -1/3 := by decide

def t : Q := 2/3
def residue (d : Nat) : Q := 1/3+t^(d-1)
def endpoint (d : Nat) : Q := ((fromNat d)-3)*t^(d-1)/6

theorem residue_base : residue 3+residue 4+residue 5+residue 6+residue 7+residue 8+residue 9+residue 10 ≈q 77708/19683 := by decide

theorem residue_gap : (4 : Q)-77708/19683 ≈q 1024/19683 := by decide

theorem endpoint_peak : endpoint 5 ≈q 16/243 ∧ endpoint 6 ≈q 16/243 := by decide

theorem endpoint_threshold : (64/81 : Q)*(16/243) ≈q 1024/19683 := by decide

#print axioms dual_types
#print axioms dual_denominators
#print axioms weight_monotone
#print axioms exact_sum
#print axioms strict_margin
#print axioms constants
#print axioms short_cycle_charge
#print axioms transversal_charge
#print axioms bipartite_margin
#print axioms residue_base
#print axioms residue_gap
#print axioms endpoint_peak
#print axioms endpoint_threshold
end ProtectedStar48
