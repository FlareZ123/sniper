import Std

def lam (n Delta : Rat) : Rat := n*(2*Delta-1-n)

theorem eigen_gap (n e Delta : Rat) : lam n Delta-lam e Delta=(n-e)*(2*Delta-1-n-e) := by
  unfold lam
  grind

theorem vertical_exponent (m n w L a b c j Delta : Rat)
    (hj : j<=a+b+c+1) :
    m-a+(n-w+L-2*Delta)-b+(w-L+j-c)<=m+n+1-2*Delta := by grind

theorem vertical_decay (m n Delta : Rat) (h : 2*Delta>m+n+1) : m+n+1-2*Delta<0 := by grind

theorem low_complement_moment (d dmin dj delta : Rat)
    (hm : 0<=dmin) (hj : dmin<=dj) (h : 2*delta<dmin+1) :
    2*(d-dj)+1<2*(d+1-delta) := by grind

theorem low_complement_gap (d dmin dj e delta : Rat)
    (hj : dmin<=dj) (he : e<=d) (h : 2*delta<dmin+1) :
    0<2*(d+1-delta)-1-(d-dj)-e := by grind

theorem inverse_reflect_scalar (d j k delta : Rat) (h : 2*delta=k+j+1) :
    (d-j)+(d-k)=2*(d+1-delta)-1 := by grind

theorem high_complement_threshold (d h delta : Rat) :
    delta>d+(1-h)/2 ↔ d+1-delta<(h+1)/2 := by grind

theorem boundary_zero_shift (d e : Rat) (h : d<e) :
    (d+1)/2-1 < ((e-1)+1)/2 := by grind

#print axioms eigen_gap
#print axioms vertical_exponent
#print axioms vertical_decay
#print axioms low_complement_moment
#print axioms low_complement_gap
#print axioms inverse_reflect_scalar
#print axioms high_complement_threshold
#print axioms boundary_zero_shift
