import Std

namespace PhaseHaar73

-- Algebra at the two endpoints of the three-group spiral construction.
-- c = exp(-pi/omega), k = floor(d*c/(1+c)),
-- m+n=d-k and 0 <= m-n <= 1.
theorem uniform_spiral_crossing (d k m n c : Rat)
    (hc : 0 < c) (hc' : c < 1) (hk : 1 <= k)
    (hstart : k <= (d-k)*c) (hfloor : (d-k)*c < k+1+c)
    (hs : m+n=d-k) (hb : m-n <= 1) :
    k <= (m+n)*c ∧ m*c - n*c*c < k := by
  have h1 : 0 < 1-c := by grind
  have h2 : 0 <= c*(1+c) := Rat.mul_nonneg (Rat.le_of_lt hc) (by grind)
  have h3 := Rat.mul_lt_mul_of_pos_right hfloor h1
  have h4 := Rat.mul_le_mul_of_nonneg_right hb h2
  constructor
  · rwa [hs]
  · have hid : 2*(m*c-n*c*c) = (d-k)*c*(1-c)+(m-n)*c*(1+c) := by
      rw [← hs]
      grind
    have hp : 0 <= (k-1)*c := Rat.mul_nonneg (by grind) (Rat.le_of_lt hc)
    have hbnd : (k+1+c)*(1-c)+c*(1+c) <= 2*k := by grind
    grind

-- Three masses summing to one can be found by merging two smallest
-- masses until three remain: when four or more masses remain, the sum
-- of the two smallest cannot exceed one half. 'rest' accounts for extras.
theorem smallest_pair_half (a b c d rest : Rat)
    (hac : a <= c) (hbd : b <= d) (hr : 0 <= rest)
    (htotal : a+b+c+d+rest=1) : a+b <= 1/2 := by grind

-- For reference group masses A,B,C, each <= 1/2, choose A=1/2 if
-- one is on the boundary. The two endpoint comparisons below give
-- an intermediate zero once the positive frequency is large.
theorem strict_reference_endpoints (A B C c : Rat)
    (ht : A+B+C=1)
    (hC : 0 < C) (hc' : c <= 1)
    (hstart : A < (1-A)*c) (hclose : 2*C*(1-c) < 1-2*B)
    (hB0 : 0 <= B) :
    A < (B+C)*c ∧ B*c-C*c*c < A := by
  have h1 : B*c <= B := by
    simpa [Rat.mul_one] using Rat.mul_le_mul_of_nonneg_left hc' hB0
  have hp : 0 <= (1-c)*(1-c) := Rat.mul_nonneg (by grind) (by grind)
  have hp2 : 0 <= C*((1-c)*(1-c)) := Rat.mul_nonneg (Rat.le_of_lt hC) hp
  have h2 : C*(1-c*c) <= 2*C*(1-c) := by grind
  grind

theorem half_reference_endpoints (A B C c : Rat)
    (hA : A = 1/2) (hA0 : 0 < A) (ht : A+B+C=1)
    (hc : 0 < c) (hc' : c < 1) (hclose : B < (A+C)*c) :
    A*c*c < (B+C)*c ∧ B*c-C*c*c < A*c*c := by
  have hp := Rat.mul_lt_mul_of_pos_left hc' hA0
  have hp2 := Rat.mul_lt_mul_of_pos_right hp hc
  have hp3 := Rat.mul_lt_mul_of_pos_right hclose hc
  constructor <;> grind

-- A finite sequence of actual increments, each equal to an integer
-- lattice step plus a rational deviation, has the same decomposition.
-- Analytic interpretation uses real deviations and the same addition law.
def splitSum (xs : List (Int × Rat)) (h : Rat) : Rat :=
  (xs.map (fun x => (x.1 : Rat)*h+x.2)).sum

theorem lattice_deviation_sum (xs : List (Int × Rat)) (h : Rat) :
    splitSum xs h = ((xs.map (fun x => (x.1 : Rat))).sum)*h +
      (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp [splitSum, Rat.add_zero]
  | cons a xs ih =>
    change ((a.1 : Rat)*h+a.2) + splitSum xs h =
      ((a.1 : Rat)+(xs.map (fun x => (x.1 : Rat))).sum)*h +
        (a.2+(xs.map Prod.snd).sum)
    rw [ih]
    grind

#print axioms uniform_spiral_crossing
#print axioms smallest_pair_half
#print axioms strict_reference_endpoints
#print axioms half_reference_endpoints
#print axioms lattice_deviation_sum

end PhaseHaar73
