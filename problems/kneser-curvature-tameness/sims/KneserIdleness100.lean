import Std

set_option maxHeartbeats 4000000
set_option linter.unusedVariables false

namespace KneserIdleness100

-- All quantities here are exact signed integer quantities. The real-idleness
-- interpolation and graph/transport lifting are proved in the manuscript.

def centerDist (P Q : Int) : Int := min (2*Q) (2*P+1)
def radial (P Q e b i : Int) : Int :=
  min (2*P + (if i <= e then 0 else 2))
      (2*Q+1 - (if b <= i then 2 else 0)) - centerDist P Q
def evenArm (Q b i j : Int) : Int := 2*Q - (if b <= i ∧ b <= j then 2 else 0)
def oddArm (P t e i j : Int) : Int :=
  if 1 <= P ∧ i+j <= e then 2*P-1
  else if i+j <= t+e then 2*P+1 else 2*P+3
def saving (P Q t e b i j : Int) : Int :=
  centerDist P Q + radial P Q e b i + radial P Q e b j -
  min (evenArm Q b i j) (oddArm P t e i j)

-- Normalized radial regimes, independent of bounded parameter testing.
theorem radial_even_far (P Q e b i : Int) (h : Q < P) :
  radial P Q e b i = if b <= i then -1 else 1 := by
  unfold radial centerDist
  split <;> split <;> omega

theorem radial_even_equal (P Q e b i : Int) (h : Q = P) :
  radial P Q e b i = if b <= i then -1 else if i <= e then 0 else 1 := by
  unfold radial centerDist
  split <;> split <;> omega

theorem radial_odd_adjacent (P Q e b i : Int) (h : Q = P+1) :
  radial P Q e b i = if i <= e then -1 else if b <= i then 0 else 1 := by
  unfold radial centerDist
  split <;> split <;> omega

theorem radial_odd_far (P Q e b i : Int) (h : P+2 <= Q) :
  radial P Q e b i = if i <= e then -1 else 1 := by
  unfold radial centerDist
  split <;> split <;> omega

-- The exact signed score blocks, including the negative entries that disappear
-- in the LLY limit. Conditions on P,Q,e,b,i,j are their normalized ranges.
theorem signed_even_far (P Q t e b i j : Int)
    (h : Q < P) (hQ : 1 <= Q) (he : 0 <= e ∧ e < t)
    (hb : 1 <= b ∧ b <= t) (hi : 0 <= i ∧ i <= t) (hj : 0 <= j ∧ j <= t) :
    saving P Q t e b i j = if i < b ∧ j < b then 2 else 0 := by
  unfold saving evenArm oddArm centerDist
  rw [radial_even_far _ _ _ _ _ h, radial_even_far _ _ _ _ _ h]
  repeat' split <;> omega

theorem signed_even_equal (P Q t e b i j : Int)
    (h : Q = P) (hQ : 1 <= Q) (he : 0 <= e ∧ e < t)
    (hb : 1 <= b ∧ b <= t) (hi : 0 <= i ∧ i <= t) (hj : 0 <= j ∧ j <= t) :
    saving P Q t e b i j =
      if b <= i ∧ b <= j then 0
      else if b <= i then if j <= e then (if i+j <= e then 0 else -1) else 0
      else if b <= j then if i <= e then (if i+j <= e then 0 else -1) else 0
      else if i <= e ∧ j <= e then (if i+j <= e then 1 else 0)
      else if e < i ∧ e < j then 2 else 1 := by
  unfold saving evenArm oddArm centerDist
  rw [radial_even_equal _ _ _ _ _ h, radial_even_equal _ _ _ _ _ h]
  repeat' split <;> omega

theorem signed_odd_adjacent (P Q t e b i j : Int)
    (h : Q = P+1) (hP : 0 <= P) (he : 0 <= e ∧ e < t)
    (h0 : P = 0 → e = 0) (hb : 1 <= b ∧ b <= t)
    (hi : 0 <= i ∧ i <= t) (hj : 0 <= j ∧ j <= t) :
    saving P Q t e b i j =
      if i <= e ∧ j <= e then
        if 1 <= P ∧ i+j <= e then 0 else if b <= i ∧ b <= j then -1 else -2
      else if i <= e then if b <= j then (if b <= i then 0 else -1) else 0
      else if j <= e then if b <= i then (if b <= j then 0 else -1) else 0
      else if b <= i ∧ b <= j then 1
      else if i < b ∧ j < b then (if i+j <= t+e then 2 else 1)
      else (if i+j <= t+e then 1 else 0) := by
  unfold saving evenArm oddArm centerDist
  rw [radial_odd_adjacent _ _ _ _ _ h, radial_odd_adjacent _ _ _ _ _ h]
  repeat' split <;> omega

