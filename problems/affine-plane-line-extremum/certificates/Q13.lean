import Std

namespace AffineExtremumQ13

-- The variables a,b,t,d,e,u,v,w count points of types
-- 49, 58, 67, 337, 346, 355, 445, 3334, respectively.
-- n3,...,n9 count projected lines of each weight.
def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def candidate (n3 n4 n5 n6 n7 n8 n9 : Nat) : Bool := Id.run do
  let C := 3*n3+4*n4+5*n5+6*n6+7*n7+8*n8+9*n9
  if C > 156 then return false
  let a := 13*n9
  let b := 13*n8
  -- Eliminating v and w from the three light-weight incidence equations.
  let num : Int := 13*(n3 : Int)-26*(n7 : Int)+26*(n6 : Int)-39*(n4 : Int)+3*(a : Int)+6*(13*(n5 : Int)-(b : Int))
  if num < 0 || num % 13 != 0 then return false
  let u := (num / 13).toNat
  if b+2*u > 13*n5 then return false
  let v := 13*n5-b-2*u
  for t in List.range (min (13*n6) (13*n7)+1) do
    let d := 13*n7-t
    let e := 13*n6-t
    if a+e+2*v <= 13*n4 then
      let w := 13*n4-a-e-2*v
      -- Redundant direct incidence equations and total point count.
      if 2*d+e+u+3*w == 13*n3 && a+e+2*v+w == 13*n4 && b+2*u+v == 13*n5 &&
          t+e == 13*n6 && t+d == 13*n7 && a+b+t+d+e+u+v+w == C &&
          a+b+t > 0 && d+e+u+v+w > 0 &&
          d+3*w <= choose2 n3 && e+3*w <= n3*n4 && 2*u <= n3*n5 && e <= n3*n6 && 2*d <= n3*n7 &&
          v <= choose2 n4 && 2*v <= n4*n5 && e <= n4*n6 && a <= n4*n9 &&
          u <= choose2 n5 && b <= n5*n8 && t <= n6*n7 then
        return true
  return false

def search : Bool := Id.run do
  for n3 in List.range (156/3+1) do
    let r3 := 156-3*n3
    for n4 in List.range (r3/4+1) do
      let r4 := r3-4*n4
      for n5 in List.range (r4/5+1) do
        let r5 := r4-5*n5
        for n6 in List.range (r5/6+1) do
          let r6 := r5-6*n6
          for n7 in List.range (r6/7+1) do
            let r7 := r6-7*n7
            for n8 in List.range (r7/8+1) do
              if n8 == 0 || n5 >= 13 then
                let r8 := r7-8*n8
                for n9 in List.range (r8/9+1) do
                  if n9 == 0 || n4 >= 13 then
                    if candidate n3 n4 n5 n6 n7 n8 n9 then return true
  return false

set_option maxHeartbeats 0 in
theorem no_weight_profile : search = false := by native_decide

#print axioms no_weight_profile
end AffineExtremumQ13
