import Std
set_option linter.unusedSimpArgs false

-- All declarations below check exact rational scalar identities used by the
-- written real-polynomial proof. No assertion of end-to-end formalization.
def n : Rat := 17
def a : Rat := 16/17
def b : Rat := -1/17
def p2 : Rat := a^2+16*b^2
def p3 : Rat := a^3+16*b^3
def p4 : Rat := a^4+16*b^4
def d2 : Rat := a^2-b^2
def d3 : Rat := a^3-b^3
def d4 : Rat := a^4-b^4

theorem square_coeffs :
    (61:Rat)^2 = 3721 ∧ 2*61*136 = (16592:Rat) ∧
    (136:Rat)^2 = 18496 ∧ (136:Rat)^2/17 = 1088 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem lap_p2sq : (3721:Rat)*120-16592*192/17+1088*18/17=260280 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem lap_p4 : -(16592:Rat)*48+18496*480/17-1088*18 = -293760 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem vertex_zero : (260280:Rat)*p2^2-293760*p4=0 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem vertex_trace_coeff :
    (3721:Rat)*6*p2^2-16592*(2*p4+12*p2*b^2)+18496*30*b^4-1088*12*p3*b = -6272 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem vertex_diag_coeff :
    (3721:Rat)*24*p2-16592*(12*p2*d2+16*d3)+18496*30*d4-1088*(18*d2^2+12*p3) = 106624 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem sum_vertex_zero : (106624:Int)-17*6272=0 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem vertex_gradient_coeff :
    (3721:Rat)*48*p2-16592*16*(d3+3*b^2)-1088*72*b*d2 = -51968 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem strict_root_ratio : (1:Rat)<68/61 ∧ (68:Rat)/61<4/3 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem two_root_integrality (k : Int) : 5*k*(17-k) ≠ 136 := by
  intro h
  have h' : 5*(k*(17-k)) = 136 := by
    simpa [Int.mul_assoc] using h
  omega

theorem simplex_ratio : (241:Rat)/272=17/16-3/17 ∧ (241:Rat)/272>1/2 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

theorem positive_rational_coeff : (61:Rat)/136+3/17=5/8 := by
  try simp only [p2,p3,p4,d2,d3,d4,a,b]
  grind

#print axioms square_coeffs
#print axioms lap_p2sq
#print axioms lap_p4
#print axioms vertex_zero
#print axioms vertex_trace_coeff
#print axioms vertex_diag_coeff
#print axioms sum_vertex_zero
#print axioms vertex_gradient_coeff
#print axioms strict_root_ratio
#print axioms two_root_integrality
#print axioms simplex_ratio
#print axioms positive_rational_coeff
