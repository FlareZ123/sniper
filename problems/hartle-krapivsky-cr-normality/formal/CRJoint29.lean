import Std

namespace CRJoint29

-- Exact rational frontier values, using a pi^2-scaled b,d where appropriate.
-- At x=0 the parameters (H,q,D)=(1,1/3,1).
def age (h D : Rat) : Rat := 2*D/(3*D+h)
def bcoord (h q D : Rat) : Rat := 8*D*D*q/(3*D+h)^3
def dcoord (h D : Rat) : Rat := 4*D/(3*D+h)^2

theorem leafExtremum : age 1 1 = 1/2 ∧ bcoord 1 (1/3) 1 = 1/24 ∧ dcoord 1 1 = 1/4 := by decide +kernel

-- At H=0, q=1/2, D=pi^2/4, the rescaled parameters are exact.
-- Verify the three scaled constants with D normalized to 1/4.
theorem degreeExtremumScaled : age 0 (1/4) = 2/3 ∧ bcoord 0 (1/2) (1/4) = 16/27 ∧ dcoord 0 (1/4) = 16/9 := by decide +kernel

theorem protectedExtremumScaled : ((2/3 : Rat)^3)/2 = 4/27 := by decide +kernel

theorem frontierConsistencyLeaf : (1/24 : Rat) = (1/2)*(1/4)/3 := by decide +kernel

theorem frontierConsistencyDegree : (16/27 : Rat) = (2/3)*(16/9)/2 := by decide +kernel

-- For K=2 verify exact covariance determinants and Lyapunov entries
-- by independent rational arithmetic. Matrix ordering (L,X20,X21).
def C : Fin 3 → Fin 3 → Rat := fun i j =>
  match i.val, j.val with
  | 1, 0 => -1/3
  | 1, 2 => 1
  | 2, 0 => 2/3
  | 2, 2 => -2
  | _, _ => 0

def G : Fin 3 → Fin 3 → Rat := fun i j =>
  match i.val,j.val with
  | 0,0 => 1/4
  | 0,1 | 1,0 => -1/12
  | 0,2 | 2,0 => -1/4
  | 1,1 => 5/36
  | 1,2 | 2,1 => -1/36
  | _,_ => 17/36

def S : Fin 3 → Fin 3 → Rat := fun i j =>
  match i.val,j.val with
  | 0,0 => 1/4
  | 0,1 | 1,0 => -7/36
  | 0,2 | 2,0 => -1/36
  | 1,1 => 41/180
  | 1,2 | 2,1 => -11/540
  | _,_ => 47/540

def prod (A B : Fin 3 → Fin 3 → Rat) (i j : Fin 3) : Rat := A i 0*B 0 j + A i 1*B 1 j + A i 2*B 2 j

theorem lyapunovResidual : ∀ i j : Fin 3, S i j - prod C S i j - prod S (fun u v => C v u) i j = G i j := by decide +kernel

def det (A : Fin 3 → Fin 3 → Rat) : Rat :=
  A 0 0*(A 1 1*A 2 2-A 1 2*A 2 1)-A 0 1*(A 1 0*A 2 2-A 1 2*A 2 0)+A 0 2*(A 1 0*A 2 1-A 1 1*A 2 0)

theorem covarianceMinors : S 0 0 = 1/4 ∧ S 0 0*S 1 1-S 0 1*S 1 0 = 31/1620 ∧ det S = 17/14580 := by decide +kernel

#print axioms leafExtremum
#print axioms degreeExtremumScaled
#print axioms protectedExtremumScaled
#print axioms frontierConsistencyLeaf
#print axioms frontierConsistencyDegree
#print axioms lyapunovResidual
#print axioms covarianceMinors
end CRJoint29
