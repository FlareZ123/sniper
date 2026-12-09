import Std
namespace DualLoss4
theorem dual_loss_bound (D score target M used budget loss : Int)
    (hD : 0 ≤ D) (hs : target ≤ score) (hb : used ≤ budget)
    (hl : loss = M - D*score + used) :
    loss ≤ M - D*target + budget := by
  have h := Int.mul_le_mul_of_nonneg_left hs hD
  omega
theorem sum_floor_le (q : Nat) (hq : 0 < q) (L : List Nat) :
    (L.map (fun x => x/q)).sum ≤ L.sum/q := by
  induction L with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [Nat.add_div hq]
    omega
theorem rounded_budget (q B : Nat) (hq : 0 < q) (L : List Nat)
    (h : L.sum ≤ B) : (L.map (fun x => x/q)).sum ≤ B/q :=
  Nat.le_trans (sum_floor_le q hq L) (Nat.div_le_div_right h)
theorem capped_add (cap a b : Nat) :
    min cap (min cap a + min cap b) = min cap (a+b) := by
  omega
theorem threshold_merge (cap a b s t : Nat)
    (hs : s ≤ min cap a) (ht : t ≤ min cap b) :
    min cap (s+t) ≤ min cap (a+b) := by omega
theorem attainable_merge (cap a b : Nat) (L R : List Nat)
    (ha : min cap a ∈ L) (hb : min cap b ∈ R) :
    min cap (a+b) ∈ (L.flatMap (fun x => R.map (fun y => min cap (x+y)))) := by
  apply List.mem_flatMap.mpr
  refine ⟨min cap a,ha,?_⟩
  apply List.mem_map.mpr
  exact ⟨min cap b,hb,capped_add cap a b⟩
#print axioms dual_loss_bound
#print axioms sum_floor_le
#print axioms rounded_budget
#print axioms capped_add
#print axioms threshold_merge
#print axioms attainable_merge
end DualLoss4
