import Std

def kI (v delta : Rat) : Rat := v + 1/2 - delta
def kII (v delta : Rat) : Rat := v + 1/2 + delta

theorem virtual_energy_square (A C v : Rat) :
    -(2*A-v-1)*(2*C+v) = (kI v (A-C))^2-(A+C-1/2)^2 := by
  unfold kI
  grind

theorem virtual_cross_gap (A C v w : Rat) :
    -(2*A-v-1)*(2*C+v) - (-(2*C-w-1)*(2*A+w)) =
      (v+w+1)*(v-w-2*(A-C)) := by grind

theorem balanced_nonnegative (v delta : Rat) (hv : v>=0) (hd1 : delta>= -1/2)
    (hd2 : delta<=1/2) : kI v delta>=0 ∧ kII v delta>=0 := by
  unfold kI kII
  grind

theorem balanced_order (v w delta : Rat) (h : v+1<=w)
    (hd1 : delta>= -1/2) (hd2 : delta<=1/2) :
    kI v delta<=kII w delta ∧ kII v delta<=kI w delta := by
  unfold kI kII
  grind

theorem balanced_size (A C n M : Rat) (hn : n>=M-1) (ha : n<2*A-1)
    (hd : A-C<=1/2) : A>M/2 ∧ C>(M-1)/2 := by grind

theorem shifted_degree_bounds (A C k d e s : Rat) (hA : d<2*A-1)
    (hC : e<2*C-1) (hC0 : C>0) (hs : s<=k-1) :
    d-k<2*(A-k/2)-1 ∧ e+k<2*(C+k/2)-1 ∧ s<2*(C+k/2)-1 := by grind

theorem inverse_scalar_nonzero (delta : Rat) (k j h : Int) (h1 : j<k)
    (h2 : h<j) (hd : delta>=(k : Rat)-1/2) :
    2*delta-(j : Rat)-(h : Rat)-1>0 := by
  have hj : (j : Rat) <= (k : Rat)-1 := by exact_mod_cast (show j<=k-1 by omega)
  have hh : (h : Rat) <= (j : Rat)-1 := by exact_mod_cast (show h<=j-1 by omega)
  grind

theorem reflection_preserves (T n r : Int) (hr : r=T-n) (hn : n<=T) (h : T<=2*n-1) :
    r>=0 ∧ r<n ∧ T>2*r-1 := by omega

theorem folded_energy_sign (n e c : Rat) :
    (n-e)*(2*c-n-e) = (e-c)^2-(n-c)^2 := by grind

theorem maya_parity (r a b : Nat) (ha : a<=r) :
    (r-a+b)%2=0 ↔ r%2=(a+b)%2 := by omega

theorem gamma_factor_range (M k l : Int) :
    (k-1<=l ∧ l<=M-3) ↔ (k<=l+1 ∧ l+1<=M-2) := by omega

theorem normalization_phase (M : Int) :
    M*(M-1)-(M-2)*(M-3)-2=4*(M-2) := by grind

theorem anchor_degree (mI mII : Int) (M : Int) (hM : M=mI+mII) :
    M*(M-1)-mI*(mI-1)-mII*(mII-1)=2*mI*mII := by grind

#print axioms virtual_energy_square
#print axioms virtual_cross_gap
#print axioms balanced_nonnegative
#print axioms balanced_order
#print axioms balanced_size
#print axioms shifted_degree_bounds
#print axioms inverse_scalar_nonzero
#print axioms reflection_preserves
#print axioms folded_energy_sign
#print axioms maya_parity
#print axioms gamma_factor_range
#print axioms normalization_phase
#print axioms anchor_degree
