import Std
namespace TradeDual18

-- Elementary weighted signed sum bound, used after adding view potentials.
theorem weighted_abs (xs : List (Int × Int)) (B : Nat)
    (h : ∀ x ∈ xs, x.2.natAbs ≤ B) :
    ((xs.map fun (x : Int × Int) => x.1*x.2).sum).natAbs ≤ B*(xs.map fun (x : Int × Int) => x.1.natAbs).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y.2.natAbs ≤ B := fun y hy => h y (by simp [hy])
    simp only [List.map_cons, List.sum_cons]
    calc
      _ ≤ (x.1*x.2).natAbs + ((xs.map fun (x : Int × Int) => x.1*x.2).sum).natAbs := Int.natAbs_add_le _ _
      _ ≤ x.1.natAbs * B + B*(xs.map fun (x : Int × Int) => x.1.natAbs).sum := by
        rw [Int.natAbs_mul]
        exact Nat.add_le_add (Nat.mul_le_mul_left _ hx) (ih ht)
      _ = _ := by rw [Nat.mul_add, Nat.mul_comm x.1.natAbs B]

theorem triangleBound (L : Nat) (h : 5 * 46 * 3 ≤ 23 * L) : 30 ≤ L := by omega
theorem fourCycleBound (L : Nat) (h : 9 * 46 * 4 ≤ 46 * L) : 36 ≤ L := by omega
theorem fiveCycleBound (L : Nat) (h : 8 * 46 * 5 ≤ 46 * L) : 40 ≤ L := by omega
#print axioms weighted_abs
#print axioms triangleBound
#print axioms fourCycleBound
#print axioms fiveCycleBound
end TradeDual18
