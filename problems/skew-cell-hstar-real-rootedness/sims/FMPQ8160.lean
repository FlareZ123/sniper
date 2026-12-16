import Std

namespace FMPQ8160

-- Multiplicative binomial recurrence: chooseStep n k = binom(n,k) for k<=n.
def chooseStep (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => chooseStep n k * (n-k) / (k+1)

def choose (n k : Nat) : Nat := if k <= n then chooseStep n k else 0

def hcoef (s b c k : Nat) : Int :=
  (choose s k : Int) * choose b k -
  (if k == 0 then 0 else (choose (s+c-1) (k-1) : Int) * choose (b-c+1) (k+1))

def hCoeffs : List Int := (List.range 45).map (hcoef 45 44 6)
def revCoeffs := hCoeffs.reverse

structure Jet where
  v : Int
  u : Int
  w : Int
  denom : Int
  deriving DecidableEq, Repr

-- Process coefficients in decreasing degree order. Scaled Horner at -1/36.
def hornerStep (j : Jet) (co : Int) : Jet :=
  ⟨-j.v + co * (36*j.denom), -j.u+j.v, -j.w+2*j.u, 36*j.denom⟩

def witnessJet : Jet := (hCoeffs.drop 1).foldl hornerStep ⟨hCoeffs.head!,0,0,1⟩

def defect (j : Jet) : Int := j.u*j.u-j.v*j.w

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_jet : witnessJet =
  ⟨-6834552339493441306813169771159283676611658471155612342977337887771,
    268380440155532380338512593579809202456734991413949957592642134556008,
    -52098984675685608737652586390498533470544392988778080478138245813022756,
    36^44⟩ := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_defect : defect witnessJet =
  -284045176942362727345386895397107439925807698361549550014582109979811449061611548544372676984013490571053562599893573031471905362508220812 := by
  rw [exact_jet]
  decide

theorem negative_defect : defect witnessJet < 0 := by
  rw [exact_defect]
  decide

-- Algebraic product identity: multiplying by a linear factor of value h
-- sends (v,u,w) to (hv,hu+v,hw+2u). This identity is ring-theoretic.
theorem linear_factor_defect (h v u w : Rat) :
  (h*u+v)*(h*u+v)-(h*v)*(h*w+2*u) = h*h*(u*u-v*w)+v*v := by
  grind

theorem factor_preserves_nonnegative (h v u w : Rat) (H : 0 ≤ u*u-v*w) :
    0 ≤ (h*u+v)*(h*u+v)-(h*v)*(h*w+2*u) := by
  rw [linear_factor_defect]
  have square_nonneg (x : Rat) : 0 ≤ x*x := by
    by_cases hx : 0 ≤ x
    · exact Rat.mul_nonneg hx hx
    · have hnx : 0 ≤ -x := by grind
      have hn := Rat.mul_nonneg hnx hnx
      have heq : (-x)*(-x)=x*x := by grind
      rwa [heq] at hn
  have hs := square_nonneg h
  have vs := square_nonneg v
  exact Rat.add_nonneg (Rat.mul_nonneg hs H) vs

#print axioms exact_jet
#print axioms exact_defect
#print axioms negative_defect
#print axioms linear_factor_defect
#print axioms factor_preserves_nonnegative
end FMPQ8160
