import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The integer polynomial identity behind the common kink.
theorem aggregate_polynomial (l t j : Int) :
    (l*t+j)*(l*t+j+1) = l*l*t*(t+1) + l*(2*j+1-l)*t + j*(j+1) := by
  grind

-- Both endpoint alternatives, after the stationary relation.
theorem stationary_low (l j b x c : Int)
    (h : j*b = l*x)
    (hzero : -2*l*l*c - l*(2*j+1-l)*x + j*(j+1)*b = 0) :
    2*l*l*c = j*(l-j)*b := by
  grind

theorem stationary_high (l j b x c : Int)
    (h : (j+1)*b = l*x)
    (hzero : -2*l*l*c - l*(2*j+1-l)*x + j*(j+1)*b = 0) :
    2*l*l*c = (j+1)*(l-j-1)*b := by
  grind

theorem stationary_elimination (l j b x c : Int)
    (hl : 0 < l) (h : j*b = l*x)
    (hzero : 2*l*l*c = j*(l-j)*b) :
    2*b*c = x*(b-x) := by
  have h1 : (l-j)*b = l*(b-x) := by grind
  have h2 : l*l*(2*b*c) = l*l*(x*(b-x)) := by grind
  have hn : l*l ≠ 0 := Int.mul_ne_zero (Int.ne_of_gt hl) (Int.ne_of_gt hl)
  exact Int.eq_of_mul_eq_mul_left hn h2

-- Positivity and the comparison C >= X/2 defeat the necessary equality.
theorem stationary_impossible (b x y c : Int)
    (hb : b = x+y) (hx : 0 < x) (hy : 0 < y)
    (hc : x ≤ 2*c) : x*y < 2*b*c := by
  have h1 : 0 < b := by omega
  have h2 : b*x ≤ b*(2*c) := Int.mul_le_mul_of_nonneg_left hc (by omega)
  have h3 : y < b := by omega
  have h4 : x*y < b*x := by
    rw [Int.mul_comm x y]
    exact Int.mul_lt_mul_of_pos_right h3 hx
  have h5 : b*(2*c) = 2*b*c := by grind
  rw [h5] at h2
  exact Int.lt_of_lt_of_le h4 h2

-- Explicit integer margins used by the multiplicity-three tail.
theorem tail_margins : (39 : Nat)^3 > 53760 ∧ 39^3 > 20480 := by decide

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

-- All three terminal F are prime, so only orders 1 and F occur.
def B3 (f r : Nat) : Int :=
  let main : Int := choose (3*f-3) r
  let rest : Int := (List.range (r/f+1)).foldl (fun acc h =>
    let t := r-f*h
    let sign : Int := if t % 2 = 0 then 1 else -1
    acc + sign * (choose 3 h : Int) * (choose (t+2) 2 : Int)) 0
  (main + (f-1 : Nat) * rest) / f

def monotoneFinite (f : Nat) : Bool :=
  (List.range ((3*f-3)/2+1)).all (fun r => r < 2 || B3 f (r-1) ≤ B3 f r)

theorem finite5 : monotoneFinite 5 = true := by decide
theorem finite7 : monotoneFinite 7 = true := by decide
theorem finite11 : monotoneFinite 11 = true := by decide

#print axioms aggregate_polynomial
#print axioms stationary_low
#print axioms stationary_high
#print axioms stationary_elimination
#print axioms stationary_impossible
#print axioms tail_margins
#print axioms finite5
#print axioms finite7
#print axioms finite11
