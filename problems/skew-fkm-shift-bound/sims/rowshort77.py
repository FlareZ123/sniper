#!/usr/bin/env python3
"""Exact all-parameter short-column-arm certificate for NW-punctured row cores.
Python + SymPy integer polynomial rings. No sampled signs or floating point.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from math import comb,factorial,prod
from threecore77 import coeff,divshift,digits,rising
from rowcore77 import parameters,fast_count,mul,add,scale


def symbolic(s,boundary=False):
    ring0,u,v=ring('u,v',ZZ)
    b=max(s,4)+u;r=b if boundary else b+1+v;K=b if boundary else r-1;n=r+s+1
    Rs=[r+i for i in range(1,s+1)];Bs=[b+i for i in range(1,s+1)];R=prod(Rs);D=prod(Bs);den=b*R*D
    # Clear the strictly positive denominator den.
    alpha=s*(r+1-b)*(r+s+b+1)*prod(Rs[1:])*prod(Bs[:-1])
    gamma=b*s*prod(Rs[1:])*D-b*r*s*prod(Rs[:-1])*D+n*b*b*s*R*prod(Bs[:-2])
    w0=b*D*r*s*factorial(s)
    eta=[]
    for k in range(1,s):
        w=b*D*(k+1)**2*comb(s,k+1)*(factorial(s)//factorial(k+1))*prod(r-j for j in range(k+1))
        c=b*R*k*comb(s,k+1)*(factorial(s-1)//factorial(k))*prod(b-j for j in range(1,k+1))
        eta.append(w-n*(k+1)*c)
    E=[[ring0(i),K-i] for i in range(1,s)]
    PE=[ring0.one]
    for e in E:PE=mul(PE,e)
    total=add(scale(mul([0,1],PE),alpha*K*K),scale(mul([1,-1],PE),gamma*K))
    v0=mul([1,-2,1],PE);v0[0]-=factorial(s-1);assert v0[0]==0
    total=add(total,scale(v0[1:],w0))
    for k,eta_k in enumerate(eta,1):
        Pk=[ring0.one]
        for j,e in enumerate(E,1):
            if j!=k:Pk=mul(Pk,e)
        total=add(total,scale(mul([1,-2,1],Pk),K*eta_k))
    assert len(total)==s+1
    if boundary:assert total[-1]==0;total=total[:-1]
    count=0
    for j,c in enumerate(total):
        c=c-factorial(s-1)*K*den
        assert all(v>=0 for v in c.values()),(s,boundary,j)
        count+=len(c)
    return count


def one_arm_symbolic():
    # The s=1 off-boundary reserve is 1/(2 K^2), not 1/K.
    _,u,v=ring('u,v',ZZ);b=u+4;r=b+1+v;K=r-1
    n0=-b*r*r-b+r**3+r*r-r-3
    n1=b*b*r-b*r**3-2*b*r*r+2*b*r+2*b+r**4+r**3-3*r*r-r+2
    for a in (2*n0-(b+1)*(r+1),2*n1-b*(b+1)*(r+1)):
        assert all(c>=0 for c in a.values())


def endpoint_carry(f,K):
    """Integer endpoint conductor: preserve nonnegative digits, then endpoints."""
    d=len(f)-1;remaining=f[:];counts={};out=[]
    for j in range(d+1):
        a=remaining[j];counts[d-j,j]=a
        for i,c in enumerate(coeff((1,)*(d-j)),j):remaining[i]-=a*c
    assert not any(remaining)
    for l in range(d,0,-1):
        for j in range(d-l+1):
            q,rem=divmod(counts.pop((l,j),0),K)
            if rem:out.append((rem,(0,)*j+(1,)*l+(K,)*(d-l-j)))
            counts[l-1,j]=counts.get((l-1,j),0)+q
            counts[l-1,j+1]=counts.get((l-1,j+1),0)+(K-1)*q
    for j in range(d+1):
        a=counts.get((0,j),0);assert a>=0,(f,K,j,a)
        if a:out.append((a,(0,)*j+(K,)*(d-j)))
    recovered=[0]*(d+1)
    for a,xs in out:
        assert a>0 and len(xs)==d and all(0<=x<=K for x in xs)
        for j,c in enumerate(coeff(xs)):recovered[j]+=a*c
    assert recovered==f
    return out


def short_construct(r,s,b):
    assert r>=b>=max(4,s)>=4
    K=max(r,b+1)-1;c,H=parameters(r,s,b)
    assert not any(H[1:])
    common=list(range(s,b))+([b] if r==b else [])
    numerator=[H[0]]+c
    for k in common:
        numerator,rem=divshift(numerator,k);assert rem==0
    h,f=numerator[0],numerator[1:];d=len(f)-1
    assert d==s-(r==b) and h>0
    residues=digits(h,K,d+1)
    for a,xs in residues:
        Q,rem=divshift(coeff(xs),0)
        assert rem==prod(xs)
        f=[x-a*y for x,y in zip(f,Q)]
    out=endpoint_carry(f,K)
    return common,residues,out


def verify(r,s,b):
    common,residues,out=short_construct(r,s,b)
    for t in (1,2,3):
        L=rising(t,r)*rising(t,s)*prod(t+k for k in common)
        got=sum(a*(L//t)*prod(t+x for x in xs) for a,xs in residues)+L*sum(a*prod(t+x for x in xs) for a,xs in out)
        assert got==factorial(r+s+b)*fast_count(r,s,b,t),(r,s,b,t)


def job(s):
    import time
    start=time.time();count=sum(symbolic(s,boundary) for boundary in (False,True))
    return s,count,round(time.time()-start,2)

if __name__=='__main__':
    import sys
    from multiprocessing import Pool
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 32
    one_arm_symbolic();n=0
    for s in range(1,limit+1):
        for b in (max(4,s),max(4,s)+1,max(4,s)+7):
            for r in (b,b+1,b+5):verify(r,s,b);n+=1
    print('PASS',n,'short-arm integer constructions;',3*n,'conditional-count evaluations',flush=True)
    if len(sys.argv)>2 and sys.argv[2]=='diagnostics-only':sys.exit(0)
    total=0
    with Pool(4) as p:
        for s,n,t in p.imap_unordered(job,range(2,limit+1)):
            total+=n;print('s',s,'coefficients',n,'time',t,flush=True)
    print('PASS',limit-1,'short lengths;',total,'nonzero coefficients',flush=True)
