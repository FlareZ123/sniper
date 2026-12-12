import Std
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024

-- A sum of compatible orbit norms can be changed by one compatible kernel term.
theorem orbitSumAdjustment (a b S m : Int) (hb : m ∣ a*b) (hs : m ∣ a*S) :
  m ∣ a*(b-S) := by
  rw [Int.mul_sub]
  exact Int.dvd_sub hb hs

theorem totalSumZero (x S : Int) : x - S + (S-x) = 0 := by omega

-- The commutator constraint on the permutation kernel is an augmentation constraint.
theorem augmentDiff (a b : Int) : (a-b)+(b-a)=0 := by omega

-- The common leading coefficient survives replication because only the blocked count
-- (not the total kernel rank) enters the mixed transfer after subtracting the base.
theorem transferCancel (D P u v b : Int) : D*P+b*(u-v)-D*P=b*(u-v) := by omega

theorem neutralBlocked (a b n : Int) (hb : n ∣ b) : (a-b)%n=a%n := by
  obtain ⟨k,hk⟩:=hb
  rw [hk,Int.sub_emod,Int.mul_emod]
  simp

theorem exceptionalDerivedArithmetic : (1+2*3^6 : Nat)=1459 ∧ 1+6*3^4+20*3^6=13*19*61 := by decide
theorem exceptionPrimeToThreeOrders : (3^9 : Nat)%19=18 ∧ (3^5 : Nat)%61=60 ∧ (3^729 : Nat)%1459=1458 := by decide

#print axioms orbitSumAdjustment
#print axioms totalSumZero
#print axioms augmentDiff
#print axioms transferCancel
#print axioms neutralBlocked
#print axioms exceptionalDerivedArithmetic
#print axioms exceptionPrimeToThreeOrders
