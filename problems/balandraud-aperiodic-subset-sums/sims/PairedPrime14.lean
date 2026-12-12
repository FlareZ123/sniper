import Std
namespace PairedPrime14

/-- A full coset extracted at cost d, including the origin occupancy,
    excludes a lift whenever the two normalized costs are at most 1/4. -/
theorem lift_gap (m N d : Int)
    (hm : 1 <= m) (hN : 4 <= N) (hd : 0 <= d)
    (h1 : 4*d <= N) (h2 : 4*d <= m) :
    m*m+2*m+5 < 4*N+(m-d)*(m-d)+2*N*(m-d) := by
  have hN0 : 0 <= N := by omega
  have hm0 : 0 <= m := by omega
  have hda := Int.mul_le_mul_of_nonneg_left h1 hm0
  have hdb := Int.mul_le_mul_of_nonneg_left h2 hN0
  have hN1 := Int.mul_le_mul_of_nonneg_left hN hm0
  have hdd := Int.mul_nonneg hd hd
  have hida : m*(4*d) = 4*m*d := by grind
  have hidb : N*(4*d) = 4*N*d := by grind
  have hidc : m*4=4*m := by grind
  have hcomm : N*m=m*N := by grind
  have hda' : 4*(m*d) <= m*N := by grind
  have hdb' : 4*(N*d) <= m*N := by grind
  have hid2 : 4*N+(m-d)*(m-d)+2*N*(m-d)-(m*m+2*m+5) = 2*(m*N)-2*(m*d)-2*(N*d)-2*m+d*d+4*N-5 := by grind
  have hid : 4*N+(m-d)*(m-d)+2*N*(m-d)-(m*m+2*m+5) = 2*m*N-2*m*d-2*N*d-2*m+d*d+4*N-5 := by grind
  omega

/-- The maximal unmatched count controls the full-weight core and the
    total number of distinct projected antipodal directions. -/
theorem orbit_bounds (m r j s b v : Int)
    (hm : m = 4*r+3*j+2*s+b) (hv : v = j+2*s+b)
    (hns : 0 <= s) (hnb : 0 <= b) (hnj : 0 <= j)
    (hmax : 16*v <= m) :
    13*m <= 64*r ∧ 64*(r+j+s+b) <= 19*m := by
  omega

/-- A sparse signed coset projection cannot remain proper. Here z is
    the support size in the lifted quotient and h its kernel order. -/
theorem projection_gap (m h b c z q : Int)
    (hm : 512 <= m) (_hh : 1 <= h) (_hb : 1 <= b)
    (hc : 3*m <= 16*c) (hcap : 15*b <= h)
    (hquad : c*c <= 4*b*z) (hq : 8*q <= (m+2)*(m+2))
    (hz : 0 <= z) : q < h*z := by
  have hc0 : 0 <= c := by omega
  have hm0 : 0 <= m := by omega
  have hleft := Int.mul_nonneg (show 0 <= 16*c-3*m by omega) (show 0 <= 16*c+3*m by omega)
  have hid1 : (16*c-3*m)*(16*c+3*m) = 256*(c*c)-9*(m*m) := by grind
  have hprod := Int.mul_le_mul_of_nonneg_right hcap hz
  have hid2 : (15*b)*z = 15*(b*z) := by grind
  have hquad' : c*c <= 4*(b*z) := by grind
  have hcmp := Int.mul_nonneg (show 0 <= m-512 by omega) hm0
  have hid3 : (m-512)*m = m*m-512*m := by grind
  have hmid : 0 < 7*(m*m)-512*m-512 := by omega
  have hid4 : (m+2)*(m+2)=m*m+4*m+4 := by grind
  omega

/-- A layer of size at most 19m/64 needs less than half the odd quotient. -/
theorem triangle_half (m k q : Int)
    (hm : 512 <= m) (hk : 0 <= k) (hcap : 64*k <= 19*m)
    (hq : m*m < 8*q) : k*(k+1) < q := by
  have hm0 : 0 <= m := by omega
  have h1 := Int.mul_nonneg (show 0 <= 19*m-64*k by omega) (show 0 <= 19*m+64*k by omega)
  have hid1 : (19*m-64*k)*(19*m+64*k) = 361*(m*m)-4096*(k*k) := by grind
  have h2 := Int.mul_nonneg (show 0 <= m-512 by omega) hm0
  have hid2 : (m-512)*m = m*m-512*m := by grind
  have hid3 : k*(k+1)=k*k+k := by grind
  omega

#print axioms lift_gap
#print axioms orbit_bounds
#print axioms projection_gap
#print axioms triangle_half
end PairedPrime14
