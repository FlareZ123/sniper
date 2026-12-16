import Std
namespace NBUniformHigh10
set_option maxHeartbeats 1500000

theorem cut_count (d q k r N S L : Rat) (hd : 1 <= d)
    (hinc : (d-1)*S <= r*N+k)
    (hsize : 2*(N+1)-S+(d-1)*L <= q) :
    (2*(d-1)-r)*N <= (d-1)*q+k-2*(d-1)-(d-1)*(d-1)*L := by
  have p := Rat.mul_le_mul_of_nonneg_left hsize (by grind : 0 <= d-1)
  grind

theorem series_convex (a x s : Rat) (hx : 0 <= x) (hs : 0 <= s) (h1 : s <= 1) :
    a*s+x*s*s <= s*(a+x) := by
  have p := Rat.mul_nonneg (Rat.mul_nonneg hx hs) (by grind : 0 <= 1-s)
  grind

theorem series_penalty (d : Rat) (hd : 5 <= d) :
    3*(d-1)*(d+1)-12*(d-1)-4*(d+1) >= 0 := by
  have p := Rat.mul_nonneg (by grind : 0 <= d-5) (by grind : 0 <= 3*d-1)
  grind

theorem series_charge (d N L beta : Rat) (hNL : L <= N)
    (hbeta : 2 <= 3*(d-1)*beta) :
    3*(d-1)*((1/3-beta)*N+beta*L) <= (d-3)*N+2*L := by
  have h := Rat.mul_nonneg (by grind : 0 <= N-L) (by grind : 0 <= 3*(d-1)*beta-2)
  grind

theorem slope_A (d : Rat) (hd : 5 <= d) :
    0 <= 37*d*(d-1)*(d+1)*(2*d-5)-30*d*(d-1)*(d+1)*(2*d-5)
      +180*(d-1)*(2*d-5)-10*d*(d-1)*(d-1)*(d+1)-20*d*(d+1)*(2*d-5) := by
  let x := d-5
  have hx : 0 <= x := by grind
  have hx2 := Rat.mul_nonneg hx hx
  have hx3 := Rat.mul_nonneg hx2 hx
  have hx4 := Rat.mul_nonneg hx3 hx
  have he : 37*d*(d-1)*(d+1)*(2*d-5)-30*d*(d-1)*(d+1)*(2*d-5)
      +180*(d-1)*(2*d-5)-10*d*(d-1)*(d-1)*(d+1)-20*d*(d+1)*(2*d-5)
      = 4*x*x*x*x+15*x*x*x+41*x*x+150*x := by grind
  rw [he]
  grind

theorem slope_B (d : Rat) (hd : 5 <= d) :
    0 <= 17*(d-1)*(d+1)*(2*d-5)-60*(d-1)*(2*d-5)
      -10*(d-1)*(d+1)-20*(d+1)*(2*d-5) := by
  let x := d-5
  have hx : 0 <= x := by grind
  have hx2 := Rat.mul_nonneg hx hx
  have hx3 := Rat.mul_nonneg hx2 hx
  have he : 17*(d-1)*(d+1)*(2*d-5)-60*(d-1)*(2*d-5)
      -10*(d-1)*(d+1)-20*(d+1)*(2*d-5)=34*x*x*x+255*x*x+446*x := by grind
  rw [he]
  grind

theorem tail_order (q k : Rat) (hq : 41 <= q) (hk : 1 <= k) :
    (37/180)*q+(17/180)*k+1/3 < (16651/73260)*q+(19147/73260)*(k-2) := by grind

theorem tail_ports (q k : Rat) (hq : 9 <= q) (hk : 4 <= k) :
    (37/180)*q+(17/180)*k+1/3 < (16651/73260)*q+(19147/73260)*(k-2) := by grind

theorem root_tail (q : Rat) (hq : 9 <= q) :
    (37/180)*q-7/15 < (16651/73260)*q-2*(19147/73260) := by grind

theorem dense_residual : (16651 : Rat)/73260*9-19147/73260-(439/252)=21619/512820 := by grind

#print axioms cut_count
#print axioms series_convex
#print axioms series_penalty
#print axioms series_charge
#print axioms slope_A
#print axioms slope_B
#print axioms tail_order
#print axioms tail_ports
#print axioms root_tail
#print axioms dense_residual
end NBUniformHigh10
