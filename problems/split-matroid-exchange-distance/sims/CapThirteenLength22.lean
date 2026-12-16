import Lean

/-! Arithmetic of the cap-thirteen shared-line correction. The geometric
premises are proved in cap-thirteen-length32-agent22.md. No search. -/
namespace CapThirteenLength22

def Phi (a d G u1 V n20 n21 n22 c t L : Int) : Int :=
  a+4*G+4*u1-12*V-10*n20+8*n21+6*n22-14*d-13*t+2*L-8*c

def F (a d V t n21 n22 H E : Int) : Int :=
  60*d+30*V+48*t+32*a-30*n21-60*n22-30*(H-E)

def R (a d u1 V n20 n21 n22 c t : Int) : Int :=
  20*d+16*V+14*n20-4*n21-4*n22+17*t+a-2*u1+16*c

theorem route_bound (k a d G u1 V n20 n21 n22 c t L : Int)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (host : d<=t-L+u1+n22)
    (fail : -28<=Phi a d G u1 V n20 n21 n22 c t L) :
    R a d u1 V n20 n21 n22 c t<=4*k+28 := by
  unfold Phi at fail
  unfold R
  omega

theorem objective_bound (a d u1 V n20 n21 n22 c t H E : Int)
    (single : a<=V+2*n20+n21) (missing : E=a+u1+n21+2*n22)
    (eh : E<=H) (ht : H<=t)
    (hd : 0<=d) (hu : 0<=u1) (h20 : 0<=n20) (h21 : 0<=n21)
    (h22 : 0<=n22) (hc : 0<=c) :
    17*F a d V t n21 n22 H E<=55*R a d u1 V n20 n21 n22 c t := by
  unfold F R
  omega

theorem cross_reduction (k m a d G u1 V n20 n21 n22 c t H E Q : Int)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+n21+2*n22)
    (q : 4*k+a+2*G+u1+V+2*(n20+n21+n22)+4*c+H<=Q)
    (cross : 16*Q-48*k<=m*m+20*a+14*(6*m-Q)) :
    48*k<=m*m+F a d V t n21 n22 H E := by
  unfold F
  omega

theorem interval (k : Int) (hk : 22<=k) (hk' : k<=32) :
    17*k*k-596*k+1540<0 := by
  have h := Int.mul_nonneg (show 0<=k-22 by omega) (show 0<=32-k by omega)
  have he : (k-22)*(32-k) = 54*k-704-k*k := by grind
  rw [he] at h
  have he2 : 17*k*k=17*(k*k) := by grind
  rw [he2]
  omega

theorem no_profile (k m a d G u1 V n20 n21 n22 c t L H E Q : Int)
    (hk : 22<=k) (hk' : k<=32) (hm : 0<=m)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+n21+2*n22)
    (single : a<=V+2*n20+n21) (host : d<=t-L+u1+n22)
    (eh : E<=H) (ht : H<=t)
    (hd : 0<=d) (hu : 0<=u1) (h20 : 0<=n20) (h21 : 0<=n21)
    (h22 : 0<=n22) (hc : 0<=c)
    (fail : -28<=Phi a d G u1 V n20 n21 n22 c t L)
    (q : 4*k+a+2*G+u1+V+2*(n20+n21+n22)+4*c+H<=Q)
    (cross : 16*Q-48*k<=m*m+20*a+14*(6*m-Q)) : False := by
  have r := route_bound k a d G u1 V n20 n21 n22 c t L rows host fail
  have f := objective_bound a d u1 V n20 n21 n22 c t H E single missing eh ht hd hu h20 h21 h22 hc
  have cr := cross_reduction k m a d G u1 V n20 n21 n22 c t H E Q rows lines missing q cross
  have hmk : m<=k := by omega
  have hs := Int.mul_nonneg (show 0<=k-m by omega) (show 0<=k+m by omega)
  have he : (k-m)*(k+m)=k*k-m*m := by grind
  rw [he] at hs
  have bad := interval k hk hk'
  have he2 : 17*k*k=17*(k*k) := by grind
  rw [he2] at bad
  omega

-- All-double incidence saturation: a 13-point line needs 26 opposite
-- selected lines, each intersecting it in at most one point.
theorem all_double_thirteen (k m : Int) (rows : k=2*m) (inc : 26<=m) : 52<=k := by omega

#print axioms route_bound
#print axioms objective_bound
#print axioms cross_reduction
#print axioms interval
#print axioms no_profile
#print axioms all_double_thirteen
end CapThirteenLength22
