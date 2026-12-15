import Std

/-! Independent exact arithmetic for the protected-star review and the
    Harris-weighted short-cycle repair improvement. The graph-level proof,
    product-space Harris induction and unbounded-degree ratio arguments are
    in the companion manuscript. All fractions compared below have positive
    denominators on the displayed admissible domains. -/
namespace ProtectedHarris47

structure Q where
  n : Int
  d : Int
instance (k : Nat) : OfNat Q k := ⟨⟨k,1⟩⟩
instance : Add Q := ⟨fun a b => ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.n*b.d-b.n*a.d,a.d*b.d⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.n*b.n,a.d*b.d⟩⟩
instance : Div Q := ⟨fun a b => ⟨a.n*b.d,a.d*b.n⟩⟩
instance : Neg Q := ⟨fun a => ⟨-a.n,a.d⟩⟩
instance : Pow Q Nat := ⟨fun a k => ⟨a.n^k,a.d^k⟩⟩
instance : LE Q := ⟨fun a b => a.n*b.d ≤ b.n*a.d⟩
instance : LT Q := ⟨fun a b => a.n*b.d < b.n*a.d⟩
instance (a b : Q) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.n*b.d ≤ b.n*a.d))
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.n*b.d < b.n*a.d))
def eqQ (a b : Q) : Prop := a.n*b.d = b.n*a.d
instance (a b : Q) : Decidable (eqQ a b) := inferInstanceAs (Decidable (a.n*b.d = b.n*a.d))
infix:50 " ≈ " => eqQ
def qmin (a b : Q) : Q := if a ≤ b then a else b
def N (k : Nat) : Q := ⟨k,1⟩

structure Params where
  p : Q
  u : Q
  v : Q
  lam : Q
def old : Params := ⟨77/500,8/25,61/250,97/1000⟩
def new : Params := ⟨31/200,8/25,49/200,12/125⟩
def s (x : Params) : Q := 1-x.p

def F1 (x : Params) (c : Nat) : Q := 1-(s x)^c
def F2 (x : Params) (c : Nat) : Q := F1 x c-N c*x.p*(s x)^(c-1)
-- Explicit disjoint outcomes: no successes, one cross, one internal.
def repair (x : Params) (c l : Nat) (z : Q) : Q :=
  z^c*(s x)^l+N c*(1-z)*z^(c-1)*(s x)^l+N l*x.p*z^c*(s x)^(l-1)
-- Conditional Harris/Markov bound, with two internal-success cases.
def harris (x : Params) (c l : Nat) (z : Q) : Q :=
  N c*z*(s x)^l/N (c-1)+N l*x.p*z*(s x)^(l-1)
def gain (x : Params) (c l : Nat) (r : Bool) : Q :=
  let U := if r then x.v else x.u
  if l=0 then qmin (F2 x c) (U*F2 x c/F2 x (c-1))
  else if l=1 then qmin (F1 x c/2) (U*F1 x c/F1 x (c-1))
  else qmin U (F1 x c/2)
def signed (x : Params) (c l : Nat) (r : Bool) : Q :=
  let t := c=2 && l=1
  let z := if t then x.v else x.u
  x.p+s x*repair x c l z-gain x c l r-x.lam*((if r then 1 else 0)-(if t then 2 else 0))
def admissible (c l : Nat) (r : Bool) : Prop := 3 ≤ c+l ∧ l<c ∧ (2≤l → r=true)

def oldW (d : Nat) : Q := match d with
  | 3 => 508079227/976562500
  | 4 => 4186868923/31250000000
  | 5 => 57792826341/3906250000000
  | 6 => -207678789629289/3125000000000000
  | 7 => -6489963257854207/48828125000000000
  | _ => old.p-old.u
