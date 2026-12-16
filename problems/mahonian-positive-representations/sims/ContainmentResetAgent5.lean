import Std

namespace ContainmentResetAgent5

abbrev Cat := Fin 3

def out (a : Cat) : Nat := if a.val = 1 then 0 else 1
def same (a b : Cat) : Nat := if a = b && a.val != 1 then 1 else 0

-- Four times q29 for the varying earlier edge / varying later edge.
def early (a b : Cat) : Nat := 2 - out a - out b + 4 * same a b
def late (a b : Cat) : Nat := out a + out b + 2 * same a b

theorem early_symmetric : forall a b : Cat, early a b = early b a := by decide

theorem early_outward_up : forall a b : Cat, a <= b -> early a 2 <= early a b := by decide

theorem early_outward_down : forall a b : Cat, b <= a -> early a 0 <= early a b := by decide

theorem early_extremes : early 0 2 = 0 /\ early 2 0 = 0 := by decide

theorem out_bound : forall a : Cat, out a <= 1 := by decide

theorem late_endpoints (a b : Cat) : out a + out b <= late a b := by
  unfold late
  omega

theorem late_middle : forall a c v : Cat, out c = 0 ->
    late a c + late c v = out a + out v := by decide

theorem late_bridge_bound : forall a c v : Cat,
    late a c + late c v <= out a + out v + 6 := by decide

-- Median outside the interval implies at least four outside tail values.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem median_outside : forall r1 r2 r3 r4 r5 r6 r7 : Cat,
    r1 <= r2 -> r2 <= r3 -> r3 <= r4 -> r4 <= r5 -> r5 <= r6 -> r6 <= r7 ->
    out r4 ≠ 0 ->
    4 <= out r1 + out r2 + out r3 + out r4 + out r5 + out r6 + out r7 := by decide

-- Actual tail in temporal order; only its outside cardinality is needed.
theorem suffix_reset (a t1 t2 t3 t4 t5 t6 t7 c u v : Cat)
    (hmedian : out c ≠ 0 ->
      4 <= out t1 + out t2 + out t3 + out t4 + out t5 + out t6 + out t7) :
    late a c + late c v <= late a t1 + late t1 t2 + late t2 t3 +
      late t3 t4 + late t4 t5 + late t5 t6 + late t6 t7 + late u v := by
  have h1 := late_endpoints a t1
  have h2 := late_endpoints t1 t2
  have h3 := late_endpoints t2 t3
  have h4 := late_endpoints t3 t4
  have h5 := late_endpoints t4 t5
  have h6 := late_endpoints t5 t6
  have h7 := late_endpoints t6 t7
  have h8 := late_endpoints u v
  have ht := out_bound t7
  by_cases hc : out c = 0
  · have hm := late_middle a c v hc
    omega
  · have hm := hmedian hc
    have hb := late_bridge_bound a c v
    omega

-- High-start charge after all low-run original pairs have been allocated.
theorem charge (J S H loss D s C : Nat)
    (hJ : J + loss >= S + H) (hH : 2 * H >= D * s)
    (hloss : loss <= C * s) (hD : 2 * C <= D) : J >= S := by
  have hd : (2 * C) * s <= D * s := Nat.mul_le_mul_right s hD
  rw [Nat.mul_assoc] at hd
  omega

#print axioms early_outward_up
#print axioms early_outward_down
#print axioms median_outside
#print axioms suffix_reset
#print axioms charge
end ContainmentResetAgent5
