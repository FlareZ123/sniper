"""Exact diagnostics for A73's sublinear-discrepancy ratio and dilation carry."""
from itertools import product
from math import factorial
from fractions import Fraction as F
from HomogeneousIntegerTail73 import rank_poly, endpoint, mask_count, seek_certificate

def runs(w):
    out=[]
    for i,s in enumerate(w):
        if not out or w[out[-1][0]]!=s:out.append([])
        out[-1].append(i)
    return out

def selected_mask(w,k):
    rs=runs(w)
    picked=[r[0] for r in rs[:k]]
    if k>len(rs):
        picked += [j for r in rs for j in r[1:]][:k-len(rs)]
    assert len(picked)==k
    return sum(1<<j for j in picked)

def check(w,mask_checks=False):
    n=len(w); P=max(w.count(1),w.count(-1)); H=max(map(len,runs(w)))
    K0=max(4,2*(H+1)); g=rank_poly(w); N=factorial(n+1)
    assert sum(g)==N and all(v*K0**(n+1)>=N for v in g)
    if mask_checks:
        for i in range(n+1):
            m=selected_mask(w,i)
            sel=tuple(s for j,s in enumerate(w) if m>>j&1)
            assert not sel or max(map(len,runs(sel)))<=H
            assert mask_count(w,m)*4**(n-i)*(2*(H+1))**(i+1)>=N
    e=endpoint(g,P)
    assert min(e)>=0
    for L in (1,2,7):
        a=endpoint(g,P+L)
        assert all(x>=L**j*g[j] for j,x in enumerate(a))
    return g,P

def mechanical(n,p,q):
    return tuple(1 if (i+1)*p//q>i*p//q else -1 for i in range(n))

def max_budget(n,r,B2):
    # Exact maximum sum B(L_i)^2 for total length <=n.
    a=[F(0)]*(n+1)
    for _ in range(r):
        a=[max(a[j-l]+B2[l] for l in range(j+1)) for j in range(n+1)]
    return a[n]

def check_master_constant():
    # Alternating word: D(L)=1/2, theta=1/2.
    # B(L)^2 <=1/4 for L>=1, so V<=r/4.
    mu=F(1,2); v=F(1,4); C1=4+2/v**2; delta=mu/4
    L0=2; a=min(F(1,4*(1+L0)),mu**2/(32*C1))
    c0=mu*delta**2/16; gam2=c0**2/(256*3*(1+2*C1))
    n=6001;r=1; V=F(1,4)
    assert F(r+V,n)<=a
    w=tuple(1 if i%2==0 else -1 for i in range(n))
    g=rank_poly(w,1)
    assert F(g[1],g[0])**2>=gam2*n/(r+V)

if __name__=="__main__":
    cases=coords=certs=attempts=0
    for n in range(1,9):
        for w in product((-1,1),repeat=n):
            g,P=check(w,True); cases+=1;coords+=n+1
            if n<=6 and P>=2:
                attempts+=1
                certs+=seek_certificate(g,P+2) is not None
    for n in (16,33,64,100):
        for p,q in ((2,5),(3,7),(4,5)):
            g,P=check(mechanical(n,p,q)); cases+=1;coords+=n+1
        block=(1,1,-1,1,-1,-1,1)
        w=(block*((n+len(block)-1)//len(block)))[:n]
        g,P=check(w);cases+=1;coords+=n+1
    B2=[F(0)]+[F(1,4*l) for l in range(1,21)]
    for n in range(1,21):
        for r in range(1,min(n,4)+1):
            assert max_budget(n,r,B2)==F(r,4)
    check_master_constant()
    print("PASS",cases,"profiles;",coords,"coordinates; exact master ratio at n=6001")
    print("finite constructor certificates:",certs,"of",attempts,"attempts at P+2")
