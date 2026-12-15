import Lean
set_option maxHeartbeats 1000000

theorem six_projections_injective (a b c d e f : Int)
    (h1 : 9*a+4*b+c+12*d+6*e+4*f=0)
    (h2 : 4*a+b+c+4*d-4*e-2*f=0)
    (h3 : 9*a+b+4*c+6*d+12*e+4*f=0)
    (h4 : a+b+4*c-2*d-4*e+4*f=0)
    (h5 : 4*a+b+c-4*d+4*e-2*f=0)
    (h6 : 4*a+9*b+c+12*d+4*e+6*f=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  have ta : (20 : Int) * (9*a+4*b+c+12*d+6*e+4*f) + (-5 : Int) * (4*a+b+c+4*d-4*e-2*f) + (-10 : Int) * (9*a+b+4*c+6*d+12*e+4*f) + (6 : Int) * (a+b+4*c-2*d-4*e+4*f) + (10 : Int) * (4*a+b+c-4*d+4*e-2*f) + (-9 : Int) * (4*a+9*b+c+12*d+4*e+6*f) = 80*a := by
    clear h1 h2 h3 h4 h5 h6
    omega
  rw [h1, h2, h3, h4, h5, h6] at ta
  have za : a=0 := by
    clear h1 h2 h3 h4 h5 h6
    omega
  have tb : (-20 : Int) * (9*a+4*b+c+12*d+6*e+4*f) + (5 : Int) * (4*a+b+c+4*d-4*e-2*f) + (-10 : Int) * (9*a+b+4*c+6*d+12*e+4*f) + (-2 : Int) * (a+b+4*c-2*d-4*e+4*f) + (30 : Int) * (4*a+b+c-4*d+4*e-2*f) + (33 : Int) * (4*a+9*b+c+12*d+4*e+6*f) = 240*b := by
    clear h1 h2 h3 h4 h5 h6
    omega
  rw [h1, h2, h3, h4, h5, h6] at tb
  have zb : b=0 := by
    clear h1 h2 h3 h4 h5 h6
    omega
  have tc : (-100 : Int) * (9*a+4*b+c+12*d+6*e+4*f) + (65 : Int) * (4*a+b+c+4*d-4*e-2*f) + (70 : Int) * (9*a+b+4*c+6*d+12*e+4*f) + (-2 : Int) * (a+b+4*c-2*d-4*e+4*f) + (-30 : Int) * (4*a+b+c-4*d+4*e-2*f) + (33 : Int) * (4*a+9*b+c+12*d+4*e+6*f) = 240*c := by
    clear h1 h2 h3 h4 h5 h6
    omega
  rw [h1, h2, h3, h4, h5, h6] at tc
  have zc : c=0 := by
    clear h1 h2 h3 h4 h5 h6
    omega
  have td : (-20 : Int) * (9*a+4*b+c+12*d+6*e+4*f) + (25 : Int) * (4*a+b+c+4*d-4*e-2*f) + (20 : Int) * (9*a+b+4*c+6*d+12*e+4*f) + (-16 : Int) * (a+b+4*c-2*d-4*e+4*f) + (-30 : Int) * (4*a+b+c-4*d+4*e-2*f) + (9 : Int) * (4*a+9*b+c+12*d+4*e+6*f) = 240*d := by
    clear h1 h2 h3 h4 h5 h6
    omega
  rw [h1, h2, h3, h4, h5, h6] at td
  have zd : d=0 := by
    clear h1 h2 h3 h4 h5 h6
    omega
  have te : (-20 : Int) * (9*a+4*b+c+12*d+6*e+4*f) + (-5 : Int) * (4*a+b+c+4*d-4*e-2*f) + (20 : Int) * (9*a+b+4*c+6*d+12*e+4*f) + (-16 : Int) * (a+b+4*c-2*d-4*e+4*f) + (9 : Int) * (4*a+9*b+c+12*d+4*e+6*f) = 240*e := by
    clear h1 h2 h3 h4 h5 h6
    omega
  rw [h1, h2, h3, h4, h6] at te
  have ze : e=0 := by
    clear h1 h2 h3 h4 h5 h6
    omega
  have tf : (60 : Int) * (9*a+4*b+c+12*d+6*e+4*f) + (-55 : Int) * (4*a+b+c+4*d-4*e-2*f) + (-30 : Int) * (9*a+b+4*c+6*d+12*e+4*f) + (34 : Int) * (a+b+4*c-2*d-4*e+4*f) + (-21 : Int) * (4*a+9*b+c+12*d+4*e+6*f) = 240*f := by
    clear h1 h2 h3 h4 h5 h6
    omega
  rw [h1, h2, h3, h4, h6] at tf
  have zf : f=0 := by
    clear h1 h2 h3 h4 h5 h6
    omega
  exact ⟨za,zb,zc,zd,ze,zf⟩

theorem endpoint_int_bound (d : Int)
    (h1 : -2 < 4*d+1) (h2 : 4*d+1 < 3) : d=0 := by omega

theorem interior_int_bound (d : Int) (h1 : -1 < d) (h2 : d < 1) : d=0 := by omega

#print axioms six_projections_injective
#print axioms endpoint_int_bound
#print axioms interior_int_bound
