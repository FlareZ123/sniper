import Std

namespace ForestMultiTransit57

-- The graph and rational identities are in the manuscript. These are
-- the integer implications for the mass-budget and exceptional scales.
theorem twoArmAandCImpossible (S a b d theta D : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S = a+b+d) (hD : D = a+b)
    (hTheta : S = 3*theta) (hTie : b+d = theta)
    (hIn : a+theta < D) : False := by omega

theorem longTieBC (S a b d theta D s u : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S = a+b+d) (hD : D = a+b)
    (hTheta : S = 3*theta) (hTie : s=theta)
    (hs : a < s) (hu : s < u) (hsu : s+u ≤ D) :
    D < 3*s ∧ u < 2*s ∧ u < b+d := by omega

theorem longTieAll (S a b d theta D s u : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S = a+b+d) (hD : D = a+b)
    (hTheta : 9*theta = 2*S) (hTie : s=2*theta)
    (hs : a+theta < s) (hu : s < u) (hsu : s+u ≤ D) :
    D < 3*s ∧ u < 2*s ∧ u < b+d := by omega

theorem allSingletonShape (S a b d theta D v : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S=a+b+d) (hD : D=a+b)
    (hTheta : 9*theta=2*S) (hv : v=2*theta)
    (hh : b+d=v) (hIn : a+theta<D) :
    9*a=5*S ∧ theta<b ∧ b<v ∧ 9*D>7*S := by omega

theorem allSingletonHigh (S a b d theta D v M Bmax : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S=a+b+d) (hD : D=a+b)
    (hTheta : 9*theta=2*S) (hv : v=2*theta)
    (hh : b+d=v) (hM : M=5*S)
    (hTotal : D+Bmax+d+theta<M) :
    D<2*v → D+2*v < M+b+theta-Bmax := by omega

theorem allSingletonHigh2 (S a b d theta D v M Bmax : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S=a+b+d) (hD : D=a+b)
    (hTheta : 9*theta=2*S) (hv : v=2*theta)
    (hh : b+d=v) (hM : M=5*S)
    (hTotal : D+Bmax+d+theta<M) :
    D>2*v → 4*v < M+b+theta-Bmax := by omega

theorem allSingletonSmallD (S D v delta E : Int)
    (hv : 9*v=4*S) (hdel : 3*delta=2*S)
    (hD : D<2*v) (hE : E≤2*D+2*v+delta) : 3*E<10*S := by omega

theorem allSingletonLargeD (S a v delta E : Int)
    (hS : 0 < S) (ha : 9*a=5*S) (hv : 9*v=4*S)
    (hdel : 3*delta=2*S) (hE : E≤a+4*v+delta) : 3*E<10*S := by omega

theorem allSingletonEqualD (S a b d theta D v : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hS : S=a+b+d) (hD : D=a+b)
    (hTheta : 9*theta=2*S) (hv : v=2*theta)
    (hh : b+d=v) (hEq : D=2*v) :
    9*a=5*S ∧ 3*b=S ∧ 9*d=S ∧ 9*D=8*S := by omega

theorem equalDThreeInward (S D b v delta E : Int)
    (hS : 0<S) (hD : D=2*v) (hv : 9*v=4*S)
    (hb : 3*b=S) (hdel : 3*delta=2*S)
    (hE : E≤D+5*v+delta-2*b) : 3*E<10*S := by omega

theorem equalDTwoInward (S D b theta v M Q Bmax : Int)
    (hS : 0<S) (hM : M=5*S) (hD : D=2*v)
    (hv : 9*v=4*S) (hTheta : 9*theta=2*S) (hb : 3*b=S)
    (hQ : Q≤D+5*v) (hCuts : Bmax+b+theta<Q) :
    3*(Bmax-b)<2*M := by omega

theorem coarseTwoScales (D1 D2 Dtail : Int)
    (h1 : D1≤1) (h2 : D2≤2) (ht : Dtail≤6) :
    D1<2 ∧ 2*D1+D2<6 ∧ 6*D1+2*D2+Dtail<18 := by omega

theorem peelCollision (t Q Bmax Bnext D M : Int)
    (ht : 0<t) (hM : M=45*t) (hD : D=8*t)
    (hmax : Bmax=30*t) (hnext : Bnext=28*t)
    (hQ : Bmax+Bnext≤Q) : Q-D>M := by omega

#print axioms twoArmAandCImpossible
#print axioms longTieBC
#print axioms longTieAll
#print axioms allSingletonShape
#print axioms allSingletonHigh
#print axioms allSingletonHigh2
#print axioms allSingletonSmallD
#print axioms allSingletonLargeD
#print axioms allSingletonEqualD
#print axioms equalDThreeInward
#print axioms equalDTwoInward
#print axioms coarseTwoScales
#print axioms peelCollision

end ForestMultiTransit57
