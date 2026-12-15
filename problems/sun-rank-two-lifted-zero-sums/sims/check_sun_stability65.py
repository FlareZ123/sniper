"""Exact independent finite checks for the stability and split-index arithmetic."""
from itertools import product
from math import gcd

def comps(m,t):
    if m == 0:
        if t == 0: yield ()
        return
    for x in range(t+1):
        for d in comps(m-1,t-x): yield (x,)+d

def forms(d):
    q=[(1,0),(0,1)]
    for x in d[1:]:
        q.append(tuple((1-x)*a-b for a,b in zip(q[-1],q[-2])))
    if q[-1]!=q[0] or tuple((1-d[0])*a-b for a,b in zip(q[0],q[-2]))!=q[1]:
        return
    return q[:-1]

counts=[]
for m in range(3,7):
    n=0
    for d in comps(m,12-2*m):
        q=forms(d)
        if q is None: continue
        n+=1
        for b in product((False,True),repeat=m):
            if any((d[i]>0 and not b[i]) or not (b[i] or b[i-1]) for i in range(m)): continue
            qs=[v for v,s in zip(q,b) if s]
            sums=set(qs)|{(a[0]+c[0],a[1]+c[1]) for a,c in product(qs,repeat=2)}
            assert {(1,0),(-1,0),(0,1),(0,-1)}<=sums,(d,q,b)
    counts.append(n)
assert counts==[1,5,5,1]
grid=list(product(range(-2,3),repeat=2))
assert max(abs(a*d-b*c)//gcd(abs(a-c),abs(b-d)) for (a,b),(c,d) in product(grid,repeat=2) if (a,b)!=(c,d))==6
betaInv=1600000000
Q=16*betaInv
J=Q**2
E=482*J**2
K=6736*Q+2
D0=70
R=8*K*D0
S=2+J*(2*R+1)**2
M=max(8*S*D0,2*betaInv)
T=(128*betaInv)**2
Imax=T*J**3
ell,ellBig=76,285
assert T<=2**ell and Imax<=2**ellBig
Dsmall=6*(ell+3)*T*R**2
Cgsmall=J*ell
Csmall=Cgsmall+2*(3+Cgsmall)*R
Cg=J*ellBig
Cbig=Cg+2*(3*J+Cg)*R
thresholds=[100000,betaInv,Q,80*J,8*Q**3,8*(E+5)*D0,2*M,M*Dsmall*(Csmall+2)+1,64*M*(Cbig+J+2),128*betaInv*(Cbig+J+2),64*(Cbig+J+2),Imax*R+1]
assert max(thresholds)<10**158
# Independent exact check of the rich-line pool arithmetic.
L=10000
for p in (16*L*L, 16*L*L+1, 10**12, 10**30, 10**158):
    H=p//(8*L*L)
    m=p//L-2
    assert 3*p//(4*L) <= m
    assert p//(16*L*L) <= H
    assert m//2+1 <= p//10
    assert H <= m
    assert 9*p//8-p//(32*L*L) > p-1
print("closed polar forms:",counts)
print("max primitive facet RHS on grid: 6")
print("threshold:",max(thresholds))
print("all finite checks passed")
