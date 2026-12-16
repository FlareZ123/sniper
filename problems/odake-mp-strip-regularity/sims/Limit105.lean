import Std

def rho (n Delta : Rat) : Rat := n*(2*Delta-1-n)

theorem spectral_gap (n e Delta : Rat) :
    rho n Delta-rho e Delta = (n-e)*(2*Delta-1-n-e) := by
  unfold rho
  grind

theorem finite_gap_positive (n e K Delta : Rat) (hn : n<=K) (he : e<=K)
    (hD : Delta>K+2) : 0<2*Delta-1-n-e := by grind

-- Degree at infinity drops the common quadratic leading term of B_k.
theorem reverse_leading_factor (Delta k m h : Rat) :
    -(2*(k-Delta)+m-h) = 2*Delta-2*k-m+h := by grind

theorem reverse_nonvanishing (Delta K e k m h w : Rat)
    (he : e<=K) (hD : Delta>K+2) (hm : m<=K+w-k)
    (hw : w-h=e-k+1) : 0<2*Delta-2*k-m+h := by grind

theorem pole_clear_budget (chi n n0 w L : Int) (hn : n<=n0) :
    chi+n+w-L+L-w<=chi+n0 := by omega

theorem shifted_pair_integrable (Delta K m n : Rat)
    (hm : m<=K) (hn : n<=K) (hD : Delta>K+2) :
    -2*Delta+m+n+2 < -1 := by grind

theorem composite_integrable (Delta K L chi n m : Rat)
    (hL : L>=0) (hn : chi+n<=K) (hm : m<=K)
    (hD : Delta>K+L+2) :
    -2*Delta+chi+n+m+L < -1 := by grind

theorem complement_delete_I (d k delta : Rat) (hd : d>=0) (hk : k>=0)
    (hD : delta<0) : 0<d+1-2*(delta-k) := by grind

theorem complement_insert_II (e k delta : Rat) (he : e<k) (hk : k>=0)
    (hD : delta<0) : e+2*delta-2*k<0 := by grind

#print axioms spectral_gap
#print axioms finite_gap_positive
#print axioms reverse_leading_factor
#print axioms reverse_nonvanishing
#print axioms pole_clear_budget
#print axioms shifted_pair_integrable
#print axioms composite_integrable
#print axioms complement_delete_I
#print axioms complement_insert_II
