import Std

def energy (n delta : Rat) : Rat := n*(n+1-2*delta)

theorem pure_energy_gap (d e delta : Rat) :
  energy d delta-energy e delta = (d-e)*(d+e+1-2*delta) := by
  unfold energy
  grind

theorem singleton_moment_budget (n r J : Int) (hr : 2<=r) (h : 2*J=n+r-2) :
  n+r-1=2*J+1 ∧ n+1<=n+r-1 := by omega

theorem singleton_moment_max (n r J : Int) (hr : r<=n) (h : 2*J=n+r-2) : J<=n-1 := by omega

theorem central_bernoulli_identity (z : Rat) :
  (1-z)^4-(1-4*z)=z*z*(6-4*z+z*z) := by grind

theorem central_positive_factor (z : Rat) (h0 : 0<z) (h1 : z<1/4) :
  0<6-4*z+z*z := by
  have hz : 0<=z*z := Rat.mul_nonneg (Rat.le_of_lt h0) (Rat.le_of_lt h0)
  grind

theorem central_denominator (v : Rat) (h : v*v<1/4) : 0<1-4*v*v := by grind

theorem reflection_window_shift (d e D : Rat) (hl : d+e<D) (hu : D<d+e+2) :
  d+e-2*d-2<D-2*d-2 ∧ D-2*d-2<e-d := by grind

theorem d_one_mixed_window (e delta : Rat) (hl : (e+1)/2<delta) (hu : delta<(e+3)/2) :
  0<1-(e-2)+2*(delta-2) ∧ delta-2<(e-1)/2 := by grind

#print axioms pure_energy_gap
#print axioms singleton_moment_budget
#print axioms singleton_moment_max
#print axioms central_bernoulli_identity
#print axioms central_positive_factor
#print axioms central_denominator
#print axioms reflection_window_shift
#print axioms d_one_mixed_window
