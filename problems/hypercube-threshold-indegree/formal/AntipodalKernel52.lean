import Std

namespace AntipodalKernel52

-- The real Walsh eigenvalues of the distance-0,2,d kernel after
-- multiplying by 2 are (d-2j)^2-2-2*(-1)^j.
-- For d=2 mod 4, even j gives a nonzero integer d/2-j.
theorem evenEigen (h j : Int) (hj : j % 2 = 0) :
    0 <= (4*h+2-2*j)*(4*h+2-2*j)-4 := by
  have hn : Not (2*h+1-j = 0) := by omega
  have hs : 1 <= (2*h+1-j)*(2*h+1-j) := by
    have hor : 1 <= 2*h+1-j \/ 2*h+1-j <= -1 := by omega
    rcases hor with hp | hm
    . have h2 := Int.mul_nonneg (show 0 <= 2*h-j by omega) (show 0 <= 2*h+2-j by omega)
      grind
    . have h2 := Int.mul_nonneg (show 0 <= j-2*h-2 by omega) (show 0 <= j-2*h by omega)
      grind
  grind

theorem oddEigen (d j : Int) : 0 <= (d-2*j)*(d-2*j) := by
  have hc : 0 <= d-2*j \/ d-2*j <= 0 := by omega
  rcases hc with h | h
  . exact Int.mul_nonneg h h
  . have hh : 0 <= 2*j-d := by omega
    have h2 := Int.mul_nonneg hh hh
    grind

theorem constantEigen (d : Rat) :
    d/2-1+d*(d-1)/2-1 = (d*d-4)/2 := by grind

-- PSD inequality and matching upper bound yield (d^2-4)c <= dM.
theorem matchingBound (d M c : Rat) (_hM : 0 < M) (hc : 0 < c)
    (h : (d*d-4)*c*c <= d*M*c) : (d*d-4)*c <= d*M := by
  by_cases hg : (d*d-4)*c <= d*M
  . exact hg
  . have hh : d*M < (d*d-4)*c := by grind
    have h2 := Rat.mul_lt_mul_of_pos_right hh hc
    grind

theorem gapNumerator (d : Rat) :
    (d*d-4)-d*(d-1)=d-4 := by grind

theorem gapLess (d : Rat) (hd : 4 < d) :
    d*(d-4)<d*d-4 := by grind

-- Edge-count moment identity: sum_v k_v(d-k_v)=2(Lm-2e_halved).
theorem neighborhoodMoment (d m E K K2 : Rat)
    (hK : K=d*m) (hK2 : K2=d*m+4*E) :
    d*K-K2=2*(d*(d-1)/2*m-2*E) := by grind

theorem localToNeighborhood (d m n e E : Rat)
    (h1 : d*(n-m)<=2*(d*(d-1)/2*m-2*E))
    (h2 : m*(d*(d-1)/2-d)-(d-2)*e<=2*E) :
    d*(n-m)<=2*d*m+2*(d-2)*e := by grind

-- If m/M <= (d-2)/(4(d-1)), the spectral bracket is >=(d-2)/2.
theorem secondSnap (d m e x : Rat) (hd : 2<d) (hm : 0<=m)
    (hx : 4*(d-1)*x <= d-2)
    (h : m*(d-2-2*(d-1)*x)<=(d-2)*e) : m<=2*e := by
  have hm1 : 0 <= d-2-4*(d-1)*x := by grind
  have hh := Rat.mul_nonneg hm hm1
  by_cases hg : m<=2*e
  . exact hg
  . have h2 := Rat.mul_pos (show 0 < m-2*e by grind) (show 0 < d-2 by grind)
    grind

-- After the entropy bound log2(M/m)>=2(L+1), local constraints give
-- d L m <= (d-2)e, hence Lm<=e.
theorem entropySnap (d m e L : Rat) (hd : 0<d) (he : 0<=e)
    (h : d*L*m <= (d-2)*e) : L*m<=e := by
  by_cases hg : L*m<=e
  . exact hg
  . have h1 := Rat.mul_pos (show 0<L*m-e by grind) hd
    grind

-- One-hole snap examples for d=10 and 14, using integer cleared
-- denominators and the central-layer estimates from parity rigidity.
theorem d10Snap (m : Nat) (hm : m <= 129)
    (h : m*(4096-18*m) <= 32768) : m<=8 := by
  have h1 : m<=18 := by
    have h2 : 18*m<=2322 := by omega
    have h3 : 1774<=4096-18*m := by omega
    have h4 : m*1774<=m*(4096-18*m) := Nat.mul_le_mul_left m h3
    omega
  have h5 : 3772<=4096-18*m := by omega
  have h6 : m*3772<=m*(4096-18*m) := Nat.mul_le_mul_left m h5
  omega

theorem d14Snap (m : Nat) (hm : m <= 2379)
    (h : m*(98304-26*m) <= 196608) : m<=2 := by
  have h1 : m<=5 := by
    have h2 : 36450<=98304-26*m := by omega
    have h3 : m*36450<=m*(98304-26*m) := Nat.mul_le_mul_left m h2
    omega
  have h4 : 98174<=98304-26*m := by omega
  have h5 : m*98174<=m*(98304-26*m) := Nat.mul_le_mul_left m h4
  omega

theorem d10Gap : 10*512 < (10*10-4)*56 := by decide

theorem d14Gap : 14*8192 < (14*14-4)*630 := by decide

#print axioms evenEigen
#print axioms oddEigen
#print axioms constantEigen
#print axioms matchingBound
#print axioms gapNumerator
#print axioms gapLess
#print axioms neighborhoodMoment
#print axioms localToNeighborhood
#print axioms secondSnap
#print axioms entropySnap
#print axioms d10Snap
#print axioms d14Snap
#print axioms d10Gap
#print axioms d14Gap
end AntipodalKernel52
