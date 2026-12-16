import Lean
import Std

namespace RankOneWord17

-- All R=floor(s/2)+1 layers, omitting one slot at radius d.
theorem even_margin (r d : Int) :
    let b := r*(2*r+1)
    let t := (r+1)*(4*r+2)-3
    let D := (2*r+1)*(r+1)*(r+2)-2-d
    b*(t-b+1)-(2*r-1)*D = (2*r-1)*d-2*r*r+7*r := by
  dsimp
  grind

theorem odd_margin (r d : Int) :
    let b := (2*r+1)*(r+1)
    let t := (r+1)*(4*r+4)-3
    let D := (2*r+2)*(r+1)*(r+2)-2-d
    b*(t-b+1)-2*r*D = 2*r*d-r*r+4*r+1 := by
  dsimp
  grind

theorem even_positive (r d : Int) (hr : 1 <= r) (hd : r-3 <= d) :
    0 < (2*r-1)*d-2*r*r+7*r := by
  have p := Int.mul_nonneg (a := 2*r-1) (b := d-r+3) (by omega) (by omega)
  grind

theorem odd_positive (r d : Int) (hr : 2 <= r) (hd : r-3 <= d) :
    0 < 2*r*d-r*r+4*r+1 := by
  have p := Int.mul_nonneg (a := 2*r) (b := d-r+3) (by omega) (by omega)
  have q := Int.mul_pos (a := r-1) (b := r-1) (by omega) (by omega)
  grind

-- The actual complement's boundary forces the first word for the involution
-- to exceed the defect divided by k-1.
theorem defect_to_distance (k r d b : Int) (hk : 2 <= k)
    (hr : 2*r <= k) (hb : (k-1)*(k/2-4) < b)
    (hword : b <= (k-1)*d) : r-3 <= d := by
  apply Classical.byContradiction
  intro h
  have h1 : d <= k/2-4 := by omega
  have p := Int.mul_nonneg (a := k-1) (b := k/2-4-d) (by omega) (by omega)
  grind

-- A smallest failing half is exactly triangular, never smaller.
theorem even_one_less (r d : Int) (hr : 2 <= r) (hd : 1 <= d) :
    let b := r*(2*r+1)-1
    let t := (r+1)*(4*r+2)-3
    let D := (2*r+1)*(r+1)*(r+2)-2-d
    0 < b*(t-b+1)-(2*r-2)*D := by
  dsimp
  have p := Int.mul_nonneg (a := 2*r-2) (b := d) (by omega) (by omega)
  have q := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  have u := Int.mul_nonneg (a := r) (b := r*r) (by omega) q
  grind

theorem odd_one_less (r d : Int) (hr : 2 <= r) (hd : 1 <= d) :
    let b := (2*r+1)*(r+1)-1
    let t := (r+1)*(4*r+4)-3
    let D := (2*r+2)*(r+1)*(r+2)-2-d
    0 < b*(t-b+1)-(2*r-1)*D := by
  dsimp
  have p := Int.mul_nonneg (a := 2*r-1) (b := d) (by omega) (by omega)
  have q := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  have u := Int.mul_nonneg (a := r) (b := r*r) (by omega) q
  grind

-- Two extra points at distance two eliminate every parity-loss case.
theorem even_extra_two (r d : Int) (hr : 2 <= r) (hd : 1 <= d) :
    0 < (2*r-1)*d-2*r*r+7*r+2*r*(2*r+1)-4*(2*r-1) := by
  have p := Int.mul_nonneg (a := 2*r-1) (b := d) (by omega) (by omega)
  have q := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  grind

theorem odd_extra_two (r d : Int) (hr : 2 <= r) (hd : 1 <= d) :
    0 < 2*r*d-r*r+4*r+1+2*(2*r+1)*(r+1)-8*r := by
  have p := Int.mul_nonneg (a := 2*r) (b := d) (by omega) (by omega)
  have q := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
  grind

-- Continuous payment for a virtual loss of D terms (a included in D).
theorem cost_identity (N m D : Int) :
    4*N+(m-D)^2+2*N*(m-D)-(m*m+2*m+4) =
    2*m*(N-D-1)+D*D-2*N*D+4*N-4 := by
  grind

theorem loss4_tail (N m a : Int) (hn : 45 <= N) (ha : 0 <= a)
    (ha' : 2*a <= N) (hm : 7*N <= 5*m) :
    0 <= 2*m*(N-a-5)+a*a+8*a-2*N*a-4*N+12 := by
  have p := Int.mul_nonneg (a := m) (b := N-2*a) (by omega) (by omega)
  have q := Int.mul_nonneg (a := N) (b := N-2*a) (by omega) (by omega)
  have u := Int.mul_nonneg (a := 5*m-7*N) (b := N-10) (by omega) (by omega)
  have v := Int.mul_nonneg (a := N) (b := N-45) (by omega) (by omega)
  have w := Int.mul_nonneg (a := a) (b := a) ha ha
  grind

theorem long_run_payment (N m D : Int) (hn : 6400 <= N)
    (hd : 0 <= D) (hd' : 4*D <= N) (hm : 7*N <= 5*m) :
    0 < 2*m*(N-D-1)+D*D-2*N*D+4*N-4 := by
  have p := Int.mul_nonneg (a := m) (b := N-4*D) (by omega) (by omega)
  have q := Int.mul_nonneg (a := N) (b := N-4*D) (by omega) (by omega)
  have u := Int.mul_nonneg (a := 5*m-7*N) (b := 3*N-4) (by omega) (by omega)
  have v := Int.mul_nonneg (a := D) (b := D) hd hd
  have w := Int.mul_nonneg (a := N) (b := N) (by omega) (by omega)
  grind

end RankOneWord17
#print axioms RankOneWord17.even_margin
#print axioms RankOneWord17.odd_margin
#print axioms RankOneWord17.even_positive
#print axioms RankOneWord17.odd_positive
#print axioms RankOneWord17.defect_to_distance
#print axioms RankOneWord17.even_one_less
#print axioms RankOneWord17.odd_one_less
#print axioms RankOneWord17.even_extra_two
#print axioms RankOneWord17.odd_extra_two
#print axioms RankOneWord17.cost_identity
#print axioms RankOneWord17.loss4_tail
#print axioms RankOneWord17.long_run_payment
