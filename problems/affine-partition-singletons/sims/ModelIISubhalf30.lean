import Std

/- Arithmetic cores: the geometric and polynomial interpolation lemmas are
   given in the analytic proof, rather than formalized here. -/

theorem subhalf_zero_budget (m k s z E : Nat)
    (hk : k+s=m) (hz : z≤2*m+1) (hE : k+m+z=2*m+1+E) : s+1≤z := by omega

theorem subhalf_degree_gap (m k s : Nat)
    (hk : k+s=m) (hsmall : m<2*k) : 2*s<m ∧ s<k := by omega

theorem subhalf_weight_fiber_impossible (m k s z E n : Nat)
    (hk : k+s=m) (hz : 2*z≤m) (hE : k+m+z=2*m+1+E)
    (hn : m+1≤n+z+E) (hdeg : n≤s) : False := by omega

#print axioms subhalf_zero_budget
#print axioms subhalf_degree_gap
#print axioms subhalf_weight_fiber_impossible
