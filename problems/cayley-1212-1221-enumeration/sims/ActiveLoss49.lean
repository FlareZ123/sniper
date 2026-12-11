import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ActiveLoss49

-- The exact sum of private gap sizes changes by two minus the loss.
theorem left_step_total (i j d : Nat) (h : d < j) :
    i + 2 + (j-d) = i+j+2-d := by omega

theorem right_step_total (i j d : Nat) (h : d < i) :
    (i-d) + (j+2) = i+j+2-d := by omega

def finalTotal (s : Int) : List Int -> Int
  | [] => s
  | d :: ds => finalTotal (s+2-d) ds

theorem final_total (s : Int) (ds : List Int) :
    finalTotal s ds = s + 2 * (ds.length : Int) - ds.sum := by
  induction ds generalizing s with
  | nil => simp [finalTotal]
  | cons d ds ih => simp [finalTotal, ih]; omega

-- Equal per-side counts and equal total losses preserve imbalance.
theorem balanced_update (i j n loss : Int) :
    (i + 2*n-loss) - (j + 2*n-loss) = i-j := by omega

-- Recurrence for no intermediate merge, with loss bound D.
def paths (D : Nat) (m : Nat) (i j : Nat) : Nat :=
  match m with
  | 0 => i*j
  | m+1 =>
    i * ((List.range (min j (D+1))).map (fun d => paths D m (i+2) (j-d))).sum +
    j * ((List.range (min i (D+1))).map (fun d => paths D m (i-d) (j+2))).sum

theorem top0 : 2*paths 10 0 1 1 = 2 := by decide
theorem top1 : 2*paths 10 1 1 1 = 12 := by decide
theorem top2 : 2*paths 10 2 1 1 = 132 := by decide
theorem top3 : 2*paths 10 3 1 1 = 2184 := by decide
theorem top4 : 2*paths 10 4 1 1 = 48844 := by decide

#print axioms left_step_total
#print axioms right_step_total
#print axioms final_total
#print axioms balanced_update
#print axioms top0
#print axioms top1
#print axioms top2
#print axioms top3
#print axioms top4

end ActiveLoss49
