import Std

namespace DavenportOneRow42

/-- The diagonal two-mode reduction: the two positive-character X values
sum to 1, and the two negative-character X values sum to 1. G1 on that row
is exactly the four equations below. This literal F5 check uses all residues,
not just the nonzero case or a precomputed survivor list. -/
def twoModeImpossible : Prop :=
  ∀ a b d e : Fin 5, d ≠ 0 → e ≠ 0 →
    a * (1-a) * ((d+e)*b-e) = 1 →
    a * (1-a) * ((d+e)*(1-b)-e) = 1 →
    b * (1-b) * ((d-e)*a+e) = 1 →
    b * (1-b) * ((d-e)*(1-a)+e) = 1 → False

theorem twoModeImpossible_check : twoModeImpossible := by unfold twoModeImpossible; decide

/-- All three axis rows 1202: the three nondiagonal orbit equations
force the sum of the two active diagonal products to vanish. -/
def axisAll : Prop := ∀ a b c : Fin 5,
  a ≠ 0 → b ≠ 0 → c ≠ 0 →
  c+a*b=0 → b+a*c=0 → a+b*c=0 → 1+a*b*c=0

theorem axisAll_check : axisAll := by unfold axisAll; decide

/-- Two 1202 rows and one 1212 row: the nonzero diagonal sum forces the
third ratio to be a sign, while neither of the first two is a sign. -/
def axisMixed : Prop := ∀ a b c : Fin 5,
  a ≠ 0 → b ≠ 0 → c ≠ 0 →
  b+a*c=0 → a+b*c=0 → 1+a*b*c ≠ 0 →
  (c=1 ∨ c=4) ∧ (a≠1 ∧ a≠4) ∧ (b≠1 ∧ b≠4)

theorem axisMixed_check : axisMixed := by unfold axisMixed; decide

/-- Sharpness without any within-row equations. In the diagonal form
T(x,y,z)=3*(x0*y0*z0+x1*y1*z1), take all rows (1,eps_i). -/
def eps (i : Fin 4) : Fin 5 := if i.val % 2 = 0 then 1 else 4

def xor4 (i j : Fin 4) : Fin 4 := ⟨(i.val ^^^ j.val) % 4, by omega⟩

def witnessT (i j k : Fin 4) : Fin 5 := 3 * (1 + eps i * eps j * eps k)

theorem noG1G2 : ∀ i j : Fin 4, witnessT i j (xor4 i j) = 1 := by decide

theorem noG1G3 : ∀ i j k : Fin 4,
  witnessT i j k + witnessT (xor4 i 1) (xor4 j 1) (xor4 k 1) +
  witnessT (xor4 i 2) (xor4 j 2) (xor4 k 2) +
  witnessT (xor4 i 3) (xor4 j 3) (xor4 k 3) = 2 := by decide

theorem noG1fails : witnessT 0 1 2 = 0 := by decide

#print axioms twoModeImpossible_check
#print axioms axisAll_check
#print axioms axisMixed_check
#print axioms noG1G2
#print axioms noG1G3
#print axioms noG1fails

/-- Sharpness even with three checked triples in the A row. For F5,
A_x=[2,-1,1/2,1/2] on character signs +,+,-,-, and
A_y=eps*(1-A_x). Use B=(1,eps), C=(1/2,eps/3), T=diag(2,3).
Here the character is + on indices 0,1 and - on 2,3. -/
def sign2 (i : Fin 4) : Fin 5 := if i.val < 2 then 1 else 4

def ax (i : Fin 4) : Fin 5 := if i.val = 0 then 2 else if i.val = 1 then 4 else 3

def ay (i : Fin 4) : Fin 5 := sign2 i * (1-ax i)

def tABC (i j k : Fin 4) : Fin 5 :=
  2 * ax i * 1 * 3 + 3 * ay i * sign2 j * (2 * sign2 k)

def tAAA (i j k : Fin 4) : Fin 5 :=
  2 * ax i * ax j * ax k + 3 * ay i * ay j * ay k

theorem threeG1G2 : ∀ i j : Fin 4, tABC i j (xor4 i j) = 1 := by decide

theorem threeG1G3 : ∀ i j k : Fin 4,
  tABC i j k + tABC (xor4 i 1) (xor4 j 1) (xor4 k 1) +
  tABC (xor4 i 2) (xor4 j 2) (xor4 k 2) +
  tABC (xor4 i 3) (xor4 j 3) (xor4 k 3) = 2 := by decide

theorem threeG1exact :
  tAAA 0 1 2 = 1 ∧ tAAA 0 1 3 = 1 ∧ tAAA 1 2 3 = 1 ∧ tAAA 0 2 3 = 4 := by decide

#print axioms threeG1G2
#print axioms threeG1G3
#print axioms threeG1exact

end DavenportOneRow42
