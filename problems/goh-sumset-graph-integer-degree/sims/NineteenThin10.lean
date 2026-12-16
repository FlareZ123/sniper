import Std
namespace NineteenThin10

-- All quantities cleared of denominators 209 and j^2.
theorem interpolation (k r u s j v w : Int) :
  209*(r*j+v)*(u*j-w)-k*j*(s*j+w) =
  -(k*s-209*r*u)*j*j + v*((209*(u-r)-k)*j-209*v) -
  (w-v)*(209*(r*j+v)+k*j) := by grind

theorem singleton_margin (a d j : Int) (hj : 19 ≤ j)
    (ha : 11 ≤ a) (had : d-198 ≤ a) :
    209 ≤ a*j*j-d*j+209 := by
  have j0 : 0 ≤ j := by omega
  have j1 : 0 ≤ j-1 := by omega
  have j2 : 0 ≤ 11*j-209 := by omega
  have hbase := Int.mul_nonneg j2 j0
  by_cases hd : d ≤ 209
  · have h1 := Int.mul_nonneg (show 0 ≤ a-11 by omega) j0
    have h2 := Int.mul_nonneg h1 j0
    have h3 := Int.mul_nonneg (show 0 ≤ 209-d by omega) j0
    have he : a*j*j-d*j = (a-11)*j*j+(11*j-209)*j+(209-d)*j := by grind
    omega
  · have h1 := Int.mul_nonneg (show 0 ≤ a-d+198 by omega) j0
    have h2 := Int.mul_nonneg h1 j0
    have h3 := Int.mul_nonneg (show 0 ≤ d-209 by omega) j1
    have h4 := Int.mul_nonneg h3 j0
    have he : a*j*j-d*j = (a-d+198)*j*j+(11*j-209)*j+(d-209)*(j-1)*j := by grind
    omega

theorem equality_delta (m r u l : Int) (hm : m=19*l) (hr : r=3*l) (hu : u=4*l) :
    209*(u-r)-12*m = -19*l := by omega

theorem large_clique_cutoff (n s : Int) (hn : 181 ≤ n) (hs : 16 ≤ s) :
    198 < (7*n-1254)*s := by
  have h1 : 13 ≤ 7*n-1254 := by omega
  have h2 : 0 ≤ (7*n-1254-13)*(s-16) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms interpolation
#print axioms singleton_margin
#print axioms equality_delta
#print axioms large_clique_cutoff
end NineteenThin10
