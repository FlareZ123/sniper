import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace UniversalTreeMoments17
abbrev Poly := Array Int

def zeroP (j : Nat) : Poly := Array.replicate (j+1) 0

def addP (a b : Poly) (j : Nat) : Poly := Id.run do
  let mut out := #[]
  for k in [0:j+1] do
    out := out.push (a[k]! + b[k]!)
  return out

def mulP (a b : Poly) (j : Nat) : Poly := Id.run do
  let mut out := #[]
  for k in [0:j+1] do
    let mut s : Int := 0
    for i in [0:k+1] do
      s := s + a[i]! * b[k-i]!
    out := out.push s
  return out

def geom (f : Int) (j : Nat) : Poly := (List.range (j+1)).toArray.map (fun k => f^k)

/-- Ordered binary trees with d leaves, a negative leaves -p and d-a positive leaves q;
    coefficients through degree j of the inverse-node-denominator product. -/
def balancedTree (dmax amax j : Nat) (p q : Int) : Poly := Id.run do
  let mut table : Array (Array Poly) := #[Array.replicate (amax+1) (zeroP j)]
  for d in [1:dmax+1] do
    let mut row := #[]
    for a in [0:amax+1] do
      let f : Int := Int.ofNat d * q - Int.ofNat a * (p+q)
      if a > d then
        row := row.push (zeroP j)
      else if d == 1 then
        row := row.push (geom f j)
      else
        let mut v := zeroP j
        for e in [1:d] do
          for c in [0:a+1] do
            if c <= e && a-c <= d-e then
              v := addP v (mulP table[e]![c]! table[d-e]![a-c]! j) j
        row := row.push (mulP v (geom f j) j)
    table := table.push row
  return table[dmax]![amax]!

theorem pair_coeff : balancedTree 2 1 6 1 1 = #[2,0,2,0,2,0,2] := by decide +kernel
theorem triple_coeff : balancedTree 3 1 6 2 1 = #[6,0,30,0,126,0,510] := by decide +kernel
theorem four_coeff : balancedTree 4 2 6 1 1 = #[30,0,140,0,546,0,2112] := by decide +kernel
theorem six_coeff : balancedTree 6 3 6 1 1 = #[840,0,9240,0,80080,0,674960] := by decide +kernel

theorem quartic_system :
  15 * ((-2 : Int)*2 + 7*4) = 360 ∧
  63 * ((-2 : Int)*4 + 7*16) * 5 = 91*360 := by decide +kernel

theorem sextic_system :
  105 * ((24 : Int)*2-90*4+8*0+93*8) = 45360 ∧
  693 * ((24 : Int)*4-90*16+8*0+93*64) * 5 = 352*45360 ∧
  2145 * ((24 : Int)*6-90*36+8*0+93*216) * 21 = 16874*45360 ∧
  315 * ((24 : Int)*66-90*108+8*36+93*216) = 85*45360 := by decide +kernel

#print axioms pair_coeff
#print axioms triple_coeff
#print axioms four_coeff
#print axioms six_coeff
#print axioms quartic_system
#print axioms sextic_system
end UniversalTreeMoments17