theorem signed_odd_far (P Q t e b i j : Int)
    (h : P+2 <= Q) (hP : 0 <= P) (he : 0 <= e ∧ e < t)
    (h0 : P = 0 → e = 0) (hb : 1 <= b ∧ b <= t)
    (hi : 0 <= i ∧ i <= t) (hj : 0 <= j ∧ j <= t) :
    saving P Q t e b i j =
      if i <= e ∧ j <= e then (if 1 <= P ∧ i+j <= e then 0 else -2)
      else if i <= e ∨ j <= e then 0
      else if i+j <= t+e then 2
      else if Q = P+2 ∧ b <= i ∧ b <= j then 1 else 0 := by
  unfold saving evenArm oddArm centerDist
  rw [radial_odd_far _ _ _ _ _ h, radial_odd_far _ _ _ _ _ h]
  repeat' split <;> omega

-- Metric triangle constraints imply every signed saving lies in [-2,2].
theorem signed_bounds (D r s d : Int)
    (hr : -1 <= r ∧ r <= 1) (hs : -1 <= s ∧ s <= 1)
    (hl : D+r-1 <= d ∧ D+s-1 <= d)
    (hu : d <= D+r+1 ∧ d <= D+s+1) :
    -2 <= D+r+s-d ∧ D+r+s-d <= 2 := by omega

-- The alternating-component exchange makes an optimal 0/1/2 weighted
-- matching attain the largest possible number of weight-two edges.
theorem bonus_exchange (a ones : Int) (ha : 1 <= a) (h : ones <= a+1) :
    0 <= 2*a-ones := by omega

-- Removing symmetric middle/geodesic or middle/plus cross-flow is harmless.
theorem uncross_low (x y z : Int) (hx : -2 <= x) (hy : 1 <= y) (hz : z <= -1) :
    2*z <= x+y := by omega
theorem uncross_high (x y z : Int) (hx : -1 <= x) (hy : 1 <= y) (hz : z <= 0) :
    2*z <= x+y := by omega
theorem uncross_plus (x y z : Int) (hx : 1 <= x) (hy : 1 <= y) (hz : z <= 1) :
    2*z <= x+y := by omega

-- Exact scalar maximization for a positive 1/2-bonus block with geodesic
-- deficits. H is the largest number of weight-two edges; B is the smallest
-- positive matching size attaining total optimum H+B. X is z-a.
def bonus (H B q : Int) := min (H+B) (min (2*q) (H+q))
def envelope (H B X : Int) := min (H+B) (min (H+X) (2*X))
theorem deficit_upper (H B X q : Int) (hH : 0 <= H) (hB : H <= B) (hq : 0 <= q) :
    bonus H B q - 2*max 0 (q-X) <= envelope H B X := by
  unfold bonus envelope
  omega

theorem deficit_attain (H B X : Int) (hH : 0 <= H) (hB : H <= B) :
    let q := max 0 (min B X)
    0 <= q ∧ q <= B ∧ bonus H B q - 2*max 0 (q-X) = envelope H B X := by
  dsimp
  unfold bonus envelope
  omega

-- Conversion of the scalar envelopes into the three affine loss lines.
theorem envelope_loss (H B a z : Int) :
    H+B - envelope H B (z-a) = max 0 (max (a+B-z) (2*a+H+B-2*z)) := by
  unfold envelope
  omega

theorem geodesic_only_loss (H M G z : Int) (hH : 0 <= H) (hM : 0 <= M) (hz : 0 <= z) :
    let r := max 0 (G-z)
    2*r - min M (min (2*r) (H+r)) = max 0 (max (G-H-z) (2*G-M-2*z)) := by
  dsimp
  omega

-- Three pieces occur, with strict transitions z=2 and z=12 for K(14,6).
theorem example_low (z : Int) (h : 0 <= z ∧ z <= 2) :
    max 0 (max (12-z) (14-2*z)) = 14-2*z := by omega
theorem example_middle (z : Int) (h : 2 <= z ∧ z <= 12) :
    max 0 (max (12-z) (14-2*z)) = 12-z := by omega
theorem example_high (z : Int) (h : 12 <= z) :
    max 0 (max (12-z) (14-2*z)) = 0 := by omega

#print axioms radial_even_far
#print axioms radial_even_equal
#print axioms radial_odd_adjacent
#print axioms radial_odd_far
#print axioms signed_even_far
#print axioms signed_even_equal
#print axioms signed_odd_adjacent
#print axioms signed_odd_far
#print axioms signed_bounds
#print axioms bonus_exchange
#print axioms uncross_low
#print axioms uncross_high
#print axioms uncross_plus
#print axioms deficit_upper
#print axioms deficit_attain
#print axioms envelope_loss
#print axioms geodesic_only_loss
#print axioms example_low
#print axioms example_middle
#print axioms example_high

end KneserIdleness100
