import Std

namespace MultipivotDegree124

theorem pivotCombine (d m eta A : Rat)
    (h2 : 2*m-8*eta*d <= A)
    (h3 : d/3-(64/3)*eta*d <= A) :
    (d+2*m)/4-18*eta*d <= A := by grind

theorem pivotMargin (d m eta A : Rat)
    (hd : 0 <= d) (hm : 0 <= m) (he : eta <= 1/1000)
    (h : (d+2*m)/4-18*eta*d <= A) :
    (29/125 : Rat)*(d+2*m) <= A := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= 1/1000-eta) hd
  grind

theorem starBound (eta S k : Rat) (he : eta <= 1/1000) (hS : 0 <= S)
    (h : ((9/20 : Rat)-eta)*S <= (81/1600 : Rat)*k) :
    1796*(2*S) <= 405*k := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= 1/1000-eta) hS
  grind

theorem coreMargin (A S k : Rat) (hk : 0 <= k)
    (ha : (29/125 : Rat)*k <= A) (hs : 1796*(2*S) <= 405*k) :
    k/200 <= A-2*S := by grind

theorem coreParameters (s eps eta : Rat) (hs : s+eps=1)
    (he : eps <= 1/1000) (heta : eta <= 1/1024) :
    1/5+eps <= (9/40 : Rat)*s /\ eta <= s/1000 /\ (99/1000 : Rat) <= s/10 := by grind

theorem smallCross (s eps eta : Rat) (hs : s+eps=1)
    (he : eps <= 1/1000) (heta : eta <= 1/1000) :
    3 <= (39/10 : Rat)*s-4*(1/5)-6*eps-12*eta := by grind

theorem largeCross (s eps eta : Rat) (hs : s+eps=1)
    (he : eps <= 1/1000) (heta : eta <= 1/1000) :
    3 <= 3*s+1/5-3*eps-93*eta := by grind

theorem largeWeight (t eta : Rat) (ht : 99/1000 <= t) (he : 0 <= eta) :
    8*eta <= 81*eta*t := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= 81*t-8) he
  grind

theorem epsilonBound (eps : Rat) (h : eps <= 25/1048576) : eps <= 1/1000 := by grind

theorem highDensity (h h0 eps : Rat) (hh : 1-1/4294967296 <= h)
    (he : eps <= 1/1000) (hcomp : h <= h0+4*eps) : 1/2 <= h0 := by grind

#print axioms pivotCombine
#print axioms pivotMargin
#print axioms starBound
#print axioms coreMargin
#print axioms coreParameters
#print axioms smallCross
#print axioms largeCross
#print axioms largeWeight
#print axioms epsilonBound
#print axioms highDensity
end MultipivotDegree124
