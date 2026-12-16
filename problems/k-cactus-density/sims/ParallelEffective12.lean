import Std
/-! Cleared-denominator scalar lemmas for the effective parallel-hub phase.
The graph, real-analytic and signed path-count arguments are in the manuscript. -/
namespace ParallelEffective12
def B : Nat := 10^30
def C1 : Nat := 10^12
def C3 : Nat := 10^9
theorem augmentation_error : 9*(160*729*((6+2)^2+6)+(512+512)*729)<C3 := by decide
theorem detachment_error : (6*40*64*729*((6+3)^2+6)+2*6*7*512*729+12 : Nat)<2*10^9 := by decide
theorem degree_error : 4*(90*C1+7*C3)<B := by decide
theorem coefficient_budget : (2*(2*5^5+1):Nat)<20000 := by decide

theorem large_overlap_gap (E l M d : Int) (hE : E>=3) (hM : M>=0)
    (hd : d>=100*E) (hl : 2*E*l<=(E-1)*M) :
    4*E*l*(d+2)<=(2*E-1)*M*d := by
  have p := Int.mul_nonneg (show 0<=(E-1)*M-2*E*l by omega) (show 0<=2*(d+2) by omega)
  have q := Int.mul_nonneg (show 0<=d-4*(E-1) by omega) hM
  grind

theorem small_overlap_gap (E l M d G R : Int) (hE : E>=3) (hd : d>=1)
    (hl : 2*E*l<=(E-1)*M) (hg : G<=l*d+R) (hr : 4*E*R<=M*d) :
    4*E*G<=(2*E-1)*M*d := by
  have p := Int.mul_nonneg (show 0<=(E-1)*M-2*E*l by omega) (show 0<=2*d by omega)
  have q := Int.mul_nonneg (show 0<=l*d+R-G by omega) (show 0<=4*E by omega)
  grind

theorem cancellation (f p : Int) : (1-f)*(1+p)=1+p-f-f*p := by grind

theorem peel_neighbor_bound (a E Q P : Int) (hQ : Q>0) (_ha : a>=0)
    (hE : E>=1) (hp : E*P>=Q) (hc : a*P<=Q) : a<=E := by
  by_cases h : a<=E
  · exact h
  · have hP : P>0 := by
      by_cases hh : P>0
      · exact hh
      · have p := Int.mul_nonneg (show 0<=E by omega) (show 0<=-P by omega)
        grind
    have p := Int.mul_pos (show 0<a-E by omega) hP
    grind

#print axioms augmentation_error
#print axioms detachment_error
#print axioms degree_error
#print axioms coefficient_budget
#print axioms large_overlap_gap
#print axioms small_overlap_gap
#print axioms cancellation
#print axioms peel_neighbor_bound
end ParallelEffective12
