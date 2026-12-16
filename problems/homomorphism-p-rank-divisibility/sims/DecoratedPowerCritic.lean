import Std

-- Scalar cores only: the group, orbit and subspace arguments are prose.
theorem rankTwoPartition (p x z : Int) :
    (x-z)*(x-p*z)+(p+1)*(z-1)*(x-z)+(z-1)*(z-p) = (x-1)*(x-p) := by
  grind

theorem glTwoOrder (p : Int) :
    (p*p-1)*(p*p-p) = p*(p-1)^2*(p+1) := by
  grind

theorem insideOrbit0 (p : Int) :
    p*(p-1)*(p^2-1) = p*(p-1)^2*(p+1) := by
  grind

theorem insideOrbit1 (p : Int) :
    p*(p-1)*(p-1) = p*(p-1)^2 := by
  grind

theorem weightedFall (M n a b : Nat) (h : M ∣ n*a) :
    M ∣ n*a*b := by
  exact Nat.dvd_mul_right_of_dvd h b

theorem constrainedThenFree (x z p v : Int) :
    (z-v)*(x-p) = z*x-z*p-v*x+v*p := by
  grind

theorem rankTwoP3Weights :
    (3*(3-1)^2*(3+1), 3*(3-1)^2, 3*(3-1)) = (48,12,6) := by decide

#print axioms rankTwoPartition
#print axioms glTwoOrder
#print axioms insideOrbit0
#print axioms insideOrbit1
#print axioms weightedFall
#print axioms constrainedThenFree
#print axioms rankTwoP3Weights
