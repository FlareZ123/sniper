import Std

namespace DenseMSTD118

-- A mask encodes holes, with bit 0 always zero (the endpoint is present).
def holes (h x : Nat) : Nat := (List.range h).countP (fun i => x.testBit i)

def missing (h x y : Nat) : Nat :=
  (List.range h).countP (fun r =>
    (List.range (r+1)).all (fun i => x.testBit i || y.testBit (r-i)))

def candidates (h budget : Nat) : List (Nat × Nat) :=
  let sides := (List.range (2^(h-1))).map (fun i =>
    let x := 2*i
    (x, holes h x, missing h x x))
  sides.flatMap (fun (x,a,s) =>
    (sides.filter (fun (y,b,t) =>
      decide (a+b ≤ budget) &&
      decide (2 * holes h (Nat.land x y) > s+t) &&
      decide (2 * missing h x y > s+t))).map (fun (y,_,_) => (x,y)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_six : candidates 6 6 = [] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_seven : candidates 7 7 = [(88,114),(104,116),(114,88),(116,104)] := by decide

-- These four prefixes remain positive when checked through the full sum fringe.
theorem seven_profiles_surplus :
  ([(88,114),(104,116),(114,88),(116,104)] : List (Nat × Nat)).all
    (fun (x,y) => decide (2 * missing 14 x y > missing 14 x x + missing 14 y y)) = true := by decide

-- If h holes hit all disjoint representations, there cannot be h+1 such pairs.
theorem sum_pair_bound (h s : Nat) (hs : 2*h ≤ s) : h < s/2+1 := by omega

theorem path_match_bound (l : Nat) (hl : 2 ≤ l) : l ≤ 3*(l/2) := by omega

theorem difference_cutoff (d h t : Nat) (ht : t ≤ d) (hm : d+1-t ≤ h) : d-t < h := by omega

-- Polynomial simplifications after the literal fringe count.
theorem eight_formula (d : Nat) (hd : 31 ≤ d) : 2*(d-31)+33 = 2*d-29 := by omega

theorem nine_formula_shifted (q : Nat) :
    2*(q+1)*q+82*(q+1)+814 = 2*(q*q+42*q+448) := by
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_assoc 2 q q]
  omega
-- Numerator of the binomial second difference after division by B_j.
theorem binomial_second_numerator (a b : Int) :
  b*(b+1)+a*(a+1)-2*(a+1)*(b+1) = (a-b)*(a-b)-(a+b)-2 := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
  rw [Int.mul_assoc 2 a b, Int.mul_comm b a]
  omega

-- The fixed-size monotonicity margin used in the dense tail.
theorem dense_window (n h t : Nat) (ht : t ≤ h)
    (hn1 : 4*h+3 ≤ n) (hn2 : 6*h ≤ n+10) :
    4*t+3 ≤ n-h+t ∧ 6*t ≤ n-h+t+10 := by omega

#print axioms no_six
#print axioms exact_seven
#print axioms seven_profiles_surplus
#print axioms sum_pair_bound
#print axioms path_match_bound
#print axioms difference_cutoff
#print axioms eight_formula
#print axioms nine_formula_shifted
#print axioms binomial_second_numerator
#print axioms dense_window

end DenseMSTD118
