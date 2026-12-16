import Std

namespace TraceClass50

-- The inner insertion count, with d before c, obtained by summing
-- v+2-u over u=0,...,j. We use doubled counts to avoid fractions.
def slots (v : Int) : Nat → Int
  | 0 => v+2
  | j+1 => slots v j + (v+2-(j+1 : Nat))

theorem slots_formula (v : Int) (j : Nat) :
    2 * slots v j = 2*((j : Int)+1)*(v+2)-(j : Int)*((j : Int)+1) := by
  induction j with
  | zero => simp [slots]
  | succ j ih =>
    simp only [slots, Int.natCast_succ]
    grind

-- Sum over gap j=1,...,k, and v=2h-l,...,2h-1.
def inner (v : Int) : Nat → Int
  | 0 => 0
  | k+1 => inner v k + slots v (k+1)

theorem inner_formula (v : Int) (k : Nat) :
    6 * inner v k = 3*(k : Int)*((k : Int)+3)*(v+2) - (k : Int)*((k : Int)+1)*((k : Int)+2) := by
  induction k with
  | zero => simp [inner]
  | succ k ih =>
    simp only [inner, Int.natCast_succ]
    have hs := slots_formula v (k+1)
    simp only [Int.natCast_succ] at hs
    grind

def total (h : Int) (k : Nat) : Nat → Int
  | 0 => 0
  | l+1 => total h k l + inner (2*h-(l+1 : Nat)) k

theorem total_formula (h : Int) (k l : Nat) :
    12 * total h k l = 3*(k : Int)*((k : Int)+3)*(l : Int)*(4*h-(l : Int)+3) -
      2*(l : Int)*(k : Int)*((k : Int)+1)*((k : Int)+2) := by
  induction l with
  | zero => simp [total]
  | succ l ih =>
    simp only [total, Int.natCast_succ]
    have hi := inner_formula (2*h-(l+1 : Nat)) k
    simp only [Int.natCast_succ] at hi
    grind

-- Clearing the Catalan convolution denominators in the final coefficient.
theorem catalan_simplify (h : Int) :
    32*(h+1)*(h+2)*(h+3)*(h+4) - 16*(h+2)*(h+3)*(h+4) -
      18*(2*h+1)*(h+3)*(h+4) - 30*(2*h+1)*(h+1)*(h+4) -
      16*(2*h+1)*(2*h+3)*(h+1) = 4*h*(2*h+1)*(2*h+3)*(2*h+5) := by
  grind

end TraceClass50

#print axioms TraceClass50.slots_formula
#print axioms TraceClass50.inner_formula
#print axioms TraceClass50.total_formula

#print axioms TraceClass50.catalan_simplify
