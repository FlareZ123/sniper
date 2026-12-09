import Std

namespace NonlinearCap110

-- Width of a positive weighted interval: the two contributions in
-- the local oscillation inequality are function oscillation and weight
-- oscillation, with no affine-weight assumption.
theorem weightedIntervalIdentity (wl wu fl fu : Nat)
    (hw : wl <= wu) (hf : fl <= fu) :
    wu * fu - wl * fl = wu * (fu - fl) + (wu - wl) * fl := by
  have hw' : wl * fl <= wu * fl := Nat.mul_le_mul_right fl hw
  have hf' : wu * fl <= wu * fu := Nat.mul_le_mul_left wu hf
  rw [Nat.mul_sub, Nat.sub_mul]
  omega

theorem weightedOscillationBound (wl wu fl fu : Nat)
    (hw : wl <= wu) (hf : fl <= fu) :
    wu * fu - wl * fl <= wu * (fu - fl) + fu * (wu - wl) := by
  rw [weightedIntervalIdentity wl wu fl fu hw hf, Nat.mul_comm fu]
  exact Nat.add_le_add_left (Nat.mul_le_mul_left (wu-wl) hf) _

-- If the mixing block leaves half the allowed seminorm and subtracts
-- no more than half the mean, the residual stays in the relative cone.
theorem residualCone (v k m m' : Nat)
    (hv : 2*v <= k*m) (hm : m <= 2*m') : v <= k*m' := by
  have h := Nat.mul_le_mul_left k hm
  have h2 : k*m <= 2*(k*m') := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  omega

-- Normalize a 1/4 contraction and a 1/2 additive amplitude charge.
-- The relative seminorm is preserved when the mass loses <=10%.
theorem blockCone (v k m m' : Nat)
    (hv : 4*v <= 3*(k*m)) (hm : 9*m <= 10*m') : v <= k*m' := by
  have h := Nat.mul_le_mul_left k hm
  rw [Nat.mul_left_comm k 9 m, Nat.mul_left_comm k 10 m'] at h
  omega

-- Discrete version of the short-overlap probability recurrence.
-- If A<=B and a newly forbidden suffix costs at most C, the next
-- avoidance mass is at least B-C; this is used only after the actual
-- conditional probability bound is established analytically.
theorem suffixCharge (u old charge upper : Nat)
    (hcharge : charge <= upper) (hu : old <= u + charge) :
    old - upper <= u := by omega

-- Exact scalar certificates for the continuous nonlinear period-two
-- example. The variable inverse weights at y=1/2 give p=2/3 and q=1/3.
def p : Rat := 2/3

def q : Rat := 1-p

def threshold : Rat := q/(1-p*p)

def Klinear : Rat := q*threshold/2

def Krapid : Rat := q

theorem pBounds : 0 < p /\ p < 1 := by decide +kernel

theorem thresholdExact : threshold = 3/5 := by decide +kernel

theorem linearLossConstant : Klinear = 1/10 := by decide +kernel

theorem linearHeightConstant : 1/Klinear = 10 := by decide +kernel

theorem rapidLossConstant : Krapid = 1/3 := by decide +kernel

theorem rapidLogSquared : 2*Krapid = 2/3 := by decide +kernel

-- Unit edge to the other germ overlaps the full source hole;
-- the two-step return multiplies by p and cannot increase it.
theorem unitOverlap : max (1 : Rat) (1*p) = 1 := by decide +kernel

theorem weightedOverlap : max p (p*p) = p := by decide +kernel

#print axioms weightedIntervalIdentity
#print axioms weightedOscillationBound
#print axioms residualCone
#print axioms blockCone
#print axioms suffixCharge
#print axioms pBounds
#print axioms thresholdExact
#print axioms linearLossConstant
#print axioms linearHeightConstant
#print axioms rapidLossConstant
#print axioms rapidLogSquared
#print axioms unitOverlap
#print axioms weightedOverlap

end NonlinearCap110
