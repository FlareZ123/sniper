import Std

set_option warningAsError true
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace GohDeficit52

def A : List Int := [1,3,4]
def B : List Int := [-13,-11,-10,-9,-8,-7,-6,-5,-4]
def sumset (a b : List Int) : List Int :=
  (a.flatMap fun x => b.map fun y => x+y).eraseDups

def prodset (a b : List Int) : List Int :=
  (a.flatMap fun x => b.map fun y => x*y).eraseDups

def D := sumset A B

theorem exact_base : (prodset A B).length = 26 ∧ (prodset A D).length = 25 := by decide

theorem exact_singletons : B.length = 9 ∧ D.length = 12 := by decide

theorem exact_pair13 : (prodset [1,3] B).length = 18 ∧ (prodset [1,3] D).length = 19 := by decide

theorem exact_pair14 : (prodset [1,4] B).length = 18 ∧ (prodset [1,4] D).length = 20 := by decide

theorem exact_pair34 : (prodset [3,4] B).length = 17 ∧ (prodset [3,4] D).length = 20 := by decide

theorem deficit_positive (L : Nat) (h : 10 ≤ L) :
    25 * (L*L) + 63*L + 36 < 26*(L*L) + 54*L + 27 := by
  have hsq : 10*L ≤ L*L := Nat.mul_le_mul_right L h
  omega

theorem deficit_unbounded (M L : Nat) (h : M + 10 ≤ L) :
    (25*(L*L) + 63*L + 36) + M < 26*(L*L) + 54*L + 27 := by
  have h10 : 10 ≤ L := by omega
  have hsq : 10*L ≤ L*L := Nat.mul_le_mul_right L h10
  omega

#print axioms exact_base
#print axioms exact_singletons
#print axioms exact_pair13
#print axioms exact_pair14
#print axioms exact_pair34
#print axioms deficit_positive
#print axioms deficit_unbounded
end GohDeficit52
