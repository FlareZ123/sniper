import Lean

namespace TerminalGridAgent67

def pascal (n : Nat) : Array (Array Int) := Id.run do
  let mut rows : Array (Array Int) := #[#[1]]
  for i in [1:n+1] do
    let prev := rows[i-1]!
    let mut row := #[1]
    for j in [1:i] do
      row := row.push (prev[j-1]! + prev[j]!)
    row := row.push 1
    rows := rows.push row
  return rows

def fallingScaled (p q : Int) (n : Nat) : Array Int := Id.run do
  let mut v := #[1]
  for j in [1:n+1] do
    v := v.push (v[j-1]! * (p - (Int.ofNat (j-1))*q))
  return v

-- Exactly m! q^m times the constant of the diagonal transfer (analytic bridge in manuscript).
def diagonalScaled (tail : List Nat) (p q : Int) : Int := Id.run do
  let m := tail.foldl (· + ·) 0
  let c := pascal m
  let mut f : Array Int := #[1]
  for j in [1:m+1] do
    f := f.push (f[j-1]! * (Int.ofNat j) * (p-q))
  let mut s := 0
  for r in tail do
    let g := fallingScaled ((Int.ofNat r)*p) q (f.size-1)
    let mut h : Array Int := #[]
    for j in [0:f.size-r] do
      let mut w := 0
      for k in [0:r+j+1] do
        w := w + f[k]! * g[r+j-k]! * c[s+r+j]![r+j-k]!
      h := h.push w
    f := h
    s := s+r
  return f[0]!

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem diagonalGridFails31 :
  diagonalScaled [2,22,1,1,1,1,1,1,1] 3 31 =
  -7881306141788483359792408966227797288441369422270146993123234938880000000 := by decide +kernel

theorem secondMomentBound (T D : Int) (h : 2*T <= T + 1 + 2*D) : T <= 1+2*D := by omega

theorem halfIndex (d : Nat) (h : 2 <= d) :
    1 <= (d+1)/2 ∧ (d+1)/2 < d ∧ d <= 2*((d+1)/2) := by omega

theorem halfIndexFiber (d e : Nat) (h : (d+1)/2 = (e+1)/2) :
    d <= e+1 ∧ e <= d+1 := by omega

theorem quadraticConstant (m : Nat) (hm : 2 <= m) :
    2*m*(m+1)+6*m <= 6*m*m := by
  have h := Nat.mul_le_mul_right m hm
  simp [Nat.mul_add, Nat.mul_assoc] at *
  omega

#print axioms diagonalGridFails31
#print axioms secondMomentBound
#print axioms halfIndex
#print axioms halfIndexFiber
#print axioms quadraticConstant
end TerminalGridAgent67
