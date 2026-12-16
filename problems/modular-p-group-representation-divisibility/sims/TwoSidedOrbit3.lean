import Std
namespace TwoSidedOrbit3

private theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · have hn : 0 <= -x := by omega
    have hp := Int.mul_nonneg hn hn
    have he : (-x)*(-x) = x*x := by grind
    omega

/-- Lower bound obtained from the two first syzygy layers and common kernel. -/
theorem degreeTwo (m u w b t L : Int)
    (hu : u <= w) (hc : 2*t+b <= 2*w)
    (h1 : 2*(m-u)+b <= L) (h2 : 2*m-t-2*b <= L) :
    10*m-8*w <= 5*L := by omega

/-- The extra defect for two commuting generators. -/
theorem commutativeDefect (b c i : Int)
    (h1 : b <= c+i) (h2 : b <= 2*c-i) : 2*b <= 3*c := by omega

theorem degreeTwoComm (m u w b t L : Int)
    (hu : u <= w) (hc : 3*t+2*b <= 3*w)
    (h1 : 2*(m-u)+b <= L) (h2 : 2*m-t-2*b <= L) :
    14*m-11*w <= 7*L := by omega

theorem degreeTwoFree (m u w b L : Int)
    (hu : u <= w)
    (h1 : 2*(m-u)+b <= L) (h2 : 2*m-2*b <= L) :
    6*m-4*w <= 3*L := by omega

/-- R=5, D=21. -/
theorem endpoint (m w L : Int) (hm : 0 <= m)
    (h : 10*m-8*w <= 5*L) :
    16*(m*m-w*w) <= 10*m*L := by
  have hp := Int.mul_nonneg (show 0 <= 2*m by omega) (show 0 <= 5*L-10*m+8*w by omega)
  have hs := sq_nonneg (m-2*w)
  have he : 10*m*L-16*(m*m-w*w) = 2*m*(5*L-10*m+8*w)+4*((m-2*w)*(m-2*w)) := by grind
  omega

/-- R=17, D=72. -/
theorem endpointComm (m w L : Int) (hm : 0 <= m)
    (h : 14*m-11*w <= 7*L) :
    55*(m*m-w*w) <= 34*m*L := by
  have hp := Int.mul_nonneg (show 0 <= 34*m by omega) (show 0 <= 7*L-14*m+11*w by omega)
  have hs := sq_nonneg (91*m-187*w)
  have hw := sq_nonneg w
  have he : 91*7*(34*m*L-55*(m*m-w*w)) = 91*(34*m*(7*L-14*m+11*w))+(91*m-187*w)*(91*m-187*w)+66*(w*w) := by grind
  omega

/-- R=17, D=76. -/
theorem endpointFree (m w L : Int) (hm : 0 <= m)
    (h : 6*m-4*w <= 3*L) :
    59*(m*m-w*w) <= 34*m*L := by
  have hp := Int.mul_nonneg (show 0 <= 34*m by omega) (show 0 <= 3*L-6*m+4*w by omega)
  have hs := sq_nonneg (27*m-68*w)
  have hw := sq_nonneg w
  have he : 27*3*(34*m*L-59*(m*m-w*w)) = 27*(34*m*(3*L-6*m+4*w))+(27*m-68*w)*(27*m-68*w)+155*(w*w) := by grind
  omega

/-- The other endpoint inequality follows from d L >= (d-1)m. -/
theorem otherEndpoint (d D R m L : Int)
    (hd : 0 < d) (hD : 0 <= D) (hm : 0 <= m)
    (h : (d-1)*m <= d*L) (hr : D <= d*R) :
    (D-R)*m <= D*L := by
  have hp := Int.mul_nonneg hD (show 0 <= d*L-(d-1)*m by omega)
  have hq := Int.mul_nonneg hm (show 0 <= d*R-D by omega)
  have he : d*(D*L-(D-R)*m) = D*(d*L-(d-1)*m)+m*(d*R-D) := by grind
  have hpos : 0 <= d*(D*L-(D-R)*m) := by omega
  by_cases hz : 0 <= D*L-(D-R)*m
  · omega
  · have hn : d*(D*L-(D-R)*m) < 0 := Int.mul_neg_of_pos_of_neg hd (by omega)
    omega

#print axioms degreeTwo
#print axioms commutativeDefect
#print axioms degreeTwoComm
#print axioms degreeTwoFree
#print axioms endpoint
#print axioms endpointComm
#print axioms endpointFree
#print axioms otherEndpoint
end TwoSidedOrbit3
