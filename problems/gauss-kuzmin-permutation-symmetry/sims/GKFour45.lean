import Std
namespace GKFour45

def q (a b c d : Int) : Int := a*b*c*d+a*b+a*d+c*d+1
def p (b c d : Int) : Int := b*c*d+b+d
def A (a b c d : Int) : Int := q a b c d+p b c d
def B (a b c d : Int) : Int := q a b c d+p c b a
def R (a b c d : Int) : Int := q a b c d+p b c d+p c b a+b*c+1
def D (a b c d : Int) : Int := A a b c d*B a b c d

theorem adjacent_swap (a b c d : Int) :
  D a b c d-D a b d c = (c-d)*
   ((a*(a+1)*b*b-(2*a*a-1)*b-2*a)*(c*d+1)-a*(a+1)*(c+d+1)) := by
  simp [D,A,B,q,p]; grind

theorem interior_swap (a b c d : Int) :
  D a b c d-D a c b d = (a-d)*(b-c)*
   (2*a*b*c*d+a*b*c+a*b+a*c+2*a*d+a+b*c*d+b*c+b*d+b+c*d+c+d+3) := by
  simp [D,A,B,q,p]; grind

theorem nonadjacent_swap (a b c d : Int) :
  D a b c d-D a d c b = c*(b-d)*
   (c*((a*a-a-1)*b*d-b-d-1)+(a*a-a-1)*(b+d)-2) := by
  simp [D,A,B,q,p]; grind

theorem adjacent_b2 (a c d : Int) :
  (2*c-a)*(2*d-a)-(a*a+2*a-4) = 2*(2*(c*d+1)-a*(c+d+1)) := by grind

theorem determinant (a b c d : Int) : q a b c d*R a b c d-D a b c d=1 := by
  simp [q,R,D,A,B,p]; grind

theorem cyclic_q (a b c d : Int) : q a b c d-q a c d b = (a-b)*d+c*(d-a) := by
  simp [q]; grind

theorem cyclic_R (a b c d : Int) :
  R a b c d-R a c d b = q a b c d-q a c d b+c*(a+1)*(b-d) := by
  simp [R,q,p]; grind

theorem cyclic_direct (a b c d : Int) (h1 : A a b c d=A a c d b) (h2 : B a b c d=B a c d b) :
  d*(d-b)=(d-a-1)*(d-c) ∧ a*c*(d-b)= -2*(d-c) := by
  simp [A,B,q,p] at h1 h2
  constructor <;> grind

theorem cyclic_cross (a b c d : Int) (h1 : A a b c d=B a c d b) (h2 : B a b c d=A a c d b) :
  c*(d-a)=(a-b)*(d*(c-1)+1) ∧ c*(b-1)*(d-a)=(a-b)*(d+1) := by
  simp [A,B,q,p] at h1 h2
  constructor <;> grind

theorem opposite_q (a b c d : Int) : q a b c d-q b a d c=a*d-b*c := by simp [q]; grind

theorem opposite_R (a b c d : Int) : R a b c d-R b a d c=b*c*(a+d)-a*d*(b+c) := by
  simp [R,q,p]; grind

theorem opposite_cross (a b c d : Int) (h1 : A a b c d=B b a d c) (h2 : B a b c d=A b a d c) :
  d*(b-1)*(a-c)=c*(d-b) ∧ c*(a-1)*(d-b)=d*(a-c) := by
  simp [A,B,q,p] at h1 h2
  constructor <;> grind

theorem opposite_direct (a b c d : Int) (h1 : A a b c d=A b a d c) (h2 : B a b c d=B b a d c) :
  (b-a)*(d*(c-1)+1)=(b+1)*(c-d) ∧ (c-d)*(b*(a-1)+1)=(d+1)*(b-a) := by
  simp [A,B,q,p] at h1 h2
  constructor <;> grind

theorem disjoint_q (a b c d : Int) : q a b c d-q b d a c=a*d-b*c+(a-d)*(b-c) := by
  simp [q]; grind

theorem disjoint_R (a b c d : Int) : R a b c d-R b d a c=(a-d)*(b-c)+b*c*(a+d)-a*d*(b+c) := by
  simp [R,q,p]; grind

theorem disjoint_direct (a b c d : Int) (h1 : A a b c d=A b d a c) (h2 : B a b c d=B b d a c) :
  b*c*(a-d)=(a*d+2)*(b-c) ∧
  b*c*(a+d-2)-a*d*(b+c-2)+2*(a-d)*(b-c)=0 := by
  simp [A,B,q,p] at h1 h2
  constructor <;> grind

/- The exact resultant of two linear-in-a equations in the direct matching
   sector after writing d=c+k. -/
def F (a b c k : Int) : Int := b*c*(a-c-k)-(a*(c+k)+2)*(b-c)
def G (a b c k : Int) : Int := b*c*(a+c+k-2)-a*(c+k)*(b+c-2)+2*(a-c-k)*(b-c)
def res (b c k : Int) : Int :=
  b*b*c*c*k-b*b*c*c+b*b*c*k*k-3*b*b*c*k-b*b*k*k+b*b*k-2*b*b+
  2*b*c*c*c+3*b*c*c*k+b*c*c+b*c*k*k+2*b*c-2*b*k-
  c*c*c*c-2*c*c*c*k-c*c*c-c*c*k*k-c*c*k+2*c*k

theorem direct_resultant (a b c k : Int) :
  (F 1 b c k-F 0 b c k)*G a b c k-(G 1 b c k-G 0 b c k)*F a b c k = -2*res b c k := by
  simp [F,G,res]; grind

/- For matched D+1 factors the equation in the endpoint product m has
   discriminant 4 n^3 z^2(5n+4y+4), where n=bc, y=b+c, z=(b-c)^2. -/
def qa (n y z : Int) : Int := z*(y+1)*(y+1)-n*n
def qb (n y z : Int) : Int := -2*n*z*(y+1)+2*n*n*n-4*n*n*z
def qc (n z : Int) : Int := n*n*(z-n*n)

theorem qr_quadratic (m n y z : Int) :
  qa n y z*m*m+qb n y z*m+qc n z = z*(m*(y+1)-n)*(m*(y+1)-n)-n*n*(n-m)*(n-m)-4*m*n*n*z := by
  simp [qa,qb,qc]; grind

theorem qr_discriminant (n y z : Int) :
  qb n y z*qb n y z-4*qa n y z*qc n z-4*n*n*n*z*z*(5*n+4*y+4) = 4*n*n*n*n*z*(y*y-4*n-z) := by
  simp [qa,qb,qc]; grind

#print axioms adjacent_swap
#print axioms interior_swap
#print axioms nonadjacent_swap
#print axioms adjacent_b2
#print axioms determinant
#print axioms cyclic_q
#print axioms cyclic_R
#print axioms cyclic_direct
#print axioms cyclic_cross
#print axioms opposite_q
#print axioms opposite_R
#print axioms opposite_cross
#print axioms opposite_direct
#print axioms disjoint_q
#print axioms disjoint_R
#print axioms disjoint_direct
#print axioms direct_resultant
#print axioms qr_quadratic
#print axioms qr_discriminant
end GKFour45
