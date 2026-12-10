import Std

/-! Finite certificate for the missing q=3, d=2 sharp example.
    A triple is the coefficient vector of a polynomial modulo T^3+2*T+1.
    The polynomial is irreducible since it has degree three and no F_3 root.
    The field interpretation and embedding into F_(3^6) are proved in the text. -/
namespace QuadraticCliqueSharpThree

abbrev F3 := Fin 3
abbrev Triple := F3 × F3 × F3

def add (x y : Triple) : Triple :=
  (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2)

def mul (x y : Triple) : Triple :=
  let d0 := x.1 * y.1
  let d1 := x.1 * y.2.1 + x.2.1 * y.1
  let d2 := x.1 * y.2.2 + x.2.1 * y.2.1 + x.2.2 * y.1
  let d3 := x.2.1 * y.2.2 + x.2.2 * y.2.1
  let d4 := x.2.2 * y.2.2
  (d0 + 2*d3, d1 + d3 + 2*d4, d2 + d4)

def b : Triple := (1,0,1)
def Q (x y : Triple) : Triple := add (add (mul x x) (mul y y)) (mul b (mul x y))
abbrev V (x : Triple) : Prop := x.2.2 = 0

def s (i : Fin 5) : Triple := if i.val = 0 then (0,1,0) else if i.val = 1 then (1,0,1) else if i.val = 2 then (0,0,2) else if i.val = 3 then (0,1,2) else (1,2,2)

theorem no_root : ∀ t : F3, t*t*t + 2*t + 1 ≠ 0 := by decide

theorem distinct : ∀ i j : Fin 5, i ≠ j → s i ≠ s j := by decide

theorem b_nonzero : b ≠ (0,0,0) := by decide

-- All ordered pairs, not just the ten increasing pairs, are checked.
theorem clique : ∀ i j : Fin 5, i ≠ j → V (Q (s i) (s j)) := by decide

theorem exact_table :
  Q (s 0) (s 1) = (1,0,0) ∧ Q (s 0) (s 2) = (2,0,0) ∧
  Q (s 0) (s 3) = (1,0,0) ∧ Q (s 0) (s 4) = (0,0,0) ∧
  Q (s 1) (s 2) = (0,2,0) ∧ Q (s 1) (s 3) = (2,1,0) ∧
  Q (s 1) (s 4) = (0,0,0) ∧ Q (s 2) (s 3) = (2,0,0) ∧
  Q (s 2) (s 4) = (1,1,0) ∧ Q (s 3) (s 4) = (1,0,0) := by decide

theorem V_not_closed : V (0,1,0) ∧ ¬ V (mul (0,1,0) (0,1,0)) := by decide

theorem dimension_condition : 3^2 < 3^3 := by decide

#print axioms no_root
#print axioms distinct
#print axioms b_nonzero
#print axioms clique
#print axioms exact_table
#print axioms V_not_closed
#print axioms dimension_condition
end QuadraticCliqueSharpThree

namespace QuadraticCliqueSharpThree

-- A19 used t^3-t-1=0; in our quotient his t is the negative of our t.
def b19 : Triple := (2,1,1)
def s19 (i : Fin 5) : Triple := if i.val = 0 then (2,2,2) else if i.val = 1 then (0,2,2) else if i.val = 2 then (2,1,2) else if i.val = 3 then (0,2,0) else (2,0,0)
def Q19 (x y : Triple) : Triple := add (add (mul x x) (mul y y)) (mul b19 (mul x y))
abbrev V19 (x : Triple) : Prop := x.1 = 0

theorem a19_distinct : ∀ i j : Fin 5, i ≠ j → s19 i ≠ s19 j := by decide

theorem a19_b_nonzero : b19 ≠ (0,0,0) := by decide

theorem a19_clique : ∀ i j : Fin 5, i ≠ j → V19 (Q19 (s19 i) (s19 j)) := by decide

theorem a19_exact_table :
  Q19 (s19 0) (s19 1) = (0,2,0) ∧ Q19 (s19 0) (s19 2) = (0,2,2) ∧
  Q19 (s19 0) (s19 3) = (0,2,0) ∧ Q19 (s19 0) (s19 4) = (0,1,0) ∧
  Q19 (s19 1) (s19 2) = (0,2,0) ∧ Q19 (s19 1) (s19 3) = (0,0,0) ∧
  Q19 (s19 1) (s19 4) = (0,1,0) ∧ Q19 (s19 2) (s19 3) = (0,0,0) ∧
  Q19 (s19 2) (s19 4) = (0,2,1) ∧ Q19 (s19 3) (s19 4) = (0,0,2) := by decide

theorem a19_nonsubfield_obstruction : V19 (0,2,0) ∧ V19 (0,0,1) ∧
  ¬ V19 (mul (0,2,0) (0,0,1)) := by decide

#print axioms a19_distinct
#print axioms a19_b_nonzero
#print axioms a19_clique
#print axioms a19_exact_table
#print axioms a19_nonsubfield_obstruction
end QuadraticCliqueSharpThree

namespace QuadraticCliqueSharpThree

def frob (x : Triple) : Triple := mul (mul x x) x
def scale : Triple := (1,1,2)
def perm (i : Fin 5) : Fin 5 := if i.val = 0 then 1 else if i.val = 1 then 2 else if i.val = 2 then 4 else if i.val = 3 then 0 else 3

theorem frobenius_b : frob b = b19 := by decide
-- Exact permutation and linear-subspace images are separately checked.
theorem perm_bij : ∀ i j : Fin 5, i ≠ j → perm i ≠ perm j := by decide

theorem witness_equivalence : ∀ i : Fin 5, mul scale (frob (s i)) = s19 (perm i) := by decide

theorem V_image : ∀ a c : F3, V19 (mul (mul scale scale) (frob (a,c,0))) := by decide

#print axioms frobenius_b
#print axioms perm_bij
#print axioms witness_equivalence
#print axioms V_image
end QuadraticCliqueSharpThree
