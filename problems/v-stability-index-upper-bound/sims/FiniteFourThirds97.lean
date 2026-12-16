import Std
namespace Agent97Finite43

-- The actual endpoint gap forbids a signed cutoff relation with second
-- count <= Y'. After multiplication the new +I margin is exact.
theorem endpoint_cutoff (I J A X y b h : Int)
    (hI : 0 <= I) (hJ : 0 <= J)
    (hstep : h*I <= A-X) (hgap : y+1 <= b+h*J) :
    I*b+J*A >= I*(y+1)+J*X := by
  have h1 := Int.mul_le_mul_of_nonneg_right hstep hJ
  have h2 := Int.mul_le_mul_of_nonneg_left hgap hI
  grind

-- The improved cutoff includes a full count unit. With the old
-- homogeneous nonnegative identity this gives >1/3 extra saving.
theorem strict_third_saving (r i j x y ell D N den : Int)
    (hr : 0 < r) (hi : 0 <= i) (hir : i < r) (hj : 0 < j)
    (hy : r < 3*y) (hd : 0 < den)
    (hcut : den*(j*(x-i+1)-i*ell) <= j*(r-i)*N)
    (hbase : j*(r-i)*D <= 3*y*(j*(x-i)-i*ell)) :
    den*(D+1) < 3*N*y := by
  have hy0 : 0 <= 3*y := by omega
  have hd0 : 0 <= den := by omega
  have hpos : 0 < j*(r-i) := Int.mul_pos hj (by omega)
  have h1 := Int.mul_le_mul_of_nonneg_right hcut hy0
  have h2 := Int.mul_le_mul_of_nonneg_left hbase hd0
  have h3 := Int.mul_lt_mul_of_pos_left (show r-i < 3*y by omega) hj
  have h4 := Int.mul_lt_mul_of_pos_left h3 hd
  have h5 : j*(r-i)*(den*(D+1)) < j*(r-i)*(3*N*y) := by grind
  exact Int.lt_of_mul_lt_mul_left h5 (by omega)

-- The only delicate integral reciprocal target for r=3m+1 has
-- I=m,J=m-b and z=b-h-l. Its first cutoff alone is strong enough.
theorem boundary_cutoff_identity (m b h l : Int) :
    let x := m+b+1-h
    let y := m+b+1-l
    let z := b-h-l
    m*(y+1)+(m-b)*(x-(2*m+b+1)) = m*(b+z+2)+b*h := by
  dsimp
  grind

theorem boundary_product_margin (m b z : Int)
    (hm : 0 <= m) (hz : 0 <= z) (hzb : z <= b) :
    (z+1)*(2*m+b+1) < (b+z+2)*(m+z+1) := by
  have h1 := Int.mul_nonneg hm (show 0 <= b-z by omega)
  have h2 := Int.mul_pos (show 0 < z+1 by omega) (show 0 < z+1 by omega)
  grind

theorem boundary_one_side (m b h l N den : Int)
    (hm : 0 < m) (hb : 0 <= b) (hh : 0 <= h) (hl : 0 <= l)
    (hz : 0 <= b-h-l) (hden : 0 < den)
    (hcut : den*(b+(b-h-l)+2) <= N*(2*m+b+1)) :
    den*((b-h-l)+1) < N*(m+b+1-h) := by
  let z := b-h-l
  have hzb : z <= b := by dsimp [z]; omega
  have hz0 : 0 <= z := hz
  have hx : m+z+1 <= m+b+1-h := by dsimp [z]; omega
  have hpos : 0 < 2*m+b+1 := by omega
  have hN : 0 < N := by
    have h1 := Int.mul_pos hden (show 0 < b+z+2 by omega)
    have h2 : 0 < N*(2*m+b+1) := by
      change den*(b+z+2) <= N*(2*m+b+1) at hcut
      omega
    by_cases hn : 0 < N
    · exact hn
    · have hn0 : N <= 0 := by omega
      have h3 := Int.mul_nonpos_of_nonpos_of_nonneg hn0 (show 0 <= 2*m+b+1 by omega)
      omega
  have h1 := boundary_product_margin m b z (by omega) hz0 hzb
  have h2 := Int.mul_lt_mul_of_pos_left h1 hden
  have h3 := Int.mul_le_mul_of_nonneg_right hcut (show 0 <= m+z+1 by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left hx (show 0 <= N by omega)
  have h5 : (2*m+b+1)*(den*(z+1)) < (2*m+b+1)*(N*(m+b+1-h)) := by
    change den*(b+z+2) <= N*(2*m+b+1) at hcut
    change den*(b+z+2)*(m+z+1) <= N*(2*m+b+1)*(m+z+1) at h3
    have h6 := Int.mul_le_mul_of_nonneg_left h4 (show 0 <= 2*m+b+1 by omega)
    grind
  exact Int.lt_of_mul_lt_mul_left h5 (by omega)

-- The old uniform cap and the new stronger descent target differ by at
-- most one; the n-row ascent improvement covers that one power.
theorem ascent_room (R k n : Int) (hR : 0 <= R) (hn : 2 <= n)
    (hblock : k+n <= (4*R+2)/3) : k < (4*R)/3 := by omega

-- No-signed-cutoff descent: R+Q-2 is safely below the strengthened bound.
theorem pure_cutoff_room (R Q k : Int) (hR : 1 <= R) (hQ : 1 <= Q)
    (hrel : 3*Q <= R+2) (hk : k <= R+Q-2) : k <= (4*R)/3 := by omega

-- When R is not divisible by three, the old bound is one higher and
-- a strict extra third of scalar saving excludes that last power.
theorem floor_third_room (R k : Int) (hR : 1 <= R)
    (hk : 3*k < 4*R+1) : k <= (4*R)/3 := by omega

#print axioms endpoint_cutoff
#print axioms strict_third_saving
#print axioms boundary_cutoff_identity
#print axioms boundary_product_margin
#print axioms boundary_one_side
#print axioms ascent_room
#print axioms pure_cutoff_room
#print axioms floor_third_room
end Agent97Finite43
