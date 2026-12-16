"""Exact scalar certificate for the signed boundary-shell induction (A17)."""
from fractions import Fraction as F

X,b,a,Y,g,v0=248,92,1219,3286,2820,465
assert a*X==b*Y and (X-4)*v0==(a+1)*(b+1) and Y-1-v0==g
u=X-4
t,w,v,h=F(1,X+Y),F(1,u+a+1),F(1,v0+b+1),F(X,X+Y)
eta=1/(h/w+(1-h)/v)
Gi,Go,ci,co,c=1/(1-t-w),1/(1-t-v),1/(1-2*w),1/(1-2*v),1/(1-w-v)
L=Gi+X*ci+a*c
D=(1-t-w)*(w+t-2*t*eta/(1+eta))
U=(1-2*t)*t/(1+eta)+(w-t)**2
Q=(1-t-w)*(h+(1-h)*w/(1-t))
A,delta=Q-X*U,D-U
zeta=delta-A
s0=zeta-3*ci/L**2
ds,K=1/L-A,c*c/((Go+b*c+2*v0*co)*L**2)
q0=1-(1-F(2,X))*ds/s0-(1-F(2*b,X))*K*a/s0
ell=1-2*q0
assert s0>0 and ds>0 and K>0 and ell<0

def var(q):
    z=F(q*b,X)
    t=z-z.numerator//z.denominator
    return Y*t*(1-t)

def feasible_n(k,n):
    # Number of internal half-edges is even and not above simple-graph maximum.
    return 0<=3*n-k<=n*(n-1) and (3*n-k)%2==0

def rhs(n,r):
    return ds*(n+F(r,4)-(n+F(r,2))**2/X)+K*var(2*n+r)/4

# Connectedness follows from the strict centered Schur inequality.
# Induction: prev bounds all smaller cut sizes; e_B is limited by the cut
# of S union B whenever its smaller side is >prev.  An upper bound <X/2-1
# permits vertex/pair absorption.  A terminal independent shell is then
# bounded by the third column below.  No graph enumeration is involved.
expected=[(0,0),(4,0),(7,5),(12,8),(15,11),(20,12),(23,15),(30,18),
          (33,21),(38,26),(43,27),(52,32),(57,35),(66,40),(73,43),(92,46)]
prev=0
print('cut k | rough upper | terminal upper')
for k,(rough_wanted,terminal_wanted) in enumerate(expected,1):
    rough=[]; terminal=[]
    for n in range(1,X//2+1):
        if not feasible_n(k,n): continue
        for r in range((k+2)//3,min(k,X-n)+1):
            mmin=k if n>prev and min(n+r,X-n-r)>prev else 0
            eb=min(r*(r-1)//2,(3*r-k-mmin)//2)
            if eb>=0 and s0*(F(r,4)-ell*eb/2)>=rhs(n,r):
                rough.append(n)
                break
        if k<=X-n and s0*k/4>=rhs(n,k):
            terminal.append(n)
    rough_max=max(rough,default=0)
    terminal_max=max(terminal,default=0)
    assert (rough_max,terminal_max)==(rough_wanted,terminal_wanted)
    assert rough_max+2<=X//2
    assert terminal_max>=prev
    prev=terminal_max
    print(f'{k:5d} | {rough_max:11d} | {terminal_max:14d}')
print('PASS: exact induction; no k=1,2 cuts, k=3..16 bound as above')
