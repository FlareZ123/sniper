import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SunCritical47

def N (n i : Int) : Int := 2*n*(n+1-i*(i+1))+i^3-i
def D (n i : Int) : Int := (n+1)*(n+1-i)*(2*n-i)*(2*n-i-1)
def F (n i : Int) : Int := 4*n*(n-1)*i-3*i^2*(n-i)
def residual (n i : Int) : Int :=
  (2*N n i+F n i)*(2*n-i)*(2*n-i-2)-4*(n-i)*(n+1-i)*F n (i+1)

def errorNum (n i : Int) : Int :=
  8*i*n^3+32*i^2*n^2+20*i*n^2+24*i*n

theorem residualExpansion (n i : Int) :
  residual n i =
    i^4*(9*n-7*i-14)+i^3*(46*n-2)-errorNum n i
    +20*i^2*n+20*i^2+12*i+12*n^3-12*n := by
  unfold residual N F errorNum
  grind

theorem residualLower (n i : Int) (hn : 1024 ≤ n) (hi : 0 ≤ i) (hin : i ≤ n) :
  -errorNum n i ≤ residual n i := by
  have hn0 : 0 ≤ n := by omega
  have h1 : 0 ≤ i^4*(9*n-7*i-14) := Int.mul_nonneg (Int.pow_nonneg hi) (by omega)
  have h2 : 0 ≤ i^3*(46*n-2) := Int.mul_nonneg (Int.pow_nonneg hi) (by omega)
  have h3 : 0 ≤ 20*i^2*n := Int.mul_nonneg (Int.mul_nonneg (by omega) (Int.pow_nonneg hi)) hn0
  have h4 : 0 ≤ 20*i^2 := Int.mul_nonneg (by omega) (Int.pow_nonneg hi)
  have h5 : 0 ≤ 12*n*(n-1)*(n+1) := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hn0) (by omega)) (by omega)
  rw [residualExpansion]
  grind

theorem residualNonneg (n i : Int) (hn : 1024 ≤ n) (hi : 0 ≤ i) (hin : i ≤ n)
    (h8 : n ≤ 8*i) : 0 ≤ residual n i := by
  have hn0 : 0 ≤ n := by omega
  have hnn : 0 ≤ n*(n-1024) := Int.mul_nonneg hn0 (by omega)
  have hs : 0 ≤ (8*i-n)*(8*i+n) := Int.mul_nonneg (by omega) (by omega)
  have hi2 : 16*n ≤ i^2 := by grind
  have h1 : 0 ≤ (i^2-16*n)*i := Int.mul_nonneg (by omega) hi
  have h2 : 0 ≤ (8*i-n)*(2*n) := Int.mul_nonneg (by omega) (by omega)
  have hi3 : 2*n^2 ≤ i^3 := by grind
  have hrest1 : 0 ≤ i^3*(46*n-2) := Int.mul_nonneg (Int.pow_nonneg hi) (by omega)
  have hrest2 : 0 ≤ 20*i^2*n := Int.mul_nonneg (Int.mul_nonneg (by omega) (Int.pow_nonneg hi)) hn0
  have hrest3 : 0 ≤ 20*i^2 := Int.mul_nonneg (by omega) (Int.pow_nonneg hi)
  have hrest4 : 0 ≤ 12*n*(n-1)*(n+1) := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hn0) (by omega)) (by omega)
  have hn2 : 0 ≤ n^2 := Int.pow_nonneg hn0
  have hn3 : 0 ≤ n^2*(n-12) := Int.mul_nonneg hn2 (by omega)
  have hn4 : 0 ≤ n*(n-6) := Int.mul_nonneg hn0 (by omega)
  have herr : 0 ≤ 2*n^3-20*n^2-24*n := by grind
  have herri : 0 ≤ i*(2*n^3-20*n^2-24*n) := Int.mul_nonneg hi herr
  by_cases h4 : 4*i ≤ n
  · have hc : 0 ≤ (2*n-7*i-14)*i^4 := Int.mul_nonneg (by omega) (Int.pow_nonneg hi)
    have ha : 0 ≤ 2*n*i^2*(i^2-16*n) :=
      Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hn0) (Int.pow_nonneg hi)) (by omega)
    have hb : 0 ≤ 5*n*i*(i^3-2*n^2) :=
      Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hn0) hi) (by omega)
    rw [residualExpansion]
    unfold errorNum
    grind
  · have hsq : 0 ≤ (4*i-n)*(4*i+n) := Int.mul_nonneg (by omega) (by omega)
    have hi2' : 64*n ≤ i^2 := by grind
    have h3 : 0 ≤ (i^2-64*n)*i := Int.mul_nonneg (by omega) hi
    have h4' : 0 ≤ (4*i-n)*(16*n) := Int.mul_nonneg (by omega) (by omega)
    have hi3' : 16*n^2 ≤ i^3 := by grind
    have hc : 0 ≤ (29*n-28*i-56)*i^4 := Int.mul_nonneg (by omega) (Int.pow_nonneg hi)
    have ha : 0 ≤ 4*n*i^2*(i^2-32*n) :=
      Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hn0) (Int.pow_nonneg hi)) (by omega)
    have hb : 0 ≤ 3*n*i*(i^3-16*n^2) :=
      Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) hn0) hi) (by omega)
    have hp : 0 ≤ i*n^3 := Int.mul_nonneg hi (Int.pow_nonneg hn0)
    rw [residualExpansion]
    unfold errorNum
    grind

