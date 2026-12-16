import Std
namespace Phase11Exact104

-- All numbers are signed integers for residue and quotient arithmetic.
theorem unique_slack (E p q r m n : Int)
    (hE0 : 0<=E) (hE : E<=846)
    (hp0 : 0<=p) (hp : p<=E) (hq0 : 0<=q) (hq : q<=E)
    (hr0 : 0<=r) (hr : r<=E)
    (h1 : 5*(E-r)-3*p+2=4224*m)
    (h2 : 2*(q+1)-5*(r+1)=4224*n) :
    E=846 /\ p=1 /\ q=4 /\ r=1 := by
  have hm : m=0 ∨ m=1 := by omega
  have hn : n=0 ∨ n= -1 := by omega
  rcases hm with hm|hm <;> rcases hn with hn|hn <;> omega

theorem no_small_slack (b c z : Int)
    (hb : 0<=b) (hc : 0<=c) (ht : b+c<=845)
    (h : 5*b+2*c=3+4224*z) : False := by omega

-- Explicit Bezout certificates for the exact kernel of the two mixed columns.
theorem kernel_pair (x y a b : Int)
    (h1 : 33*x+2340*y=4224*a)
    (h3 : 2761*x+324*y=4224*b) :
    exists i j z : Int, x=12*i /\ y=11*j /\ i+j=32*z := by
  have hix : exists i : Int, x=12*i := by
    exact ⟨352*b-27*y-230*x,by omega⟩
  have hjy : exists j : Int, y=11*j := by
    exact ⟨7*(384*a-3*x)-1489*y,by omega⟩
  obtain ⟨i,hi⟩ := hix
  obtain ⟨j,hj⟩ := hjy
  have hz : 3*(i+j)=32*(a-6*j) := by grind
  refine ⟨i,j,11*(a-6*j)-(i+j),hi,hj,?_⟩
  grind

theorem two_hit_bound (x y i j z : Int)
    (hx : x= -3+12*i) (hy : y= -170+11*j) (hz : i+j=32*z)
    (hx0 : -173<=x) (hx1 : x<=173)
    (hy0 : -173<=y) (hy1 : y<=173)
    (hs0 : -173<=x+y) (hs1 : x+y<=173) : x= -3 /\ y= -170 := by
  have h : z=0 ∨ z=1 := by omega
  rcases h with h|h <;> omega

theorem third_hit_impossible (s t i j z : Int)
    (hs : 0<=s) (ht : 0<=t) (hK : s+t<=173)
    (hs1 : s=5+12*i) (ht1 : t=166+11*j) (hz : i+j=32*z)
    (hc : 2761*s+324*t-1<=63364) : False := by
  have hz0 : z=0 := by omega
  omega

-- Exact degree-846 witness and explicit mixed/pure counts.
def RepLE (k a b c : Nat) : Prop :=
  exists s t p q r : Nat, s+t+p+q+r=k /\
  33*s+2340*t+4224*p<=a /\ 1430*s+1560*t+4224*q<=b /\
  2761*s+324*t+4224*r<=c

theorem hit1 : RepLE 174 397899 270335 67588 := by
  exact ⟨3,170,0,0,1,by decide,by decide,by decide,by decide⟩
theorem hit2 : RepLE 174 397898 270336 67588 := by
  exact ⟨0,0,94,64,16,by decide,by decide,by decide,by decide⟩
theorem hit3 : RepLE 174 397898 270335 67589 := by
  exact ⟨5,166,2,1,0,by decide,by decide,by decide,by decide⟩

-- Residue obstruction, directly for all pure translates and all powers.
theorem nonmember_ray (l : Nat) : Not (RepLE (174+l) (397898+4224*l) 270335 67588) := by
  rintro ⟨s,t,p,q,r,hk,ha,hb,hc⟩
  have hslack : 397898+4224*l-(33*s+2340*t+4224*p)+
    (270335-(1430*s+1560*t+4224*q))+
    (67588-(2761*s+324*t+4224*r))=845 := by omega
  -- Weighted congruence 5*y+2*z modulo 4224 kills both mixed columns.
  have hmod : 5*(270335-(1430*s+1560*t+4224*q))+
      2*(67588-(2761*s+324*t+4224*r)) =
      3 + 4224*(352-3*s-2*t-5*q-2*r) := by omega
  omega

#print axioms Phase11Exact104.unique_slack
#print axioms Phase11Exact104.no_small_slack
#print axioms Phase11Exact104.kernel_pair
#print axioms Phase11Exact104.two_hit_bound
#print axioms Phase11Exact104.third_hit_impossible
#print axioms Phase11Exact104.hit1
#print axioms Phase11Exact104.hit2
#print axioms Phase11Exact104.hit3
#print axioms Phase11Exact104.nonmember_ray
end Phase11Exact104