-- Rounded upwards, not claimed to be the exact finite maxima.
def newW (d : Nat) : Q := match d with
  | 3 => 518888/1000000
  | 4 => 133522/1000000
  | 5 => 13889/1000000
  | 6 => -67840/1000000
  | 7 => -132271/1000000
  | _ => new.p-new.u

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem old_finite : ∀ (c l : Fin 10) (r : Bool),
  admissible c.val l.val r → c.val+l.val≤9 →
  0 < (signed old c.val l.val r).d ∧ signed old c.val l.val r ≤ oldW (c.val+l.val) := by unfold admissible; decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem new_finite : ∀ (c l : Fin 10) (r : Bool),
  admissible c.val l.val r → c.val+l.val≤9 →
  0 < (signed new c.val l.val r).d ∧ signed new c.val l.val r ≤ newW (c.val+l.val) := by unfold admissible; decide

def goodConstants (x : Params) : Prop :=
  0<x.v ∧ x.v<x.u ∧ x.u<1/2 ∧ 0<x.p ∧ x.p<1 ∧ 0≤x.lam ∧
  F2 x 9>x.u ∧ F1 x 8>2*x.u ∧ F1 x 6/2>x.v ∧
  x.lam-(x.u-x.v)>s x*repair x 6 0 x.u ∧
  (3/2)*(x.u/s x)<1 ∧
  s x*(x.u/s x)^8*(x.u+10*(1-x.u))/(x.p^2*9)<1 ∧
  (x.u/s x)^7*(s x*(x.u+9*(1-x.u))+x.u*x.p)/x.p<1

theorem tail_constants : goodConstants old ∧ goodConstants new := by unfold goodConstants; decide

def hist (x : Params) (w : Nat → Q) : Q := w 3+w 4+w 5+w 6+w 7+3*(x.p-x.u)
theorem hist_weights : old.p-old.u≤oldW 5 ∧ old.p-old.u≤oldW 6 ∧ old.p-old.u≤oldW 7 ∧
    new.p-new.u≤newW 5 ∧ new.p-new.u≤newW 6 ∧ new.p-new.u≤newW 7 := by decide
theorem old_exact_margin : hist old oldW ≈ -11063969794894781/390625000000000000 := by decide
theorem old_charge : s old*(2*old.v) ≈ 25803/62500 ∧ 3*old.u/2 < 2*old.v := by decide
theorem old_68 : hist old oldW+(25803/62500)*(68/1000)<0 := by decide

def excess (x : Params) (c l : Nat) : Q :=
  let z := if c=2 && l=1 then x.v else x.u
  s x*(harris x c l z-repair x c l z)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_excess : ∀ (c l : Fin 8), 3≤c.val+l.val → l.val<c.val →
  0 < (excess old c.val l.val).d ∧ excess old c.val l.val ≤ 5/16 ∧
  0 < (excess new c.val l.val).d ∧ excess new c.val l.val ≤ 5/16 := by decide
-- Unbounded c>=8: Markov suffices since c/(c-1) <= 8/7.
theorem tail_cross_ratio (c : Nat) (hc : 8 ≤ c) : 7*c ≤ 8*(c-1) := by omega
theorem tail_excess_constant : s old*old.u*(8/7) < 5/16 ∧ s new*new.u*(8/7)<5/16 := by decide
theorem improved_90 : hist old oldW+(5/16)*(90/1000)<0 := by decide
theorem improved_92 : hist new newW+(5/16)*(92/1000)<0 := by decide
-- One-coordinate covariance identity used by the product-space induction.
theorem harris_step (a b c d w v : Int) :
  (w*a+v*b)*(w*c+v*d)-(w+v)*(w*a*c+v*b*d)=w*v*(b-a)*(c-d) := by grind
theorem harris_step_nonneg (a b c d w v : Int) (hab : a≤b) (hcd : d≤c) (hw : 0≤w) (hv : 0≤v) :
  0 ≤ w*v*(b-a)*(c-d) := by
  exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hw hv) (by omega)) (by omega)

#print axioms old_finite
#print axioms new_finite
#print axioms tail_constants
#print axioms hist_weights
#print axioms old_exact_margin
#print axioms old_charge
#print axioms old_68
#print axioms finite_excess
#print axioms tail_cross_ratio
#print axioms tail_excess_constant
#print axioms improved_90
#print axioms improved_92
#print axioms harris_step
#print axioms harris_step_nonneg
end ProtectedHarris47
