import Std

namespace ShiftedLC87

theorem a_gap (u h t : Int) :
    (u + t) * (u + h + 1) - u * (u + h + t + 1) = t * (h + 1) := by
  grind

theorem b_gap (i h t : Int) :
    (t - i + 1) * (i + h + 1) - i * (t - i - h) = (t + 1) * (h + 1) := by
  grind

theorem falling_gap (a b c i : Int) :
    a*c*(b-i)^2 - b^2*(a-i)*(c-i) =
      i*(b^2*(a+c)-2*a*b*c) + i^2*(a*c-b^2) := by
  grind

theorem falling_gap_rearranged (a b c i : Int) :
    a*c*(b-i)^2 - b^2*(a-i)*(c-i) =
      i*(c*(b-a)^2 + (a-i)*(b^2-a*c)) := by
  grind

def rise (x n : Nat) : Nat := (List.range n).foldl (fun p j => p * (x+j)) 1
def fac (n : Nat) : Nat := rise 1 n
def choose (n k : Nat) : Nat := if k ≤ n then rise (n-k+1) k / fac k else 0

def direct (t d k : Nat) : Bool :=
  let E := t*(d-1)
  let W := t*d+1
  let x := (k+t)^d
  let y := W*k^d
  let a := k*(k+t+1)
  decide (W*(k+1)^d ≤ (k+1+t)^d ∧
    a^d*x*x*(k+1)*(E-k+1) ≤ (a+t)^d*(x-y)^2*k*(E-k))

def maxFrac (a b : Nat × Nat) : Nat × Nat :=
  if a.1*b.2 ≥ b.1*a.2 then a else b

def delta (t k : Nat) : Nat × Nat :=
  let b := maxFrac (4*(t+1),(t+2)^2) (1,k+1)
  maxFrac (t*b.1,2*(k+t)*(k+1)*b.2) (2*t,(k+t)*(k+2)^2)

def corr (t c E k parity : Nat) : Nat × Nat := Id.run do
  let mut best : Option Nat := none
  for j in [0:t+1] do
    if j%2 == parity && j ≤ k then
      let i := k-j
      if i ≤ E-t && c ≤ choose (i+t) t && c ≤ choose (E-i) t then
        let p := rise (k+1) (t-j) * rise (E-k+1) j
        best := some (match best with | none => p | some b => min p b)
  return match best with | none => (0,1) | some p => (c*fac t,p)

def central (t d k : Nat) : Bool :=
  let c := d-1
  let E := t*c
  let (r,R) := corr t c E k 0
  let (u,U) := corr t c E (k-1) 1
  let (v,V) := corr t c E (k+1) 1
  let (g,G) := delta t k
  decide (r < R ∧
    (G-g)*(U+u)*(V+v)*R^2 ≤ (R-r)^2*G*U*V)

def coarseC (t k : Nat) : Nat :=
  let (g,G) := delta t k
  g * (rise k (t/2))^2 / (4*G*fac t)

def step (t d : Nat) (h : Array Nat) : Array Nat × Bool := Id.run do
  let c := d-1
  let E := t*c
  let mut out := Array.replicate (E+1) 0
  let mut ok := true
  let b := (List.range (t+1)).toArray.map (choose t)
  for i in [0:h.size] do
    let v := h[i]!
    if v != 0 then
      for j in [0:t+1] do
        let p := choose (i+t) (t-j) * choose (E-i) j
        let q := c*b[j]!
        if j%2 == 0 && p < q then ok := false
        let K := if j%2 == 0 then p-q else p+q
        out := out.modify (i+j) (· + v*K)
  return (out.map (· / d), ok && out.all (fun x => x%d == 0))

def polys (t D : Nat) : Array (Array Nat) × Bool := Id.run do
  let mut out := #[#[], #[1]]
  let mut h := #[1]
  let mut ok := true
  for d in [2:D+1] do
    let (hnew,yes) := step t d h
    h := hnew
    ok := ok && yes
    out := out.push h
  return (out,ok)

def actual (t d k : Nat) (h : Array Nat) : Bool :=
  let E := t*(d-1)
  decide (h[k-1]!*h[k+1]!*(k+1)*(E-k+1) ≤ h[k]!^2*k*(E-k))

theorem base_arithmetic :
  direct 18 3 2 = true ∧ direct 18 3 3 = true ∧
  direct 18 4 2 = true ∧ direct 18 4 3 = true ∧
  direct 18 4 4 = true ∧ direct 18 4 5 = true ∧
  384*19^2*fac 18 ≤ 18^17 ∧
  128*8^2*7^2 ≤ 18*choose 23 5 ∧
  28*8^2 ≤ choose 23 5 ∧
  8*6^2 ≤ choose 21 3 ∧
  32*20^2 ≤ choose 18 9 ∧
  8*37^12*fac 12 ≤ 35*1024^9 := by decide

-- The search is only an optimization: finiteOne checks the returned
-- direct boundary, so the certificate does not trust binary search.
def directCut (t k lo cap : Nat) : Nat := Id.run do
  let mut a := lo
  let mut b := min cap (lo+1)
  for _ in [0:32] do
    if b == cap || direct t b k then break
    a := b+1
    b := min cap (max (b+1) (2*b))
  if !direct t b k then return cap+1
  for _ in [0:32] do
    if a ≥ b then break
    let m := (a+b)/2
    if direct t m k then b := m else a := m+1
  return a

def finiteOne (t K Dmax : Nat) : Bool := Id.run do
  let (h,ok) := polys t Dmax
  if !ok then return false
  for k in [2:K] do
    let lo := max 3 ((2*k+t-1)/t+1)
    let hi := choose (t+k-1) t
    if lo ≤ hi then
      let cap := min hi (max lo (max 4 (max ((32*(k+1)^2+t-1)/t) ((4*(k+t+1)+t-1)/t))))
      let D := directCut t k lo cap
      if !(lo ≤ D && D ≤ hi+1 && (D == hi+1 || direct t D k)) then return false
      let start := max lo (coarseC t k+2)
      for d in [start:D] do
        if !central t d k then
          if d > Dmax || !actual t d k h[d]! then return false
  return true

-- Explicit native_decide trust boundary; not an end-to-end kernel-only
-- formalization. Independent exact Python implementation also supplied.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_six_to_sixteen :
  finiteOne 6 251 8 = true ∧ finiteOne 8 40 1 = true ∧
  finiteOne 10 24 1 = true ∧ finiteOne 12 20 1 = true ∧
  finiteOne 14 18 1 = true ∧ finiteOne 16 17 1 = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_four : finiteOne 4 1024 321 = true := by native_decide

#print axioms a_gap
#print axioms b_gap
#print axioms falling_gap_rearranged
#print axioms base_arithmetic
#print axioms small_six_to_sixteen
#print axioms small_four

end ShiftedLC87
