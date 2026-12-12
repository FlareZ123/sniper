import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace QuaternionDirection3

-- Polynomial identities over integer coordinates. The analytic proof
-- uses the same identities over R and the standard complex embedding.
structure V where
  x : Int
  y : Int
  z : Int

def dot (u v : V) : Int := u.x*v.x+u.y*v.y+u.z*v.z
def cross (u v : V) : V := ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩
def add (u v : V) : V := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def neg (u : V) : V := ⟨-u.x,-u.y,-u.z⟩
def scale (k : Int) (u : V) : V := ⟨k*u.x,k*u.y,k*u.z⟩

-- Symmetric real matrix entries.
structure Sym where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int

def mv (L : Sym) (v : V) : V := ⟨L.a*v.x+L.d*v.y+L.e*v.z,L.d*v.x+L.b*v.y+L.f*v.z,L.e*v.x+L.f*v.y+L.c*v.z⟩
def tr (L : Sym) : Int := L.a+L.b+L.c
def second (L : Sym) : Int := L.a*L.b+L.a*L.c+L.b*L.c-L.d^2-L.e^2-L.f^2
def det (L : Sym) : Int := L.a*L.b*L.c+2*L.d*L.e*L.f-L.a*L.f^2-L.b*L.e^2-L.c*L.d^2

def K (w u : V) : V := cross u w

theorem triple (w u v : V) : dot u (K w v) = dot (cross u v) w := by
  cases w; cases u; cases v
  simp [dot,K,cross]
  grind

theorem skew_square (w u : V) : K w (K w u) = add (scale (dot w u) w) (scale (-dot w w) u) := by
  cases w; cases u
  simp [K,cross,dot,add,scale]
  congr 1 <;> grind

theorem skew_anti (L : Sym) (w u : V) :
  add (mv L (K w u)) (K w (mv L u)) = K (add (scale (tr L) w) (neg (mv L w))) u := by
  cases L; cases w; cases u
  simp [mv,K,cross,add,scale,neg,tr]
  congr 1 <;> grind

theorem symmetric_dot (L : Sym) (u v : V) : dot u (mv L v) = dot v (mv L u) := by
  cases L; cases u; cases v
  simp [dot,mv]
  grind

-- Real and imaginary components of Hermitian L+iK(w).
-- Its determinant is real: det L - w^t L w.
def detReal (L : Sym) (w : V) : Int :=
  L.a*L.b*L.c - L.a*(L.f^2+w.x^2) - L.b*(L.e^2+w.y^2) - L.c*(L.d^2+w.z^2)
  +2*((L.d*L.f-w.z*w.x)*L.e-(L.d*w.x+w.z*L.f)*w.y)

theorem complex_det (L : Sym) (w : V) : detReal L w = det L-dot w (mv L w) := by
  cases L; cases w
  simp [detReal,det,dot,mv]
  grind

-- q1 and q2 directly from the complex Hermitian quadratic forms:
-- q1 = b* (L-iK) b, q2 = ||(L-iK)b||^2, b=u+i v.
def q1 (L : Sym) (w u v : V) : Int := dot u (add (mv L u) (K w v)) + dot v (add (mv L v) (neg (K w u)))
def normSq (u : V) : Int := dot u u
def q2 (L : Sym) (w u v : V) : Int := normSq (add (mv L u) (K w v)) + normSq (add (mv L v) (neg (K w u)))

theorem q1_expand (L : Sym) (w u v : V) :
  q1 L w u v = dot u (mv L u)+dot v (mv L v)+2*dot (cross u v) w := by
  cases L; cases w; cases u; cases v
  simp [q1,dot,mv,add,neg,K,cross]
  grind

theorem q2_expand (L : Sym) (w u v : V) :
  q2 L w u v = normSq (mv L u)+normSq (mv L v) + normSq w*(normSq u+normSq v) - (dot w u)^2-(dot w v)^2
    +2*tr L*dot (cross u v) w-2*dot (cross u v) (mv L w) := by
  cases L; cases w; cases u; cases v
  simp [q2,normSq,dot,mv,add,neg,K,cross,tr]
  grind

-- p0 and angular part, abstracting the coordinate identities above.
theorem collect (s trL trL2 E N _theta P C d h : Int) :
  s^3+(trL2-2*N+4*d)*s^2+((E-N)^2-2*trL*P-4*(C+h))*s+P^2 =
  (s^3+(trL2-2*N)*s^2+((E-N)^2-2*trL*P-4*C)*s+P^2)+4*s*(s*d-h) := by grind

theorem coefficient_collapse (e1 e2 e3 Q q1 q2 : Int) :
  e2^2-2*e1*e3-4*q2+2*e1*q1-2*e2*Q+Q^2 = (e2-Q)^2-2*e1*(e3-q1)-4*q2 := by grind

theorem transpose_difference (P l C h theta eta : Int) :
  -2*l*(P+4*theta)-4*(C+h-4*l*theta+4*eta)-(-2*l*P-4*(C+h)) = 8*l*theta-16*eta := by grind

-- Quadratic nonnegativity forces zero mixed coefficient when a diagonal
-- is zero. Integer polynomial version of the PSD nullspace argument.
theorem psd_null (b c : Int) (hc : 0 ≤ c) (h : ∀ p q : Int, 0 ≤ 2*p*q*b+q*q*c) : b=0 := by
  by_cases hb : b=0
  · exact hb
  · exfalso
    have hbad := h (c+1) (-b)
    have hs : 0 < b*b := by
      by_cases hpos : 0 < b
      · exact Int.mul_pos hpos hpos
      · have hneg : b < 0 := by omega
        exact Int.mul_pos_of_neg_of_neg hneg hneg
    have hpos : 0 < (b*b)*(c+2) := Int.mul_pos hs (by omega)
    grind

#print axioms triple
#print axioms skew_square
#print axioms skew_anti
#print axioms symmetric_dot
#print axioms complex_det
#print axioms q1_expand
#print axioms q2_expand
#print axioms collect
#print axioms coefficient_collapse
#print axioms transpose_difference
#print axioms psd_null
end QuaternionDirection3
