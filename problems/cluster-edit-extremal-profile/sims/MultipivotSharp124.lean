import Std

namespace MultipivotSharp124

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Exact integer Fourier polynomials for the three partition tests.
def sign (n j : Nat) : Int := if n.testBit j then 1 else -1
def same (j p q : Nat) : Bool := (p < j && q < j) || p == q

def pairCoeff (p q : Nat) : Nat → Nat → Nat → Nat → Int
  | 0, i, j, k => if i == 0 && j == 0 && k == 0 then 1 else 0
  | n+1, i, j, k =>
      pairCoeff p q n i j k +
      (if i > 0 then sign p n * pairCoeff p q n (i-1) j k else 0) +
      (if j > 0 then sign q n * pairCoeff p q n i (j-1) k else 0) +
      (if k > 0 then sign p n * sign q n * pairCoeff p q n i j (k-1) else 0)

def partCoeff (t j i l k : Nat) : Int :=
  (List.range (2^t)).foldl (fun a p =>
    a + (List.range (2^t)).foldl (fun b q =>
      if same j p q then b + pairCoeff p q t i l k else b) 0) 0

def weightedNum (i j k : Nat) : Int :=
  28*partCoeff 3 3 i j k + 15*partCoeff 4 4 i j k + 38*partCoeff 4 6 i j k

-- Coefficient numerator with denominator 640, symmetric in i,j.
def expectedSorted (i j k : Nat) : Int := match i,j,k with
  | 0,0,0 => 640
  | 0,0,1 => 1280
  | 0,0,2 => 1140
  | 0,0,3 => 640
  | 0,0,4 => 140
  | 0,1,0 => -635
  | 0,1,1 => 55
  | 0,1,2 => 455
  | 0,1,3 => 125
  | 0,2,0 => 154
  | 0,2,1 => -300
  | 0,2,2 => -34
  | 0,3,0 => 109
  | 0,3,1 => -19
  | 1,1,0 => 668
  | 1,1,1 => -240
  | 1,1,2 => -68
  | 1,2,0 => -33
  | 1,2,1 => -57
  | _,_,_ => 0

def expected (i j k : Nat) : Int := expectedSorted (min i j) (max i j) k

def checkPoly : Bool :=
  (List.range 5).all (fun i => (List.range (5-i)).all (fun j =>
    (List.range (5-i-j)).all (fun k => weightedNum i j k == 4*expected i j k)))

theorem exactPoly : checkPoly = true := by native_decide

def memberCoeff (p : Nat) : Nat → Nat → Int
  | 0, i => if i == 0 then 1 else 0
  | n+1, i => memberCoeff p n i +
     (if i > 0 then sign p n * memberCoeff p n (i-1) else 0)
def memberNum (t j i : Nat) : Int :=
  (List.range j).foldl (fun a p => a+memberCoeff p t i) 0
def weightedMember (i : Nat) : Int :=
  14*memberNum 3 3 i + 15*memberNum 4 4 i + 38*memberNum 4 6 i

theorem exactMember : (List.range 5).map weightedMember = [330,-570,150,90,0] := by decide

theorem polynomialConstants :
  (127/64 : Rat) - ((77/160)*(1/16+1/10000)+(109/320)*(1/16)*(1/16+1/10000)
    +(167/160)*(1/1600)+(33/320)*(1/16)*(1/1600)) - 1/20 >= 19/10 /\
  (3 : Rat)+(29/16)*(1/16)+(17/80)*(1/16)^2 +
    5*(11/64+(21/16)*(1/16)+(19/80)*(1/16)^2)^2 <= 7/2 := by grind

theorem memberLipschitz : (57/16 : Rat)+(15/16)*(1/16)+(9/16)*(1/16)^2 <= 4 := by grind

theorem gaussianCoeff (a eta : Rat) (ha : 7/11 <= a) (he : eta <= 1/1600) (hn : 0 <= eta) :
    5/4 <= 2*a-(3-2*a)*eta := by
  have h := Rat.mul_nonneg (show 0 <= a-7/11 by grind) hn
  grind

theorem restrictedStar (S k A p e eta : Rat)
    (hS : 0 <= S) (hpe : 0 <= p) (_hk : 0 <= k+3*A)
    (he : e <= A) (hn : eta <= 1/1600)
    (h : (1/8-eta)*S <= (1/256)*(k+2*A+e)+(1/8)*p) :
    S <= (k+3*A)/31+2*p := by
  have h1 := Rat.mul_nonneg (show 0 <= 1/1600-eta by grind) hS
  grind

theorem mix (D A V S R k p e : Rat)
    (hR : 0 <= R) (hp : 0 <= p) (he : 0 <= e)
    (h1 : (17/8 : Rat)*A-2*V-S/10-(7/2)*R-14*p-19*e <= D)
    (h2 : k/4-2*V-2*S-(9/4)*R-6*e <= D) :
    k/100+A/25+2*(A-V)-(22/125)*S-(7/2)*R-14*p-19*e <= D := by grind

theorem substituted (D A V S R k p e eta : Rat)
    (hk : 0 <= k) (hp : 0 <= p) (_he : 0 <= e)
    (hS : S <= (k+3*A)/31+2*p) (hR : R <= (8/5)*eta*k)
    (hn : eta <= 1/1600)
    (h : k/100+A/25+2*(A-V)-(22/125)*S-(7/2)*R-14*p-19*e <= D) :
    k/2000+(89/3875)*A+2*(A-V)-15*p-19*e <= D := by
  have h1 := Rat.mul_nonneg (show 0 <= 1/1600-eta by grind) hk
  grind

theorem rowReserve (t : Rat) (ht : 1/32 <= t) (h1 : t <= 1) :
    1/50 <= (89/3875)*t+2*t*(1-t) := by
  have h := Rat.mul_nonneg (show 0 <= t-1/32 by grind) (show 0 <= 1-t by grind)
  grind

theorem reserveErrors (eps eta : Rat) (he : 0 <= eps) (hep : eps <= 1/10000)
    (heta : eta <= 1/1600) :
    eps/200 <= eps/50-15*eta*eps-19*eps^2 := by
  have h1 := Rat.mul_nonneg (show 0 <= 1/1600-eta by grind) he
  have h2 := Rat.mul_nonneg (show 0 <= 1/10000-eps by grind) he
  grind

theorem finalParameters (s eps eta : Rat) (hs : s+eps=1)
    (he : eps <= 1/2500) (heta : eta <= 1/1620) :
    (1/32 : Rat)+eps <= s/16 /\ eta <= s/1600 /\ 8/17 <= s/2 /\
    3 <= (7/2)*s-4/32-6*eps-12*eta /\
    3 <= 3*s+1/32-3*eps-29*eta := by grind

theorem cubeBounds : (1/2^32 : Rat) <= (1/1620)^3 /\
    (32/1620 : Rat)^2 <= 1/2500 /\ (16/1600 : Rat)^2 <= 1/10000 := by grind

#print axioms exactPoly
#print axioms exactMember
#print axioms polynomialConstants
#print axioms memberLipschitz
#print axioms gaussianCoeff
#print axioms restrictedStar
#print axioms mix
#print axioms substituted
#print axioms rowReserve
#print axioms reserveErrors
#print axioms finalParameters
#print axioms cubeBounds
end MultipivotSharp124
