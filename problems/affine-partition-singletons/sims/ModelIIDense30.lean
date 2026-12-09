import Std

namespace ModelIIDense30

/-! Supporting arithmetic for the dense-complement obstruction. Geometry,
finite-field trace pattern counting, and the graph derivative identities are
proved in the analytic manuscript, not asserted as kernel formalized here. -/

theorem doubled_budget (q e rho d d2 excess : Int)
    (hr : 1 ≤ rho) (hd : q + 4 ≤ 4*d)
    (he : 2*excess = q-2*e-2*rho)
    (hc : 3*d-2*d2 ≤ excess) :
    q+4*e+16 ≤ 8*d2 := by omega

theorem six_pattern (q e d2 zeros : Int)
    (hlo : q+4*e+16 ≤ 8*d2)
    (hzlo : 16*d2-q ≤ 8*zeros)
    (hzhi : zeros ≤ 6*(e-1)) : 40*e ≥ q+80 := by omega

theorem seven_pattern (q e d2 zeros : Int)
    (hlo : q+4*e+16 ≤ 8*d2)
    (hzlo : 256*d2-9*q ≤ 128*zeros)
    (hzhi : zeros ≤ 7*(e-1)) : 768*e ≥ 23*q+1408 := by omega

theorem rank_six_relation (q e d2 zeros : Int)
    (hlo : q+4*e+16 ≤ 8*d2)
    (hzlo : 128*d2-5*q ≤ 64*zeros)
    (hzhi : zeros ≤ 7*(e-1)) : 384*e ≥ 11*q+704 := by omega

theorem rank_six_full_odd_relation (q e d2 zeros : Int)
    (hlo : q+4*e+16 ≤ 8*d2)
    (hzlo : 96*d2-7*q ≤ 32*zeros)
    (hzhi : zeros ≤ 7*(e-1)) : 176*e ≥ 5*q+416 := by omega

theorem no_seven (q e : Int) (hq : 0<q) (he : 36*(e-1) ≤ q)
    (h : 768*e ≥ 23*q+1408) : False := by omega

theorem no_six_dependency (q e : Int) (hq : 0<q) (he : 36*(e-1) ≤ q)
    (h : 384*e ≥ 11*q+704 ∨ 176*e ≥ 5*q+416) : False := by omega

theorem no_small_odd_circuit (q e d2 : Int)
    (he : 36*(e-1) ≤ q) (hlo : q+4*e+16 ≤ 8*d2)
    (h : d2 ≤ 5*(e-1)) : False := by omega

theorem no_small_even_circuit (q e d2 : Int) (hq : 0<q)
    (he : 36*(e-1) ≤ q) (hlo : q+4*e+16 ≤ 8*d2)
    (h : d2 ≤ 4*(e-1)) : False := by omega

theorem low_rank_budget (q e d : Int) (hq : 0<q)
    (he : 36*(e-1) ≤ q) (h : 8*d ≤ q-8+24*(e-1)) : 4*d ≤ q := by omega

theorem period_defect (q e k p : Nat) (hp : 0<p) (he : 0<e) (hel : e<p)
    (hq : p ∣ q) (hk : p ∣ k) (h : k+e=q) : False := by
  have hd : p ∣ e := by
    have h' : p ∣ k+e := h ▸ hq
    exact (Nat.dvd_add_iff_right hk).mpr h'
  have := Nat.le_of_dvd he hd
  omega

#print axioms doubled_budget
#print axioms six_pattern
#print axioms seven_pattern
#print axioms rank_six_relation
#print axioms rank_six_full_odd_relation
#print axioms no_seven
#print axioms no_six_dependency
#print axioms no_small_odd_circuit
#print axioms no_small_even_circuit
#print axioms low_rank_budget
#print axioms period_defect
end ModelIIDense30
