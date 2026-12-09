import Std

/-! Independent backward evaluation of the Stirling-permutation lucky polynomial.
    No mathlib dependency. The analytic interpretation of the ternary state
    recurrence is established in the companion manuscript. -/
namespace StirlingLuck15

structure Jet where
  v : Int
  d : Int
  dd : Int
  deriving Repr, DecidableEq, Inhabited

def zero : Jet := ⟨0, 0, 0⟩
def one : Jet := ⟨1, 0, 0⟩
def add (a b : Jet) : Jet := ⟨a.v+b.v,a.d+b.d,a.dd+b.dd⟩
def mulQ (q : Int) (a : Jet) : Jet := ⟨q*a.v,a.v+q*a.d,2*a.d+q*a.dd⟩

-- Digits represent prefix multiplicities 0, 1, 2.  If a digit is 1,
-- that label is open. Only the largest open label can be closed.
-- An unseen label may be opened precisely when it exceeds all open labels.
def evaluate (n : Nat) (q : Int) : Jet := Id.run do
  let size := 3^n
  let p3 := (List.range n).toArray.map (fun j => 3^j)
  let mut table := Array.replicate size zero
  table := table.set! (size-1) one
  for k in [1:size] do
    let s := size-1-k
    let mut t := s
    let mut c := 0
    let mut top := 0 -- max open label, one-based, or zero if none
    let mut digits : Array Nat := #[]
    let mut free : Array Bool := #[]
    for j in [0:n] do
      let a := t % 3
      t := t / 3
      digits := digits.push a
      free := free.push (c+a == 0)
      c := c+a-1
      if a == 1 then top := j+1
    let mut total := zero
    if top > 0 then
      total := table[s+p3[top-1]!]!
    for j in [top:n] do
      if digits[j]! == 0 then
        let b := table[s+p3[j]!]!
        total := add total (if free[j]! then mulQ q b else b)
    table := table.set! s total
  return table[0]!

-- The integer-only coefficient certificate for the exact counterexample.
def witness : Jet := ⟨-3205757259126715213619198064,
  2270665646131844970806202648, -1790971355038220185350004974⟩

theorem negativeLaguerre : witness.d*witness.d < witness.v*witness.dd := by decide

-- The small arithmetic check is kernel-only. The large finite computation
-- uses Lean's native evaluator (compiler trust, explicitly recorded).
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem exact15 : evaluate 15 (-36) = witness := by native_decide

#print axioms negativeLaguerre
#print axioms exact15
end StirlingLuck15
