import Std

namespace OrderNine50

def F (m : Nat) : Nat := 1 + (m+1)*(m+1)/4
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1+(b-r)*(F t-1)+r*(F (t+1)-1)
def g (a : Nat) : Nat := max (9-F a) 3

-- All five origin cases; the extraction never costs more than sixteen terms.
theorem origin_cost : ([0,1,2,3,4] : List Nat).all
    (fun a => a+2*g a <= 16 && g a >= 3 &&
      max (a-1) 0 + g a - 1 <= 7) = true := by decide +kernel

-- The small lifted orders are settled without any group-order enumeration.
theorem small_payments : (List.range 17).all (fun i =>
  let m := 47+i
  9*(Q (m-21) 3+1) >= F m &&
  27*(m-24) >= F m && 45*(m-27) >= F m) = true := by decide +kernel

-- A second exact check of the real-variable concavity argument: if z<q,
-- the cardinality bound forces a+1 >= m-q-13, contradicting origin saturation.
def highRow (m q : Nat) : Bool :=
  if 3<=q && 126*q <= (m+1)*(m+1) then
    (m-q-13)*(m-q-13)*q >= (m+1)*(m+1)
  else true

theorem high_rows : (List.range 17).all (fun i =>
    (List.range 33).all (highRow (47+i))) = true := by decide +kernel

theorem high_lift_full (m q a z : Nat)
    (hm : 47<=m) (hm' : m<=63) (hq : 3<=q)
    (hqh : 126*q <= (m+1)*(m+1))
    (ha : (a+1)*(a+1)*q < (m+1)*(m+1))
    (hz : m <= a+z+15) : q<=z := by
  have hx : (m+1)*(m+1) <= 64*64 := Nat.mul_le_mul (by omega) (by omega)
  have hq' : q<33 := by omega
  have hi : m-47 < 17 := by omega
  have hmi : 47+(m-47)=m := by omega
  have hh : highRow m q = true := by
    have outer := List.all_eq_true.mp high_rows (m-47) (List.mem_range.mpr hi)
    rw [hmi] at outer
    exact List.all_eq_true.mp outer q (List.mem_range.mpr hq')
  simp [highRow, hq, hqh] at hh
  by_cases hn : q <= z
  · exact hn
  · have hab : m-q-13 <= a+1 := by omega
    have hmul := Nat.mul_le_mul_right q (Nat.mul_le_mul hab hab)
    omega

#print axioms origin_cost
#print axioms small_payments
#print axioms high_rows
#print axioms high_lift_full
end OrderNine50
