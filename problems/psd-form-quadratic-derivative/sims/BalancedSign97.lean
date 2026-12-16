import Std

namespace BalancedSign97

theorem sharp_reserve : (5632 : Int) - 8*1216 + 16*8*35 = 3*128 := by decide
theorem sharp_cost : (16 : Nat)*7 = 7*(7+9) := by decide
theorem sparse_relation : ([(1 : Nat),2,3]).all (fun d =>
  (4 : Int)*((2 : Int)^d) - 6*((4 : Int)^d) + 4*((6 : Int)^d) - (8 : Int)^d == 0) = true := by decide
theorem uniform_positive : ([(4 : Int),58,4,2]).all (fun x => x > 0) = true := by decide
theorem invariant_columns_rank : (2 : Int)*(16*216-36*64)-4*(4*216-36*8)+6*(4*64-16*8)=768 := by decide

def mom7 (a : List Nat) : Int := if a.all (fun e => e % 2 == 0) then 7 else -1

def row7 (a : List Nat) : Int := Id.run do
  let d : Int := Int.ofNat ((a.map (fun x => x*(x-1))).sum)
  let mut out := (7*d-18)*mom7 a
  for i in [:a.length] do
    for j in [i+1:a.length] do
      let b := (a.set i (a[i]!+1)).set j (a[j]!+1)
      out := out - 2*Int.ofNat (a[i]!*a[j]!)*mom7 b
  return out

theorem lower_support_rows :
  ([[6],[5,1],[4,2],[3,3],[4,1,1],[3,2,1],[2,2,2]].map row7) =
  [1344,-192,576,-192,-64,-64,192] := by decide +kernel
theorem six_support (m : Int) : -18*m-2*(7-2*m) = -2*(7+7*m) := by omega
theorem five_support : -4*(3 : Int)+12=0 := by decide
theorem four_odd (m : Int) : (7*6-18)*m + 24 = 24*(m+1) := by omega
theorem four_two_odd (m : Int) : -10 - 2*(4*m-8+7) = -8*(m+1) := by omega

#print axioms sharp_reserve
#print axioms sharp_cost
#print axioms sparse_relation
#print axioms uniform_positive
#print axioms invariant_columns_rank
#print axioms lower_support_rows
#print axioms six_support
#print axioms five_support
#print axioms four_odd
#print axioms four_two_odd

end BalancedSign97
