import Std

namespace RungeRankTwo5

def A (d : Int) := 2*d^2-2*d+1
def L (d : Int) := 4*d-3
def T (d : Int) := A d-L d
def R (d j : Int) := (3*d-1)*(2*d-2*j-1)
def X (d j : Int) := A d-j*L d
def Y (d j : Int) := A d+(d-j)*L d
def W (d j : Int) := T d*R d j
def t (d j : Int) := T d*X d j*Y d j

def a (d p : Int) := A d*p-L d
def b2 (d j : Int) := -2*d*j-d+2*j
def b1 (d j : Int) := -2*d^2+2*d*j+3*d+2*j-2
def b0 (d j : Int) := 4*d-4*j-2
def c3 (d j : Int) := -j*(d-j)
def c2 (d j : Int) := d*j+d-j^2-2*j
def c1 (d j : Int) := -d+2*j+1
def B (d j p : Int) := b2 d j*p^2+b1 d j*p+b0 d j
def C (d j p : Int) := c3 d j*p^3+c2 d j*p^2+c1 d j*p-1
def F (d j p u : Int) := a d p*u^2+B d j p*u+C d j p

def original (d p u l : Int) := u*(u-1)*(d*p-1)*(d*p-2)-(p-1)*l*((p+2*u)*d*p-4*u-2*p*l)

theorem digit_identity (d j p u l : Int) (h : 2*l=u-1+j*p) :
    p*F d j p u=2*original d p u l := by
  simp only [F,a,A,L,B,C,b2,b1,b0,c3,c2,c1,original]
  grind

theorem complement_identity (d j p u : Int) : F d (2*d-j-1) p (p-u)=F d j p u := by
  simp only [F,a,A,L,B,C,b2,b1,b0,c3,c2,c1]
  grind

theorem T_identity (d : Int) : T d=2*(d-1)*(d-2) := by grind [T,A,L]

theorem gcd_identity (d : Int) : 8*A d=(L d)^2+2*L d+5 := by grind [A,L]

theorem at_one (d j u : Int) : F d j 1 u=T d*u*(u-1) := by
  simp only [F,a,A,L,B,C,b2,b1,b0,c3,c2,c1,T]
  grind

def Bq (d j p : Int) := A d*b2 d j*p+A d*b1 d j+L d*b2 d j

def Cq (d j p : Int) :=
  (A d)^2*c3 d j*p^2+((A d)^2*c2 d j+A d*L d*c3 d j)*p+
  (A d)^2*c1 d j+A d*L d*c2 d j+(L d)^2*c3 d j

theorem B_remainder (d j p : Int) :
    (A d)^2*B d j p=a d p*Bq d j p+T d*R d j := by
  simp only [A,B,a,Bq,T,R,L,b2,b1,b0]
  grind

theorem C_remainder (d j p : Int) :
    (A d)^3*C d j p=a d p*Cq d j p-t d j := by
  simp only [A,C,a,Cq,t,T,X,Y,L,c3,c2,c1]
  grind

theorem runge_divides (d j p u : Int) (h : F d j p u=0) :
    a d p ∣ A d*W d j*u-t d j := by
  have hB := B_remainder d j p
  have hC := C_remainder d j p
  refine ⟨-((A d)^3*u^2+A d*Bq d j p*u+Cq d j p),?_⟩
  unfold F at h
  simp only [W]
  grind

theorem affine_numerator (d j p u k : Int)
    (h : a d p*k=A d*W d j*u-t d j) :
    t d j-L d*k=A d*(W d j*u-k*p) := by
  grind [a]

def q2 (d j : Int) := c3 d j*R d j
def q1 (d j : Int) := -j*(6*d^3-20*d^2*j-3*d^2+10*d*j^2+17*d*j+2*d-10*j^2-4*j)
def q0 (d j : Int) := -(2*d-2*j-1)*(6*d^3-16*d^2*j-8*d^2+8*d*j^2+14*d*j+5*d-6*j^2-4*j-1)
def q (d j p : Int) := q2 d j*p^2+q1 d j*p+q0 d j

theorem q_identity (d j p : Int) :
    a d p*q d j p=B d j p*X d j*Y d j+C d j p*A d*R d j := by
  simp only [a,A,L,q,q2,q1,q0,c3,R,B,b2,b1,b0,C,c2,c1,X,Y]
  grind

def P2 (d j k : Int) := A d*k^2+b2 d j*W d j*k+c3 d j*(W d j)^2
def P1 (d j k v : Int) := 2*A d*k*v+b1 d j*W d j*k+W d j*T d*q1 d j
def P0 (d j k v : Int) := A d*v^2+b0 d j*W d j*k+W d j*T d*q0 d j

