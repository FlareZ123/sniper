import Std

namespace ConeOpp57

/-- The arithmetic consequence of two false-twin pairs whose row-unions
intersect only in full-component columns. -/
theorem unionBound (Y a lA lB m : Nat)
    (hu : 2*a+lA+lB <= Y+m) (hA : m+lA <= a) (hB : m+lB <= a) :
    a+lA+lB+max lA lB <= Y := by
  omega

theorem contrast103 (l : Nat) (hl : l <= 297) (hc : l % 251 = 103) : l = 103 := by
  omega

theorem finalProfile (lA lB m : Nat)
    (hA : lA <= 297) (hB : lB <= 297)
    (cA : lA % 251 = 103) (cB : lB % 251 = 103)
    (hu : 2*473+lA+lB <= 770+m) (hmA : m+lA <= 473) (hmB : m+lB <= 473) : False := by
  have eA := contrast103 lA hA cA
  have eB := contrast103 lB hB cB
  have hb := unionBound 770 473 lA lB m hu hmA hmB
  omega

/-- A column either uses only one of the twin pairs, or all four vertices. -/
def allowed (i j k l : Bool) : Bool :=
  !((i || j) && (k || l)) || (i && j && k && l)

def bit (b : Bool) : Nat := if b then 1 else 0

theorem unionColumn (i j k l : Bool) (h : allowed i j k l = true) :
    bit (i || j) + bit (k || l) <= 1 + bit (i && j && k && l) := by
  cases i <;> cases j <;> cases k <;> cases l <;> simp_all [allowed, bit]

/-- The two exact rational ratios ds/s0, reconstructed by the Python gate. -/
def cycleTest (X n d : Nat) : Prop :=
  (3-2)*5*X*d < (5*X-27)*3*n ∧
  (3-2)*5*X*d < (5*X-36)*3*n ∧
  (41-28)*X*d < (X-9)*41*n ∧
  (397-280)*397*X*d < (397*X-3721)*397*n

theorem cycle1 : cycleTest 48 2846678827804956 6570385181093527 := by
  unfold cycleTest
  decide
theorem cycle2 : cycleTest 54 9892525894915945 25434937308467579 := by
  unfold cycleTest
  decide

def unit251 (n d : Nat) : Prop := n % 251 != 0 ∧ d % 251 != 0

def residue251 (n d r : Nat) : Prop := n % 251 = (d*r) % 251

/-- The exact reduced fractions Lambda/251, 251*g_o, ci, co, c,
D,U,Q,W and Ccross, reconstructed by the Python gate. -/
theorem poleScalars :
  unit251 21948678 10137265 ∧ unit251 81314604 895 ∧
  unit251 270 269 ∧ unit251 180 179 ∧ unit251 216 215 ∧
  unit251 6504431 2148975360 ∧ unit251 509273 429795072 ∧
  unit251 11614517 137005344 ∧ unit251 1417133 1193875200 ∧
  unit251 849227 716325120 ∧
  residue251 21948678 10137265 194 ∧
  residue251 81314604 895 1 ∧ residue251 216 215 245 := by
  unfold unit251 residue251
  decide

theorem residueKap : (194 : Nat) % 251 = (103 * 245 * 245) % 251 := by decide

theorem effectiveConstants :
    (2 : Nat)*80000 > 267*575 ∧
    895*5 > 4*1021 ∧
    25*1000*1000 < 26*997*996 ∧
    100*26 < 27*99 ∧
    10*(99+2100) < 30*9*99 := by decide

#print axioms unionBound
#print axioms contrast103
#print axioms finalProfile
#print axioms unionColumn
#print axioms cycle1
#print axioms cycle2
#print axioms poleScalars
#print axioms residueKap
#print axioms effectiveConstants
end ConeOpp57
