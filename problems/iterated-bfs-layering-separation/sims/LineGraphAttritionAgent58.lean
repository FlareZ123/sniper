import Std

namespace LineGraphAttritionAgent58

-- A surviving port in a minimum-distance (entry) clique must use an external predecessor.
theorem entry_external {h p : Nat} (hmin : h ≤ p) (hpred : p + 1 = h) : False := by omega

-- The predecessor clique of a nonentry port cannot retain a member in the child sphere.
theorem omitted_part {h dp dz dy : Nat} (hp : dp + 1 = h)
    (hz : dz + 1 = dp) (hy : dy ≤ dz + 1) : dy < h := by omega

-- An exceptional high-high predecessor is likewise impossible for a retained port.
theorem exceptional_not_predecessor {h dp dz dw : Nat} (hp : dp + 1 = h)
    (hz : dz + 1 = dp) (hw : dw ≤ dz + 1) (hs : dw = h) : False := by omega

-- Every descent costs a distinct neighbor; a port of small initial degree cannot survive.
theorem attrition {d lost remaining : Nat} (hd : lost + remaining ≤ d)
    (hr : 1 ≤ remaining) : lost + 1 ≤ d := by omega

theorem port_internal_loss {s t c : Nat} (h : t + 1 ≤ s + c) (hs : 1 ≤ s) : t - c + 1 ≤ s := by omega

-- The concrete beta=7/4 instance: gamma=9/10, so 2 gamma j >= beta (j+1).
theorem beta_margin (j : Nat) (hj : 35 ≤ j) : 36*j ≥ 35*(j+1) := by omega

-- gamma=9/10 and epsilon/2=1/20 give a positive entry event fraction.
theorem many_entry (q qp nonentry entry : Nat) (hpart : qp = nonentry + entry)
    (hlarge : 20*qp > 19*q) (hsmall : 10*nonentry < 9*q) : 20*entry > q := by omega

-- Fixed-good-port counting can be charged only to permanently removed neighbors.
theorem charge_total (entry lost ext : Nat) (he : entry ≤ lost) (hl : lost ≤ ext) : entry ≤ ext := by omega

#print axioms entry_external
#print axioms omitted_part
#print axioms exceptional_not_predecessor
#print axioms attrition
#print axioms port_internal_loss
#print axioms beta_margin
#print axioms many_entry
#print axioms charge_total
end LineGraphAttritionAgent58
