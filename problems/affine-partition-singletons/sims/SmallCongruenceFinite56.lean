import Lean

namespace SmallCongruenceFinite56

def good (m l : Nat) : Bool :=
  if m < 2 || l < 1 || l > m then true else
  let q := m*m+1
  let n := m-l
  let B := l*(m-1)+l*(l-1)/2
  let M := m+l-2
  if q > B+n+1 then true else
  let R := q-n-1
  let C := (B+q*M)/R
  let H := C*B*(B-1)/(R*(R-l))
  let P := n*q+B
  let D := n+1+C+(if n=0 then q else m)
  H<q && D*P*(P-1) < q*(q-H)*(q-1)*(q-2)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_gap : ∀ m l : Fin 32, good m.val l.val = true := by decide
#print axioms finite_gap
end SmallCongruenceFinite56
