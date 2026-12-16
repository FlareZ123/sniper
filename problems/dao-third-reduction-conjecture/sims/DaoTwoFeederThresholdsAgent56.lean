import Std

/-! Order inequalities in the feeder construction. This does not formalize the rings,
    marked torsion module, dual idealization, or the approximation lemmas. -/
namespace DaoTwoFeederThresholdsAgent56

def ray (k a : Nat) : Nat := k - a + 1
def rayColon (k a : Nat) : Nat := max (k - a) 1
def dual (k L a : Nat) : Nat := k + a - L + 1
def dualColon (k L a : Nat) : Nat := max (k + a - L) 1
def feeder (k : Nat) : Nat := max (k - 2) 1

theorem feeder_eq (k : Nat) : feeder k = k - 3 + 1 := by
  unfold feeder
  omega

theorem feeder_bound (k : Nat) (hk : 2 ≤ k) : feeder k ≤ k - 1 := by
  unfold feeder
  omega

theorem base_parameters (k a : Nat) : ray k a ≤ rayColon k a + 1 := by
  unfold ray rayColon
  omega

theorem base_ray (k a j : Nat) (hj : 1 ≤ j) : ray k (a+j) ≤ rayColon k a := by
  unfold ray rayColon
  omega

theorem base_terminal (k L a : Nat) (ha : a < L) :
    ray k L ≤ rayColon k a := by
  unfold ray rayColon
  omega

theorem dual_max (k L a : Nat) (hk : 1 ≤ k) (ha : a < L) : dual k L a ≤ k := by
  unfold dual
  omega

theorem dual_base_action (k L a j : Nat) (haj : a+j < L) :
    dual k L a ≤ rayColon k j := by
  unfold dual rayColon
  omega

theorem dual_terminal_action (k L j : Nat) (hj : j ≤ L) :
    dual k L (L-j) ≤ rayColon k j + 1 := by
  unfold dual rayColon
  omega

theorem dual_descent (k L a j : Nat) (hj : 1 ≤ j) (hja : j ≤ a) :
    dual k L (a-j) ≤ dualColon k L a := by
  unfold dual dualColon
  omega

theorem dual_param (k L a : Nat) : dual k L a ≤ dualColon k L a + 1 := by
  unfold dual dualColon
  omega

theorem dual_zero (k L : Nat) (hL : 3 ≤ L) : dual k L 0 ≤ feeder k := by
  unfold dual feeder
  omega

theorem dual_one (k L : Nat) (hk : 2 ≤ k) (hL : 3 ≤ L) :
    dual k L 1 ≤ k - 1 := by
  unfold dual
  omega

theorem feeder_two (k : Nat) (hk : 2 ≤ k) :
    rayColon k 2 = feeder k ∧ k - 1 ≤ rayColon k 2 + 1 := by
  unfold rayColon feeder
  omega

theorem feeder_three (k : Nat) : feeder k ≤ rayColon k 3 + 1 := by
  unfold feeder rayColon
  omega

theorem feeder_one (k : Nat) (hk : 2 ≤ k) : k - 1 ≤ feeder k + 1 := by
  unfold feeder
  omega

theorem terminal_colon_order (k L : Nat) (hk : 2 ≤ k) (hL : 3 ≤ L) :
    dual k L 0 ≤ k - 1 ∧ dual k L 0 = (k-L)+1 := by
  unfold dual
  omega

theorem witness_order (d L : Nat) (hL : 3 ≤ L) (hd : L < d) :
    dual d L 0 ≤ d - 2 ∧ d - 2 < d - 1 := by
  unfold dual
  omega

theorem base_shift (k L a : Nat) (hk : L ≤ k) (ha : a < L) :
    k+1-a = k-a+1 := by omega

theorem dual_shift (k L a : Nat) (hk : L ≤ k) :
    dual (k+1) L a = dual k L a + 1 := by
  unfold dual
  omega

#print axioms feeder_eq
#print axioms feeder_bound
#print axioms base_parameters
#print axioms base_ray
#print axioms base_terminal
#print axioms dual_max
#print axioms dual_base_action
#print axioms dual_terminal_action
#print axioms dual_descent
#print axioms dual_param
#print axioms dual_zero
#print axioms dual_one
#print axioms feeder_two
#print axioms feeder_three
#print axioms feeder_one
#print axioms terminal_colon_order
#print axioms witness_order
#print axioms base_shift
#print axioms dual_shift
end DaoTwoFeederThresholdsAgent56
