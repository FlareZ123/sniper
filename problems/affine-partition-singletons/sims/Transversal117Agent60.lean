import Std

/-! Exact local signed-moment obligations for the seven-line parallel/transversal
    geometry. All field values are literal Fin 13. -/
namespace Transversal117Agent60
abbrev F := Fin 13

-- A unit parallel wing after subtracting a completed unit transversal.
theorem central_unit_impossible : ∀ a b h : F,
    a+b=h → a^2+b^2=h^2+1 → a^3+b^3=h^3 → a^4+b^4=h^4+1 → False := by decide

-- At a heavy x of a triple transversal, the four actual central heights
-- minus the half-pair at ±1 must be the first six moments of a cubic.
def mom (a b c d : F) (j : Nat) : F :=
  a^j+b^j+c^j+d^j-(if j%2=0 then 1 else 0)

def e1 (a b c d : F) := mom a b c d 1
def e2 (a b c d : F) := 7*(e1 a b c d ^ 2 - mom a b c d 2)
def e3 (a b c d : F) := 9*(mom a b c d 3-e1 a b c d * mom a b c d 2+e2 a b c d * mom a b c d 1)

def v4 (a b c d : F) := e1 a b c d * mom a b c d 3-e2 a b c d * mom a b c d 2+e3 a b c d * mom a b c d 1
def v5 (a b c d : F) := e1 a b c d * v4 a b c d-e2 a b c d * mom a b c d 3+e3 a b c d * mom a b c d 2
def v6 (a b c d : F) := e1 a b c d * v5 a b c d-e2 a b c d * v4 a b c d+e3 a b c d * mom a b c d 3

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
set_option synthInstance.maxSize 1000 in
theorem local_split_triple : ∀ a b c d : F, a.val<b.val → b.val<c.val → c.val<d.val →
    mom a b c d 4=v4 a b c d → mom a b c d 5=v5 a b c d → mom a b c d 6=v6 a b c d →
    (a=1 ∧ b=4 ∧ c=5 ∧ d=10) ∨ (a=3 ∧ b=8 ∧ c=9 ∧ d=12) := by decide

-- Check that both survivors really satisfy the six-moment constraints and
-- their virtual cubics split into three distinct field roots.
def elemTriple (a b c : F) : F × F × F := (a+b+c,a*b+a*c+b*c,a*b*c)

theorem first_survivor :
  mom 1 4 5 10 4=v4 1 4 5 10 ∧ mom 1 4 5 10 5=v5 1 4 5 10 ∧ mom 1 4 5 10 6=v6 1 4 5 10 ∧
  (e1 1 4 5 10,e2 1 4 5 10,e3 1 4 5 10)=elemTriple 3 8 9 ∧ e1 1 4 5 10=7 := by decide

theorem second_survivor :
  mom 3 8 9 12 4=v4 3 8 9 12 ∧ mom 3 8 9 12 5=v5 3 8 9 12 ∧ mom 3 8 9 12 6=v6 3 8 9 12 ∧
  (e1 3 8 9 12,e2 3 8 9 12,e3 3 8 9 12)=elemTriple 4 5 10 ∧ e1 3 8 9 12=6 := by decide

-- Both normalized cubic root sums have the same nonzero square.
theorem survivor_square : (7:F)^2=10 ∧ (6:F)^2=10 ∧ (10:F)≠0 := by decide

theorem survivor_invariant :
  e1 1 4 5 10 ^ 2 - 3*e2 1 4 5 10 = 5 ∧
  e1 3 8 9 12 ^ 2 - 3*e2 3 8 9 12 = 5 ∧ (5:F)≠0 := by decide

#print axioms survivor_invariant
#print axioms central_unit_impossible
#print axioms local_split_triple
#print axioms first_survivor
#print axioms second_survivor
#print axioms survivor_square
end Transversal117Agent60
