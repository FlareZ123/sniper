import Std

namespace PrimitiveComplement84

-- The exact endpoint/mean inequality for two classes of equal length
-- and equal multiples of d is (d-2)*gap*C < 2*d*n.
theorem mean_large_gap_one (d g : Int) (hd : 5 <= d) (hg : 5 <= g) :
    2*d <= (d-2)*g := by
  have h := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d-2)
  omega

theorem mean_large_gap_cyclic (d g C n : Int) (hd : 5 <= d) (hg : 5 <= g)
    (hc : d-2 <= C) (hn : 2*n <= d+1) : 2*d*n <= (d-2)*g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d-2)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= C)
  have h3 := Int.mul_le_mul_of_nonneg_left hc (by omega : 0 <= 5*(d-2))
  have h4 := Int.mul_le_mul_of_nonneg_left hn (by omega : 0 <= d)
  have h5 := Int.mul_nonneg (by omega : 0 <= d-5) (by omega : 0 <= 4*d-1)
  grind

theorem mean_large_gap_noncyclic (d g C n N : Int) (hd : 5 <= d) (hg : 5 <= g)
    (hN : 3*d <= N) (hc : N-2 <= C) (hn : n <= d) :
    2*d*n <= (d-2)*g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d-2)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= C)
  have h3 := Int.mul_le_mul_of_nonneg_left (by omega : 3*d-2 <= C) (by omega : 0 <= 5*(d-2))
  have h4 := Int.mul_le_mul_of_nonneg_left hn (by omega : 0 <= 2*d)
  have h5 := Int.mul_nonneg (by omega : 0 <= d-5) (by omega : 0 <= 13*d+25)
  grind

-- A pointwise comparison instead gives gap*C <= 2*n*(d-1).
theorem point_large_gap (d g C n : Int) (hd : 5 <= d) (hg : 9 <= g)
    (hn : 1 <= n) (hc : 0 <= C) (hbin : n*(d-2) <= 3*C) :
    2*n*(d-1) < g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_right hg hc
  have h2 := Int.mul_lt_mul_of_pos_left (by omega : 2*(d-1) < 3*(d-2)) (by omega : 0 < n)
  grind

theorem point_large_binomial (d g C n : Int) (hd : 11 <= d) (hg : 3 <= g)
    (hn : 1 <= n) (hc : 0 <= C) (hbin : n*(d-2)*(d-3) <= 6*C) :
    2*n*(d-1) < g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_right hg hc
  have h2 := Int.mul_nonneg (by omega : 0 <= d-11) (by omega : 0 <= d+2)
  have h3 : 4*(d-1) < (d-2)*(d-3) := by grind
  have h4 := Int.mul_lt_mul_of_pos_left h3 (by omega : 0 < n)
  grind

theorem point_noncyclic (d g C n N : Int) (hd : 3 <= d) (hg : 3 <= g)
    (hn : 1 <= n) (hc : 0 <= C) (hN : 3*d <= N)
    (hbin : n*(N-2) <= 2*C) : 2*n*(d-1) < g*C := by
  have h1 := Int.mul_le_mul_of_nonneg_right hg hc
  have h2 := Int.mul_lt_mul_of_pos_left (by omega : 4*(d-1) < 3*(N-2)) (by omega : 0 < n)
  grind

theorem mean_two_terms_small_gap (d g : Int) (hd : 7 <= d) (hg : 3 <= g) :
    4*d <= (d-2)*g*(d-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hg (by omega : 0 <= d-2)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= d-2)
  have h3 := Int.mul_nonneg (by omega : 0 <= d-7) (by omega : 0 <= 3*d+5)
  grind

-- Two finite residuals: p=3, E=9, M=1, d=5 or 7.
-- The signed prefix coefficient is (-1)^q * choose(d-1,q).
def choose : Nat -> Nat -> Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def weight (N q : Nat) : Int :=
  if q%2=0 then (choose (N-1) q : Int) else -(choose (N-1) q : Int)

def countT (d k X y i : Nat) : Int :=
  ((k : Int) - i - (((X : Int)-i*y) % d))/d+1

def value (d k X y c : Nat) : Int :=
  ((List.range ((k-c)/9+1)).map (fun q =>
    let i := c+9*q
    (d : Int)*countT d k X y i + (weight d q-1)*((k : Int)-i+1))).foldl (·+·) 0

def violates (d k X : Nat) : Bool :=
  ((List.range (d-2)).map (·+2)).any fun y =>
    [1,2].any fun c =>
      value d k X y c != value d k X y (c+3) ||
      value d k X y c != value d k X y (c+6)

def allResiduals (d : Nat) : Bool :=
  ((List.range ((9*d-3)/2-9+1)).map (·+9)).all fun k =>
    (List.range d).all fun X => violates d k X

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual_d5 : allResiduals 5 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual_d7 : allResiduals 7 = true := by decide

#print axioms mean_large_gap_one
#print axioms mean_large_gap_cyclic
#print axioms mean_large_gap_noncyclic
#print axioms point_large_gap
#print axioms point_large_binomial
#print axioms point_noncyclic
#print axioms mean_two_terms_small_gap
#print axioms residual_d5
#print axioms residual_d7

end PrimitiveComplement84
