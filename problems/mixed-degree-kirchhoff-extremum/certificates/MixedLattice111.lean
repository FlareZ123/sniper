import Std
namespace MixedLattice111

def q (a b d x y : Rat) : Rat := a*x*x+2*d*x*y+b*y*y

def ip (a b d x y u v : Rat) : Rat := (a*x+d*y)*u+(d*x+b*y)*v

theorem shift_identity (a b d x y u v : Rat) :
    q a b d (x-u) (y-v)-q a b d x y =
      q a b d u v-2*ip a b d x y u v := by
  simp [q, ip]
  grind

theorem cone_expansion (a b d x y u v m n : Rat) :
    q a b d (m*x+n*u) (m*y+n*v) -
      m*q a b d x y - n*q a b d u v =
      m*(m-1)*q a b d x y+n*(n-1)*q a b d u v+
        2*m*n*ip a b d x y u v := by
  simp [q, ip]
  grind

theorem cone_nonnegative (a b d x y u v m n : Rat)
    (hm : 0 <= m) (hn : 0 <= n)
    (hm1 : 0 <= m*(m-1)) (hn1 : 0 <= n*(n-1))
    (hq1 : 0 <= q a b d x y) (hq2 : 0 <= q a b d u v)
    (hip : 0 <= ip a b d x y u v) :
    m*q a b d x y+n*q a b d u v <= q a b d (m*x+n*u) (m*y+n*v) := by
  have h1 := Rat.mul_nonneg hm1 hq1
  have h2 := Rat.mul_nonneg hn1 hq2
  have h3 : 0 <= 2*m*n*ip a b d x y u v :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)<=2) hm) hn) hip
  have he := cone_expansion a b d x y u v m n
  grind

theorem cone_strip_transfer (a b d x y u v r s m n : Rat)
    (hm : 0 <= m) (hn : 0 <= n)
    (hm1 : 0 <= m*(m-1)) (hn1 : 0 <= n*(n-1))
    (hq1 : 0 <= q a b d x y) (hq2 : 0 <= q a b d u v)
    (hip : 0 <= ip a b d x y u v)
    (h1 : 2*ip a b d r s x y <= q a b d x y)
    (h2 : 2*ip a b d r s u v <= q a b d u v) :
    2*ip a b d r s (m*x+n*u) (m*y+n*v) <=
      q a b d (m*x+n*u) (m*y+n*v) := by
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 hm
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 hn
  have h5 := cone_nonnegative a b d x y u v m n hm hn hm1 hn1 hq1 hq2 hip
  simp [ip] at *
  grind

theorem adjacent_cones (a b d : Rat) (ha : d < a) (hb : d < b) (hd : 0 < d) :
    0 < ip a b d 1 0 0 1 ∧
    0 < ip a b d 1 0 1 (-1) ∧
    0 < ip a b d 1 (-1) 0 (-1) := by
  simp [ip]
  grind

theorem det_positive (a b d : Rat) (ha : d < a) (hb : d < b) (hd : 0 < d) :
    0 < a*b-d*d := by
  have h1 : 0 < a-d := by grind
  have h2 : 0 < b-d := by grind
  have h3 : 0 < b := by grind
  have h4 := Rat.mul_pos h1 h3
  have h5 := Rat.mul_pos hd h2
  grind

theorem vertex_numerators (a b d : Rat) (ha : d < a) (hb : d < b) (hd : 0 < d) :
    0 < b*(a-d) ∧ b*(a-d) < a*b-d*d ∧
    0 < a*(b-d) ∧ a*(b-d) < a*b-d*d := by
  have ha0 : 0 < a := by grind
  have hb0 : 0 < b := by grind
  have h1 := Rat.mul_pos hb0 (by grind : 0 < a-d)
  have h2 := Rat.mul_pos ha0 (by grind : 0 < b-d)
  have h3 := Rat.mul_pos hd (by grind : 0 < b-d)
  have h4 := Rat.mul_pos hd (by grind : 0 < a-d)
  grind

-- A times the unscaled circumcenter numerator equals det(A) times (a,b).
theorem vertex_linear_system (a b d : Rat) :
    a*(b*(a-d))+d*(a*(b-d)) = a*(a*b-d*d) ∧
    d*(b*(a-d))+b*(a*(b-d)) = b*(a*b-d*d) := by
  grind

theorem radius_numerator (a b d : Rat) :
    q a b d (b*(a-d)) (a*(b-d)) =
      a*b*(a+b-2*d)*(a*b-d*d) := by
  simp [q]
  grind

theorem vertex_equal_distances (a b d x y : Rat)
    (hx : 2*(a*x+d*y)=a) (hy : 2*(d*x+b*y)=b) :
    q a b d x y = q a b d (x-1) y ∧
    q a b d x y = q a b d x (y-1) := by
  simp [q]
  grind

-- The rational drift ratio uses D=1/c, beta=2(D-1)/D.
-- P is the numerator of G=1+B(1/2-beta), Q that of B+D*G.
def P (D : Rat) : Rat := -11*D^3+40*D^2-44*D+16

def Q (D : Rat) : Rat := -11*D^3+50*D^2-60*D+24

theorem drift_factor (D : Rat) :
    P D = (2-D)*(11*D^2-18*D+8) ∧
    Q D = P D+2*(5*D^2-8*D+4) := by
  simp [P,Q]
  grind

theorem G_positive_numerator (b : Rat) :
    1+b*b-2*b*b*b = (1-b)*(2*b*b+b+1) := by
  grind

theorem drift_numerators (D : Rat) :
    4*D^2*(D-1)+(5*D^2-8*D+4)*(4-3*D)=P D := by
  simp [P]
  grind

-- Multiply the A11>A12 test by 4a/A_w; A22>A12 follows D<2.
theorem leading_metric_gate (a D : Rat)
    (ha : 0 < a) (ha1 : a < 1) (hD : 1 < D) (hD2 : D < 2) :
    0 < D ∧ D*(a+1)>2*a ∧ D<2 := by
  have h := Rat.mul_pos (by grind : 0 < D-1) (by grind : 0 < a+1)
  grind

-- Homogenization of the obstruction polynomial. Evaluating at z=0
-- gives its degree-five coefficient in p, nonzero when t!=r.
def Ph (D z : Rat) : Rat := -11*D^3+40*D^2*z-44*D*z^2+16*z^3
def Qh (D z : Rat) : Rat := -11*D^3+50*D^2*z-60*D*z^2+24*z^3

def obstructionH (r t p z : Rat) : Rat :=
    let D := (t-r)*p+(3*t-r)*z
    (2*r*z-D)*(p+z)*Qh D z-D*(p+3*z)*Ph D z

theorem obstruction_top (r t p : Rat) :
    obstructionH r t p 0 = 22*(t-r)^4*p^5 := by
  simp [obstructionH,Ph,Qh]
  grind

#print axioms shift_identity
#print axioms cone_expansion
#print axioms cone_nonnegative
#print axioms cone_strip_transfer
#print axioms adjacent_cones
#print axioms det_positive
#print axioms vertex_numerators
#print axioms vertex_linear_system
#print axioms radius_numerator
#print axioms vertex_equal_distances
#print axioms drift_factor
#print axioms G_positive_numerator
#print axioms drift_numerators
#print axioms leading_metric_gate
#print axioms obstruction_top
end MixedLattice111
