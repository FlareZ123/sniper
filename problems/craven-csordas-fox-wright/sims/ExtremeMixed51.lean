import Std
/-! Exact arithmetic certificate for the extreme mixed-slope cosine estimate.
All divisions in the bin sum are outward rounded integer divisions.
The analytic inequalities connecting these to the integral are in the manuscript.
-/
namespace ExtremeMixed51

def fac (n : Nat) : Nat := (List.range n).foldl (fun acc i => acc * (i+1)) 1

def tayNum (j n k : Nat) : Nat :=
  (List.range (k+1)).foldl
    (fun acc i => acc + j^i * n^(k-i) * (fac k / fac i)) 0

def tayDen (n k : Nat) : Nat := n^k * fac k

def box (j : Nat) : Nat :=
  let n := 40
  let t1 := tayNum j (6*n) 8
  let d1 := tayDen (6*n) 8
  let t2 := tayNum (j+1) n 20
  let d2 := tayDen n 20
  let b := t2-d2
  let num := d1*b*(j+1) + 2*t1*d2*(j+1) - 2*t1*b*n
  let den := 2*t1*b*(j+1)*j
  (1000000000*num+den-1)/den

def total : Nat := (List.range 360).foldl (fun a i => a + box (i+40)) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_box_sum : total = 38059684 := by decide

theorem integral_margin :
    (38059684 : Nat)*288*1000 + 1000000000*1000 <
      42*288*1000000000 := by decide

theorem tail_exp_five_thirds :
    tayNum 5 3 6 * 5 > 26 * tayDen 3 6 := by decide

theorem tail_exp_ten : tayNum 10 1 5 > 1001 * tayDen 1 5 := by decide

theorem absolute_mass_margin :
    (283 : Nat)*100 < 11*2625 := by decide

theorem norm_margin :
    (190531 : Nat)*9 < 25*69500 := by decide

theorem density_margin :
    (800 : Nat)*384 < 5*84681 := by decide

theorem endpoint_ratio_identity (u : Rat) :
    (3*u/2-5/16)^2 - (2*u^2-1) =
      (u-15/8)^2/4 + 7/32 := by grind

#print axioms exact_box_sum
#print axioms integral_margin
#print axioms tail_exp_five_thirds
#print axioms tail_exp_ten
#print axioms absolute_mass_margin
#print axioms norm_margin
#print axioms density_margin
#print axioms endpoint_ratio_identity
end ExtremeMixed51
