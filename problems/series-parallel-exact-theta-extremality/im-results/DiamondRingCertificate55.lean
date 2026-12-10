import Std

namespace DiamondRingCertificate55
abbrev GI := Int × Int

def gadd (x y : GI) : GI := (x.1 + y.1, x.2 + y.2)
def gmul (x y : GI) : GI := (x.1*y.1 - x.2*y.2, x.1*y.2+x.2*y.1)
def scale (a : Int) (x : GI) : GI := (a*x.1, a*x.2)
def gpow (x : GI) : Nat → GI
  | 0 => (1,0)
  | n+1 => gmul x (gpow x n)

def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => binom n k + binom n (k+1)

def p : List Int := [1,-6,12,-8,0,1,-3,6,-7,6,-3,1]
def c : GI := (10166,11545)
def b : Int := 10000
-- Taylor coefficient a_j has numerator N_j and denominator b^(11-j).
def N (j : Nat) : GI :=
  ((List.range 12).filter (fun l => j ≤ l)).foldl (fun acc l =>
    gadd acc (scale ((p[l]?.getD 0) * (binom l j : Int) * b^(11-l)) (gpow c (l-j)))) (0,0)
def denom (j : Nat) : Nat := 10000^(11-j)
def l1 (x : GI) : Nat := x.1.natAbs + x.2.natAbs

-- |a0|_1 < 3/1000; |Re a1| > 112.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem constantSmall : 1000*l1 (N 0) < 3*denom 0 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem derivativeLarge : 112*denom 1 < (N 1).1.natAbs := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tailSmall : ((List.range 10).all (fun t => l1 (N (t+2)) ≤ 4000*denom (t+2))) = true := by decide
-- For r=1/1000, 3/1000 + 4000*r^2/(1-r) < 112/1000.
theorem roucheScalar : 3*999 + 4000 < 112*999 := by decide
-- |c| > 1531/1000; subtracting r proves |y| > 153/100.
theorem centerRadius : 10166^2 + 11545^2 > 15310^2 := by decide
-- f(43/100) < 0 and 100/43 < (153/100)^2.
theorem cubicAt43 : (43:Int)^3-2*43^2*100+3*43*100^2-100^3 < 0 := by decide
theorem thetaRadius : 100*100^2 < 43*153^2 := by decide

#print axioms constantSmall
#print axioms derivativeLarge
#print axioms tailSmall
#print axioms roucheScalar
#print axioms centerRadius
#print axioms cubicAt43
#print axioms thetaRadius
end DiamondRingCertificate55
