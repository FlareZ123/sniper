import Std

namespace NearSaturationCore58

-- The numerical consequences of equality in the first of the two
-- hyperforest inequalities. Graph and matrix facts are separate premises.
theorem near_stage (q s a j t0 r0 c m : Nat)
    (ha : a = q) (hj : j = a + t0) (hr : r0 <= j)
    (hc : c + j + 2*t0 + m <= 2*s)
    (hb : q + 2*s <= c + t0 + 2*r0) :
    r0 = j /\ c + j + 2*t0 = 2*s /\ m = 0 := by omega

theorem near_counts (q s u j t0 t1 ell c p p0 f marked untouched : Nat)
    (hs : s = 2*q+u) (hj : j = q+t0) (ht : t0+t1 = q+f)
    (hell : j+ell=s) (hc : c+j+2*t0=2*s)
    (hp : p+t1=p0+c) (hm : marked+2*t0=j+1)
    (hu : marked+untouched=c+1) (ht1 : t1+j<=s) :
    f<=u /\ p+f=p0+2*ell /\ marked+u=ell+1 /\ untouched=2*ell := by omega

-- Deletion of a support of d rowspace vectors drops the rank of the
-- restricted parity map by at least d. These numerical inequalities
-- give its generalized Hamming-weight obstruction.
theorem support_density (rho b g s r f h d : Nat)
    (hr : r<=s) (hd : d<=r)
    (hl : rho-b+f=g+2*s) (hu : rho-b<=h+g+2*(r-d)) :
    2*d+2*(s-r)<=h+f := by omega

-- Count all finishing labels by root type/nonroot type. Each nonroot
-- occurs once or twice. The marked-component mergers occur at every
-- root occurrence after its first occurrence, and nowhere else.
theorem double_nonroots (ell u f R D x C w2 w3 M : Nat)
    (hRD : R+D=ell) (hDC : x+C=D)
    (hw3 : w3=x+2*C) (hlabels : w2+w3+f=2*ell)
    (hmarks : M+u=ell+1) (hmerges : w2+1=R+M) :
    C+f=u := by omega

-- Excess root multiplicity is paid for by a deficit in the singleton
-- root/nonroot supports. The latter is forbidden by support density.
theorem root_multiplicity (R x f H w2 E : Nat)
    (hcount : w2+f=2*R+x)
    (hroot : w2+H=2*R+E) (hdensity : x+H<=f) :
    E=0 /\ x+H=f := by omega

theorem prune_count (q s u ell t0 R D x C H f paired h rankdrop : Nat)
    (hs : s=2*q+u) (hell : ell+q+t0=s)
    (hRD : R+D=ell) (hDC : x+C=D)
    (hH : x+H=f) (hC : C+f=u)
    (hpair : paired+H=R) (hh : h=x+2*C+H)
    (hr : rankdrop=D+H) :
    rankdrop=u /\ h+f=2*u /\ paired+t0=q := by omega

theorem retained_core (n delta e g q s u b p f h p' rho : Nat)
    (hs : s=2*q+u) (he : e=delta+s+g) (hrho : rho=e+q)
    (hp : p+b=n) (hf : f+delta+q=s+b)
    (hh : h+f=2*u) (hpp : p'+h=p) :
    p'+e=n+g+3*q /\ rho-(b+h)=g+4*q := by omega

theorem near_order_bound (n e g p' : Nat) (h : p'+e=n+g+6)
    (hg : g=0) (hp : 16<=p') : e+10<=n := by omega

#print axioms near_stage
#print axioms near_counts
#print axioms support_density
#print axioms double_nonroots
#print axioms root_multiplicity
#print axioms prune_count
#print axioms retained_core
#print axioms near_order_bound

end NearSaturationCore58
