import Lean

/- Scalar algebra for the unrestricted logarithmic deficit. The network
   identities, cycle packing, entropy and asymptotic arguments are analytic. -/
namespace NBUnrestrictedLog24

/-- Component identity with local tree degree and external bridge ports. -/
theorem component_weight (rho w s beta k : Rat)
    (hw : w*(k-1)=rho+1/6) :
    w*(k-beta-s)=rho+1/6-(s-1)/6-beta/6+(1/6-w)*(s-1+beta) := by grind

/-- The expected number of selected high-high paths is at most the high
    tree-degree excess. Counting reciprocal incidences bounds high vertices. -/
theorem high_count (H y B Qs Q3 E P Q : Rat)
    (hE : E <= y) (hP : 2*E+P=H+y) (hQ : Q<=Q3)
    (h : H-B/4 <= (8/5)*E+Qs+(P+Q)/4) :
    H <= (9/5)*y+(4/3)*Qs+Q3/3+B/3 := by grind

/-- Cubic incidence correction accounts for external cubic ports N. -/
theorem nonport_count (H L N y B Qs Q3 D : Rat)
    (hy : 0<=y) (hB : 0<=B) (hs : 0<=Qs) (h3 : 0<=Q3)
    (hH : H<=(9/5)*y+(4/3)*Qs+Q3/3+B/3)
    (hL : Q3=L-H+2+y-N)
    (hD : (y+B)/36+Qs/10+Q3/30<=D) : H+L-N+2<=94*D := by grind

/-- A moderate incoming current pays through omission or opposite overlap. -/
theorem moderate_port (a ap q e : Rat) (ha : e<=a) (ha1 : a<=1-e)
    (hq : 0<=q) (hap : 0<=ap) (hs : a+ap+q=1) (he : 0<=e) :
    e<=q+2*a*ap := by
  by_cases h : a<=1/2
  · have h1 := Rat.mul_nonneg (show 0<=1-2*a by grind) (show 0<=q+a by grind)
    have h2 : q+2*a*ap-a=(1-2*a)*(q+a) := by grind
    grind
  · have h1 := Rat.mul_nonneg (show 0<=2*a-1 by grind) hap
    grind

/-- At most one suppressed source path affects the comparison of the two
    overlap sums. The universal nonzero variance absorbs the exceptions. -/
theorem component_branch_count (b N D S Sk E Q3 : Rat)
    (hb : b-N<=108*D) (hD : 1/108<=D) (hS : 0<=S)
    (hE : D+S<=E) (hSk : Sk<=S+1/2) (hQ : Q3<=30*D)
    (hN : N<=b/4+2+144*(Q3+2*Sk)) : b<=30000*E := by grind

/-- Subdivided paths and all external incidences can be paid by the same
    rooted component charge. -/
theorem component_structure (b h t E D Qs B N : Rat)
    (hb : b<=30000*E) (hh : h<=b-1+Qs) (ht : t=B+N)
    (hN : N<=b) (hB : B<=36*D) (hQ : Qs<=10*D) (hD : D<=E) (hE : 0<=E) :
    b+h+t<=100000*E := by grind

/-- The original versus suppressed variance difference is at most 5D.
    At a degree-two source allow the constant 5/2. -/
theorem component_degree_two (R D E diff : Rat)
    (hD : 1/108<=D) (hE : D<=E) (hdiff : diff<=5*D)
    (h : R+D-diff-5/2<=E) : R<=275*E := by grind

theorem combine_structure (b h t R E : Rat)
    (h1 : b+h+t<=100000*E) (h2 : R<=275*E) (he : 0<=E) :
    b+h+t+R<=1000000*E := by grind

/-- Uniform nontriangle cap gap permits keeping a tiny fraction of the
    entire charge, additively to the sharp 2/3 leaf contribution. -/
theorem bad_leaf_reserve (E : Rat) (h : 2/3+1/1000<=E) :
    2/3+E/1000<=E := by grind

/-- Choosing epsilon to make the good paths contain at most half the
    selected mass leaves a superlinear packing reserve. -/
theorem packing (M R e b m : Rat)
    (h : M*e<=R+864*e^3*b*m) (hc : 1728*e^2*b*m=M) : M*e<=2*R := by
  have h1 : 1728*e^3*b*m=M*e := by rw [<- hc]; grind
  grind

/-- The structural reserve pays the missing dense-core mass. Written
    without division: if x=o(s) and x<=c*K, then x^2/s=o(K). -/
theorem density_absorb (x K c s e : Rat)
    (hx : 0<=x) (hK : 0<=K) (hc : 0<=c) (he : 0<=e)
    (h1 : x<=c*K) (h2 : x<=e*s) : x*x<=c*K*e*s := by
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 hx
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.mul_nonneg hc hK)
  grind

#print axioms component_weight
#print axioms high_count
#print axioms nonport_count
#print axioms moderate_port
#print axioms component_branch_count
#print axioms component_structure
#print axioms component_degree_two
#print axioms combine_structure
#print axioms bad_leaf_reserve
#print axioms packing
#print axioms density_absorb
end NBUnrestrictedLog24
