import Std

namespace NBCubicEffective47

def B : Rat := 30000
def N : Rat := 500000000
def delta : Rat := 25/756

theorem tail_margin : (34:Rat)/3-1478/1512-41/4-2*delta = 5/126 := by unfold delta; grind

theorem tail_linear : (5:Rat)/126 ≥ 34/1050 ∧ (5:Rat)/126 ≥ 1/100 := by grind

theorem tail_derivative : (1:Rat)/3-1/1050>4/34 := by grind

theorem affine_slope : (101:Rat)/1512>1/1050 := by grind

theorem bad_mass_bound (b d u q : Rat) (hb : b=u+4*d) (hq : q≤2)
    (hu : 0≤u) (hd : q≤d) (hlarge : 16≤b) :
    u/1050+delta*(d-q)≥b/2100 := by
  unfold delta; grind

theorem bad_mass_bound_small_d (b d u q : Rat) (hb : b=u+4*d) (hq : q≤2)
    (hd : d≤q) (hlarge : 16≤b) : u/1050≥b/2100 := by grind

theorem small_mass_margin (b : Rat) (hb : b<16) : (1:Rat)/100>b/2100 := by grind

theorem log_anchor : (96:Nat)*(30000+2)<2^22 := by decide

theorem threshold_log : (500000000:Nat)<2^29 := by decide

theorem norm_budget : 4*B*B≤8*N ∧ N-B-8≥3*N/4 := by unfold B N; grind

theorem convex_error (s k : Rat) (h : k≤s) : (19*s+5*k-30)/36≤2*s/3 := by grind

theorem comparison_budget : (8/3)*B+2*((1+13/3)*(5*29+23)+(7/3)*(B+13))+5*(1+2/3)+40/3=665623/3 := by unfold B; grind

theorem strict_budget : 2100*(665623/3:Rat)<N := by unfold N; grind

#print axioms tail_margin
#print axioms tail_linear
#print axioms tail_derivative
#print axioms affine_slope
#print axioms bad_mass_bound
#print axioms bad_mass_bound_small_d
#print axioms small_mass_margin
#print axioms log_anchor
#print axioms threshold_log
#print axioms norm_budget
#print axioms convex_error
#print axioms comparison_budget
#print axioms strict_budget
end NBCubicEffective47
