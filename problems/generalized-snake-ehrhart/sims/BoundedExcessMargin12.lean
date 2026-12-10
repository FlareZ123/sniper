import Std
set_option grind.warning false

theorem polynomial_prefix_error (J : Int) (hJ : 1 ≤ J) :
    43*(2*J+1)*(2*J+2) < 512*J*(J+1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ J by omega) (show 0 ≤ J by omega)
  grind
#print axioms polynomial_prefix_error
