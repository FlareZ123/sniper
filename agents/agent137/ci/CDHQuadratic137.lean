import Std
namespace CDHQuadratic137

/- All fractions are nonnegative and represented by unreduced natural pairs.
   The prose proof establishes that the subtractions in these expressions
   have nonnegative results and all divisors are positive. -/
structure F where
  num : Nat
  den : Nat

def q (a b : Nat) : F := ⟨a,b⟩
def add (a b : F) : F := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def mul (a b : F) : F := q (a.num*b.num) (a.den*b.den)
def sub (a b : F) : F := q (a.num*b.den-b.num*a.den) (a.den*b.den)
def div (a b : F) : F := q (a.num*b.den) (a.den*b.num)
def pow (a : F) (k : Nat) : F := q (a.num^k) (a.den^k)
def lt (a b : F) : Prop := a.num*b.den < b.num*a.den
local infixl:65 " +q " => add
local infixl:65 " -q " => sub
local infixl:70 " *q " => mul
local infixl:70 " /q " => div
local infixr:80 " ^q " => pow
local infix:50 " <q " => lt

def p := q 157 50
def h := q 22 7
def jLower := q 255237256 1000000000
def one := q 1 1
def expLower (x : F) := one +q x^q 2 /q q 2 1 -q x -q x^q 3 /q q 6 1
def aLower (u : F) := (one -q u^q 2) /q (one +q u^q 2)^q 3 *q expLower (h *q u)
def lLower := aLower (q 1 8) *q q 3 8 +q aLower (q 1 4) *q q 5 24
def lUpper := one -q p /q q 4 1 +q h^q 2 /q q 18 1 +q one /q (q 27 1 *q p^q 2)
def dLower := p /q q 8 1 +q p^q 3 /q q 32 1 +q (p^q 2 /q q 4 1 -q q 1 2) *q jLower +q lLower -q (h /q q 4 1 +q one /q p) /q p^q 2
def dUpper := h /q q 8 1 +q h^q 3 /q q 32 1 +q (h^q 2 /q q 4 1 -q q 1 2) /q p +q lUpper

theorem l_lower : q 3 10 <q lLower := by unfold lt; decide
theorem l_upper : lUpper <q q 4 5 := by unfold lt; decide
theorem d_lower : q 41 20 <q dLower := by unfold lt; decide
theorem d_upper : dUpper <q q 69 25 := by unfold lt; decide
#print axioms l_lower
#print axioms l_upper
#print axioms d_lower
#print axioms d_upper
end CDHQuadratic137