theorem momentRatio (n i : Int) (hi : 0 ≤ i) (hin : i ≤ n) :
  i*(2*n-i)^2 ≤ n*((2*n-i)^2-4*(n-i)^2) := by
  have h : 0 ≤ i*i*(n-i) := Int.mul_nonneg (Int.mul_nonneg hi hi) (by omega)
  grind

-- Rational certificates for the explicitly bounded analytic constants.
def expUpper (x : Rat) : Rat :=
  let ts := (List.range' 1 17).scanl (fun (t : Rat) (k : Nat) => t*x/(k : Rat)) 1
  (ts.take 17).sum + ts.getLast!/(1-x/18)

def lowWeights : List Rat :=
  [9672/10000,8751/10000,7408/10000,5866/10000,
   4345/10000,3011/10000,1952/10000,1184/10000]

def weightCheck (a : Nat) : Bool :=
  decide (lowWeights.getD a 0 * expUpper (((a+1 : Nat) : Rat)^2/30) ≤ 1)

theorem weightGates : (List.range 8).all weightCheck = true := by decide +kernel

theorem weightGate (a : Nat) (ha : a < 8) :
  lowWeights.getD a 0 * expUpper (((a+1 : Nat) : Rat)^2/30) ≤ 1 :=
  of_decide_eq_true ((List.all_eq_true.mp weightGates) a (List.mem_range.mpr ha))

def diffGate (a b : Nat) : Rat :=
  max 0 ((b : Rat)^2-((a : Rat)+1)^2+min (3*((a : Rat)+1)-(b : Rat)) 0/8-1/32)

def gapSum : Rat :=
  ((List.range 8).map (fun a =>
    ((List.range 8).map (fun b => if a < b then
      lowWeights.getD a 0 * lowWeights.getD b 0 * (diffGate a b)^2 else 0)).sum)).sum

def gapConstant : Rat := (1/36 : Rat)*(49/100)^2*(2/9)^4*gapSum

theorem gapPositive : (1/35 : Rat) < gapConstant := by decide +kernel

theorem errorGate :
  (2 : Rat)/(5*32)+8/(5*1024)+1/(1024*32)+6/(5*1024^2*32) < 1/70 := by decide +kernel

theorem denomGate : (7/4 : Rat)*(37/20)^4 > 20 := by decide +kernel

theorem expGate : expUpper (9/4) < 10 := by decide +kernel

theorem boundaryGate : (1/10 : Rat)*(2/5)/(65/32) > 1/70 := by decide +kernel

theorem ratioGate :
  (2047/2048 : Rat)*(1/4+(1024/1025)^2/4)/(961/960)^2 > 49/100 := by decide +kernel

theorem gaussianGate : (22/7 : Rat)/2 < (63/50)^2 ∧ 1/16+63/50 < (4/3 : Rat) := by decide +kernel

#print axioms residualExpansion
#print axioms residualLower
#print axioms residualNonneg
#print axioms momentRatio
#print axioms weightGate
#print axioms gapPositive
#print axioms errorGate
#print axioms denomGate
#print axioms expGate
#print axioms boundaryGate
#print axioms ratioGate
#print axioms gaussianGate

end SunCritical47
