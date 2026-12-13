import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RankOneMultiArc80

-- Integer verification of (x - x^3/6)^2 >= c/10000,
-- at x = 3.14 n/d. The analytic sine inequality is separate.
def sineGate (n d c : Nat) : Bool :=
  let a := 314*n
  let b := 100*d
  let num := 6*a*b^2-a^3
  let den := 6*b^3
  10000*num^2 >= c*den^2 && a^2 <= 6*b^2

theorem arcSineBounds :
  ([ (1,16,380), (1,12,669), (1,8,1460),
     (1,20,244), (1,10,953), (5,32,2215) ] : List (Nat × Nat × Nat)).all
    (fun (n,d,c) => sineGate n d c) = true := by decide

def eps (k : Nat) := (if k >= 230 then 1049 else 913) * (400-k) / 400

def ks : List Nat := [239,235,230,225,220,215,210,205,201]

theorem arcScalarGates : ks.all (fun k =>
  decide (97*(669-eps k) >= 15*669 ∧
          2215*(1200-(4*k+1)) > 1200*eps k ∧
          2*(k-200) <= 97 ∧
          (k >= 230 → 200*111 < 97*k) ∧
          97*(953-eps k) >= 15*953 ∧
          97*(1460-eps k) >= 15*1460 ∧
          97*(2215-eps k) >= 15*2215)) = true := by decide

theorem energyCoefficientGates :
  1460-669 >= 380 ∧ 953-669 >= 244 ∧
  2215-1460 <= 2*380 ∧ 380+669=1049 ∧ 244+669=913 := by decide

-- A nondecreasing list of word lengths has nondecreasing mean
-- when a zero-length element is included in the denominator.
theorem extendAverage (L t w : Nat) (h : L <= (t+1)*w) :
    L*(t+2) <= (L+w)*(t+1) := by
  have hw : w*(t+1) = (t+1)*w := Nat.mul_comm ..
  rw [Nat.add_mul, show t+2 = (t+1)+1 by omega, Nat.mul_add, Nat.mul_one, hw]
  omega

-- Exact integer cutoff and group-order conversion.
def F (m : Nat) := 1+(m+1)^2/4

theorem groupOrderBound : 2*F 326-2 = 53464 := by decide

#print axioms arcSineBounds
#print axioms arcScalarGates
#print axioms energyCoefficientGates
#print axioms extendAverage
#print axioms groupOrderBound

end RankOneMultiArc80
