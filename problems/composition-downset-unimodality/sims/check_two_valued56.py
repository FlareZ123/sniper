"""Exact algebra regressions and explicitly noncertifying local-ratio diagnostics.

All polynomial coefficients, distribution identities and rank-unimodality
checks are exact integers or rationals. The final tilted central atom reports
use double precision and are examples, not evidence of a uniform theorem.
"""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from random import Random
import math

rng = Random(5612122)

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,c in enumerate(a): z[i]+=c
    for i,c in enumerate(b): z[i]+=c
    return z

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        if c:
            for j,d in enumerate(b):
                if d: z[i+j]+=c*d
    return z

def low_powers(r,s):
    out=[[1]]
    for j in range(s):out.append(mul(out[-1],[0]+[1]*r))
    return out

def defect(r,m,s):
    ps=low_powers(r,s)
    H=[0]
    for p in ps[:-1]:H=add(H,p)
    C=[0]*(r+1)+[1]*(m-r)
    return H,add(ps[-1],mul(C,H))

@lru_cache(maxsize=30000)
def greedy(w):
    if not w:return (1,)
    z=[1]+[0]*sum(w); skipped=0
    for i,cap in enumerate(w):
        if cap<=skipped:continue
        f=greedy(w[i+1:]);pref=[0]
        for c in f:pref.append(pref[-1]+c)
        for k in range(skipped+1,len(f)+cap):
            lo=max(0,k-cap); hi=min(len(f),k-skipped)
            if lo<hi:z[k]+=pref[hi]-pref[lo]
        skipped=cap
    return tuple(z)

def host(r,m,ss):
    w=[]
    for s in ss:
        w.extend([r]*(s-1));w.append(m)
    return tuple(w[:-1])

def rank(r,m,ss):
    p=[1];f=[0]
    for s in ss:
        H,B=defect(r,m,s)
        f=add(f,mul(p,H));p=mul(p,B)
    return f,p

def is_uni(a):
    p=a.index(max(a))
    return all(a[i-1]<=a[i] for i in range(1,p+1)) and all(a[i-1]>=a[i] for i in range(p+1,len(a)))

def exact_rank():
    n=coeffs=0
    samples=[]
    for r in range(2,5):
        for m in range(r+1,r+4):
            for N in range(1,5):
                samples.extend((r,m,ss) for ss in product(range(1,5),repeat=N))
    for _ in range(400):
        r=rng.randrange(2,8);m=r+rng.randrange(1,6)
        ss=[rng.randrange(1,8) for _ in range(rng.randrange(2,9))]
        ss[rng.randrange(len(ss))]=rng.randrange(9,65)
        samples.append((r,m,ss))
    for r,m,ss in samples:
        f,p=rank(r,m,ss);w=host(r,m,ss)
        assert tuple(f)==greedy(w)
        assert add(mul([1]+[-1]*m,f),p)==[1]+[0]*(len(p)-1)
        assert len(p)-1==sum(w)+m and len(f)-1==sum(w)
        assert all(p[i]>0 for i in range(next(i for i,v in enumerate(p) if v),len(p)))
        assert is_uni(f)
        center=(sum(w)+len(w)-1)//2
        assert all(f[i]<=f[i-1] for i in range(max(1,center+1),len(f)))
        assert all(f[i]>=f[i-1] for i in range(1,max(ss)))
        n+=1;coeffs+=len(f)
    return n,coeffs

def evalp(p,t):
    a=Q(0)
    for v in reversed(p):a=a*t+v
    return a

def exact_mixture():
    n=0
    for _ in range(160):
        r=rng.randrange(2,7);m=r+rng.randrange(1,6);s=rng.randrange(1,35)
        t=Q(rng.randrange(5,16),16)
        _,B=defect(r,m,s);b=evalp(B,t)
        A=sum(t**j for j in range(1,r+1));C=sum(t**j for j in range(r+1,m+1))
        weights=[C*A**j/b for j in range(s)]+[A**s/b]
        assert sum(weights)==1
        low=[t**j/A for j in range(1,r+1)];high=[t**j/C for j in range(r+1,m+1)]
        my=sum(j*v for j,v in enumerate(low,1));vy=sum((j-my)**2*v for j,v in enumerate(low,1))
        mz=sum(j*v for j,v in enumerate(high,r+1));vz=sum((j-mz)**2*v for j,v in enumerate(high,r+1))
        mus=[my*j+(mz if j<s else 0) for j in range(s+1)]
        ex=sum(w*x for w,x in zip(weights,mus));var=sum(w*((x-ex)**2+j*vy+(vz if j<s else 0)) for j,(w,x) in enumerate(zip(weights,mus)))
        law=[Q(v)*t**j/b for j,v in enumerate(B)]
        assert sum(law)==1 and sum(j*v for j,v in enumerate(law))==ex
        assert sum((j-ex)**2*v for j,v in enumerate(law))==var
        n+=1
    return n

def numeric_examples():
    # Normalized positive convolution avoids huge integer-to-float overflow.
    import numpy as np
    def tilted(r,m,s,t):
        ya=np.array([0.]+[t**j for j in range(1,r+1)])
        za=np.array([0.]*(r+1)+[t**j for j in range(r+1,m+1)])
        A=ya.sum();C=za.sum();ya/=A;za/=C
        u=math.log(A);v=max(0.,u*s)
        out=np.zeros(r*s+m+1);p=np.array([1.])
        for j in range(s):
            z=np.convolve(p,za);out[:len(z)]+=C*math.exp(u*j-v)*z
            p=np.convolve(p,ya)
        out[:len(p)]+=math.exp(u*s-v)*p
        return out/out.sum()
    r,m=2,3;beta=(math.sqrt(5)-1)/2
    for ss in ([300,5,7],[200,250],[10]*100,[500,1,1,2], [1]*100+[600], [1000,25,400]):
        for t in (beta-0.007,beta,beta+0.007,0.82):
            p=np.array([1.])
            for s in ss:p=np.convolve(p,tilted(r,m,s,t))
            mu=np.dot(np.arange(len(p)),p);k=round(mu)
            assert p[k]>0
            print(f'NUMERIC runs={len(ss)} T={sum(ss)} t={t:.6f}: '
                  f'p[n+1]/p[n]={p[k+1]/p[k]:.6f} max/p[n]={p.max()/p[k]:.6f}')

if __name__=='__main__':
    n,c=exact_rank();v=exact_mixture()
    print(f'PASS {n} exact rank polynomials, {c} coefficients, {v} rational mixture mean/variance identities')
    numeric_examples()
