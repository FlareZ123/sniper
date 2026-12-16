import Std
namespace Elementary46
theorem affine_null_line (q0 cross qv t : Int) (h0 : q0=1) (hc : cross=0) (hv : qv=0) :
  q0+2*t*cross+t*t*qv=1 := by simp [h0,hc,hv]
theorem exp_infty_gap (j k h : Int) (hh : 0 < h) :
  (j+1)*k-2*h < (j+1)*k := by omega
theorem exp_pole_gap (j k : Nat) (hk : 0 < k) :
  j*(k+1)+1 < (j+1)*(k+1) := by grind
theorem log_pole_gap (r s : Nat) (h : r < s) : r+1 < s+1 := by omega
theorem log_euler_factor (m j : Nat) (hm : 0 < m) : 0 < m+j := by omega
theorem log_mixed_gap (j r d : Nat) (hr : 0 < r) (hrj : r <= j) (hd : 1 < d) :
  (j-r)*d+r < j*d := by
  have h := Nat.mul_lt_mul_of_pos_left hd hr
  have h2 : (j-r)+r=j := by omega
  have h3 : (j-r)*d+r*d=j*d := by rw [← Nat.add_mul,h2]
  omega
#print axioms affine_null_line
#print axioms exp_infty_gap
#print axioms exp_pole_gap
#print axioms log_pole_gap
#print axioms log_euler_factor
#print axioms log_mixed_gap
end Elementary46
