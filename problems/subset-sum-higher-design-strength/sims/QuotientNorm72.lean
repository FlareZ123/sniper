import Std
namespace QuotientNorm72

def K (c z a0 : Int) : Int := c*(c*z-a0)
def N (c d z a0 : Int) : Int := c*d^2*z^2+c*z-a0
def B (d z : Int) : Int := 2*d*z

theorem base_norm (c d z a0 p : Int)
    (hp : a0*p=a0+c*z*(d^2*z-1)) :
    N c d z a0 ^ 2-K c z a0*(B d z)^2=a0^2*p^2 := by
  simp [N,K,B]; grind

theorem base_p_branch (c d z a0 p : Int)
    (hp : a0*p=a0+c*z*(d^2*z-1)) :
    N c d z a0-c*d*z*B d z = -a0*p := by
  simp [N,B]; grind

theorem reduced_norm (A B K a0 p g s : Int)
    (h : (g*A)^2-K*(g*B)^2=a0^2*p^2) (ha : a0=g*s) :
    g^2*(A^2-K*B^2-s^2*p^2)=0 := by grind

theorem reduced_d_branch (g2 A s a b u p : Int)
    (hA : g2*A=b*(u+1)-a) (ha : g2*s=a)
    (hp : a*(p-1)=b*(u-1)) : g2*(A+s*p)=2*b*u := by grind

theorem multiply_norm (A B C D K : Int) :
    (A*C+K*B*D)^2-K*(A*D+B*C)^2=(A^2-K*B^2)*(C^2-K*D^2) := by grind

theorem divided_norm (A B U V K : Int) :
    (U*A-V*K*B)^2-K*(U*B-V*A)^2=(U^2-K*V^2)*(A^2-K*B^2) := by grind

theorem branch_product (A B U V K : Int) :
    (U*B-V*A)*(U*B+V*A)=(U^2-K*V^2)*B^2-V^2*(A^2-K*B^2) := by grind

theorem branch_other (A B U V K : Int) :
    (U*A-V*K*B)*B=A*(U*B-V*A)+V*(A^2-K*B^2) := by grind

theorem gap_identity (X Y K d c W delta : Int)
    (hn : X^2-K*Y^2=W^2*(c^2-d^2*K)) (hd : delta=Y-d*W) :
    X^2-(c*W)^2=K*delta*(2*d*W+delta) := by grind

theorem normalized_scalar (c e p m U V : Int)
    (hU : c*U^2=c*p^2*m^2+4*e*(m-2)*((p+1)*m-2))
    (hV : V=4-m*(p+2)) :
    c^2*U^2-c*e*V^2=c*(c-e)*m^2*p^2 := by grind

theorem small_generator (c d z a0 p : Int)
    (hp : a0*p=a0+c*z*(d^2*z-1)) :
    a0*p-c*z*(d^2*z-1)=a0 := by grind

-- The mod-four table checks the closed recurrence expression when a=1.
def a1res (p d b : Int) (r : Nat) : Int :=
    (2*d*b*r-d*p^r*(p+2*b-2)^r-d)%4

theorem a1_table :
    ([1,3] : List Int).all (fun p => ([1,3] : List Int).all (fun d =>
      ([0,1,2,3] : List Int).all (fun b => (List.range 4).all (fun r =>
        a1res p d b r == if r%2=0 then 2 else 0)))) = true := by decide

-- For a=2, alpha^2=-1 mod 4; the first odd power has Y=d mod 4.
def a2res (d : Int) (r : Nat) : Int :=
    ((if r%2=0 then -d else d)*(-1)^(r/2)-d)%4

theorem a2_table :
    ([1,3] : List Int).all (fun d => (List.range 4).all (fun r =>
      a2res d r == if r%4=1 || r%4=2 then 0 else 2)) = true := by decide

#print axioms base_norm
#print axioms base_p_branch
#print axioms reduced_norm
#print axioms reduced_d_branch
#print axioms multiply_norm
#print axioms divided_norm
#print axioms branch_product
#print axioms branch_other
#print axioms gap_identity
#print axioms normalized_scalar
#print axioms small_generator
#print axioms a1_table
#print axioms a2_table
end QuotientNorm72