def P (d j k v p : Int) := P2 d j k*p^2+P1 d j k v*p+P0 d j k v

theorem P_identity (d j k v p : Int) :
    P d j k v p=A d*(k*p+v)^2+B d j p*W d j*k+W d j*T d*q d j p := by
  simp only [P,P2,P1,P0,B,q,q2,W]
  grind

theorem quadratic_bridge (d j p u k v : Int)
    (hk : a d p*k=A d*W d j*u-t d j) (hv : W d j*u=k*p+v) :
    a d p*P d j k v p=A d*(W d j)^2*F d j p u := by
  rw [P_identity,← hv]
  have hq := q_identity d j p
  simp only [W,t] at *
  unfold F
  grind

theorem quadratic_zero (d j p u k v : Int) (ha : a d p≠0)
    (hk : a d p*k=A d*W d j*u-t d j) (hv : W d j*u=k*p+v)
    (hf : F d j p u=0) : P d j k v p=0 := by
  have h := quadratic_bridge d j p u k v hk hv
  rw [hf,Int.mul_zero] at h
  exact (Int.mul_eq_zero.mp h).resolve_left ha

def base (d j : Int) := j*(d-j)*(L d)^2

def vbase (d j : Int) := 12*d^4-32*d^3*j-46*d^3+16*d^2*j^2+84*d^2*j+56*d^2-
    24*d*j^2-77*d*j-26*d+9*j^2+24*j+4

theorem base_identity (d j : Int) : t d j-L d*base d j=A d*vbase d j := by
  simp only [t,T,A,L,X,Y,base,vbase]
  grind

-- Algebra for the two p=1 (mod d) asymptotic gaps.  No real analysis is hidden here.
def alphaN (d : Int) := (d-2)*(d-1)*(2*d-3)*(3*d-1)
def deltaN (d : Int) := 26*d^4+24*d^3-46*d^2+9*d+8
def errN (d : Int) := 15728*d^7-68860*d^6+136784*d^5-153424*d^4+102272*d^3-39292*d^2+7728*d-537

theorem alpha_identity (d : Int) : 2*alphaN d-3*(A d)^2=-(34*d^3-72*d^2+50*d-9) := by grind [alphaN,A]

theorem direct_asymptotic (d r : Int) :
    W d 1*(3*d-2+d*r)-2*A d*base d 1+14*(A d)^2+7*d*(A d)^2 =
      2*d*alphaN d*r+deltaN d := by
  -- Left is d*A^2*(2*z_infty+7) after clearing denominators.
  simp only [W,T,R,A,L,base,alphaN,deltaN]
  grind

theorem direct_square_error (d : Int) :
    4*(alphaN d)^2*(8*d-7)-(72*d-471)*(A d)^4=errN d := by
  simp only [alphaN,A,errN]
  grind

theorem upper_radical (d : Int) :
    (2*d^2-d-2)^2-d^2*(4*d^2-4*d-7)=4*(d+1) := by grind

theorem lower_radical (d : Int) :
    (2*d^3-d^2-2*d-2)^2-d^4*(4*d^2-4*d-7)=-4*(d^3-2*d^2-2*d-1) := by grind

-- The rational endpoint numerator after substituting r=2*d-1-2/d.
theorem flipped_upper (d : Int) :
    W d (d-2)*(d*(2*d^2-5*d+4)+d*(2*d^2-d-2))-
      2*d*A d*base d (d-2)-16*d*(A d)^2+14*d^2*(A d)^2 =
    2*d*(26*d^4-58*d^3+74*d^2-57*d+16) := by
  simp only [W,T,R,A,L,base]
  grind

theorem flipped_lower (d : Int) :
    W d (d-2)*(d*(2*d^2-5*d+4)+(2*d^3-d^2-2*d-2))-
      2*d*A d*base d (d-2)-16*d*(A d)^2+14*d^2*(A d)^2 =
    2*(26*d^5-58*d^4+56*d^3+3*d^2-38*d+12) := by
  simp only [W,T,R,A,L,base]
  grind

#print axioms digit_identity
#print axioms complement_identity
#print axioms T_identity
#print axioms gcd_identity
#print axioms at_one
#print axioms B_remainder
#print axioms C_remainder
#print axioms runge_divides
#print axioms affine_numerator
#print axioms q_identity
#print axioms P_identity
#print axioms quadratic_bridge
#print axioms quadratic_zero
#print axioms base_identity
#print axioms alpha_identity
#print axioms direct_asymptotic
#print axioms direct_square_error
#print axioms upper_radical
#print axioms lower_radical
#print axioms flipped_upper
#print axioms flipped_lower
end RungeRankTwo5
