#!/usr/bin/env python3
"""Exact affine-lattice relaxation of monotone connector lists.
Untrusted LLL proposes a basis; exact modular membership and determinant certify it.
Exact rational Gram-Schmidt sphere enumeration covers every lattice point in radius.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd,isqrt,prod
from pathlib import Path
import sys,time,json
from sympy import Matrix,QQ
import sympy.polys.matrices.lll as lll_module
# SymPy 1.14's closest_integer can otherwise round through a binary float.
lll_module.mfloor=lambda x:x.numerator//x.denominator

def load(extra=True):
    with open('projected.txt') as f:
        m=tuple(map(int,f.readline().split()));neg=tuple(map(int,f.readline().split()))
        rows=[tuple(map(int,l.split())) for l in f]
    assert len(rows)==2420 and len(m)==len(neg)==3
    if extra:
        for p in (4499415031,5669871130991):
            with open(f'char-{p}.txt') as f:
                assert int(f.readline())==p;v=list(map(int,f))
            assert len(v)==2420
            m+=(p,);neg+=(0,);rows=[r+(x,) for r,x in zip(rows,v)]
    P=prod(m);assert all(gcd(a,b)==1 for i,a in enumerate(m) for b in m[:i])
    crt=[(P//a)*pow(P//a,-1,a) for a in m]
    def combine(r):return sum(x*y for x,y in zip(r,crt))%P
    return P,combine(neg),[combine(r) if r[0]>=0 else None for r in rows]

def make_case(d,bins,P,neg,logs):
    N=3*d-1
    def g(c,j,s):
        v=logs[(1089*(1-s)+(847+d)*j-c)%2420];assert v is not None
        return (v+s*neg)%P
    choices={}
    for c in range(1,N+1):
        if c==d:continue
        lo=sum(b<=c for a,b in bins);hi=sum(a<=c for a,b in bins)
        for j in range(lo,hi+1):
            for s in range(2):
                if (j==0 and s==1) or (j==3 and s==0):continue
                v=g(c,j,s)
                if v==0:continue
                k=min(v,(-v)%P)
                choices.setdefault(k,[]).append((c,j,s,1 if k==v else -1))
    # This property is checked, not assumed from the geometry. The only possible
    # collisions in these domains are reflected inverse pairs, or none.
    for k,a in choices.items():
        assert len(a)<=2
        if len(a)==2:
            (c,j,s,e),(C,J,S,E)=a
            assert (C,J,S)==(3*d-c,3-j,1-s) and e==-E
    return choices,(neg-g(d,1,0))%P,N-1

def kernel(v,P):
    n=len(v);E=[[int(i==j) for j in range(n)] for i in range(n)];w=v[:]
    p=next((i for i,x in enumerate(v) if gcd(P,x)==1),None)
    if p is None:
        for i,x in enumerate(v):
            for j,y in enumerate(v):
                if i==j or gcd(P,x,y)!=1:continue
                for k in range(1,100):
                    if gcd(P,x+k*y)==1:
                        p=i;w[i]=(x+k*y)%P;E[i][j]=k;break
                if p is not None:break
            if p is not None:break
    assert p is not None
    inv=pow(w[p],-1,P);B=[]
    for i in range(n):
        if i==p:r=[P*x for x in E[p]]
        else:
            k=(-w[i]*inv)%P
            if k>P//2:k-=P
            r=[x+k*y for x,y in zip(E[i],E[p])]
        B.append(r)
    return B,E[p],inv

def certify_basis(b,v,P):
    n=len(v)
    assert len(b)==n and all(len(r)==n for r in b)
    assert all(sum(x*y for x,y in zip(r,v))%P==0 for r in b)
    # The kernel has index P because the row map is surjective (gcd(P,v)=1).
    # A full rank integer sublattice of the same index is exactly the kernel.
    assert gcd(P,*v)==1 and abs(int(Matrix(b).det(method='domain-ge')))==P

def ldl(b,x0):
    n=len(b);mu=[[F(0)]*n for _ in range(n)];D=[];h=[]
    for i,r in enumerate(b):
        for j in range(i):
            g=sum(a*c for a,c in zip(r,b[j]))
            mu[i][j]=(g-sum(mu[i][k]*mu[j][k]*D[k] for k in range(j)))/D[j]
        Di=F(sum(a*a for a in r))-sum(mu[i][k]**2*D[k] for k in range(i))
        assert Di>0;D.append(Di)
        h.append((sum(a*c for a,c in zip(r,x0))-sum(mu[i][k]*D[k]*h[k] for k in range(i)))/Di)
    # Exact nearest-plane reduction: shifting by lattice rows keeps the coset.
    for i in range(n-1,-1,-1):
        z=(h[i]+F(1,2)).numerator//(h[i]+F(1,2)).denominator
        if z:
            h[i]-=z
            for j in range(i):h[j]-=z*mu[i][j]
            x0=[a-z*c for a,c in zip(x0,b[i])]
    assert sum(D[i]*h[i]**2 for i in range(n))==sum(a*a for a in x0)
    return mu,D,h,x0

def sphere(b,x0,radius,accept,stop=10000000):
    n=len(b);mu,D,h,x0=ldl(b,x0);nodes=0;leaves=0;z=[0]*n
    def rec(i,left):
        nonlocal nodes,leaves
        nodes+=1
        if nodes>stop:raise RuntimeError('enumeration budget, NOT an exclusion')
        if i<0:
            x=[a+sum(z[k]*b[k][j] for k in range(n)) for j,a in enumerate(x0)]
            assert sum(a*a for a in x)<=radius
            leaves+=1
            return x if accept(x) else None
        c=h[i]+sum(mu[k][i]*z[k] for k in range(i+1,n) if z[k])
        R=left/D[i];a,bden=c.numerator,c.denominator
        H=isqrt((R.numerator*bden*bden)//R.denominator)
        lo=-((H+a)//bden);hi=(H-a)//bden
        for zi in range(lo,hi+1):
            z[i]=zi
            rem=left-D[i]*(zi+c)**2
            assert rem>=0
            hit=rec(i-1,rem)
            if hit is not None:return hit
        z[i]=0
        return None
    hit=rec(n-1,F(radius));return hit,nodes,leaves,float(min(D)),float(max(D))

def solve(d,bins,extra=True,certificate=None):
    P,neg,logs=load(extra);choices,target,rad=make_case(d,bins,P,neg,logs);v=list(choices)
    groups=list(choices.values())
    g=gcd(P,*v)
    if target%g:return dict(status='gcd',n=len(v),gcd=g)
    if g!=1:
        P//=g;v=[x//g for x in v];target//=g
    basis,pivot,inv=kernel(v,P)
    x0=[((target*inv)%P)*x for x in pivot]
    assert sum(x*y for x,y in zip(v,x0))%P==target
    t=time.monotonic()
    if certificate and Path(certificate).exists():b=json.loads(Path(certificate).read_text())
    else:
        b=[[int(x) for x in r] for r in Matrix(basis).lll(delta=QQ(99,100)).tolist()]
        if certificate:Path(certificate).write_text(json.dumps(b))
    certify_basis(b,v,P)
    elapsed=time.monotonic()-t
    def accept(x):
        if any(abs(a)>1 for a in x):return False
        seq=[(d,1,0)]
        for a,g in zip(x,groups):
            if a:
                cands=[(c,j,s) for c,j,s,e in g if e==a]
                if not cands:return False
                assert len(cands)==1;seq+=cands
        seq.sort()
        return all(c<C and j<=J for (c,j,s),(C,J,S) in zip(seq,seq[1:]))
    hit,nodes,leaves,mi,ma=sphere(b,x0,rad,accept)
    if hit is not None:assert sum(x*y for x,y in zip(v,hit))%P==target
    return dict(status='excluded' if hit is None else 'relaxation_hit',n=len(v),bits=P.bit_length(),nodes=nodes,leaves=leaves,minGS=mi,maxGS=ma,lll=elapsed,hit=hit)

def intervals(a,b,h):return [(x,min(x+h-1,b)) for x in range(a,b+1,h)]
def cases(d,h):
    A=intervals(1,d,h);B=intervals(d+1,3*d,h)
    return [(u,v,w) for u in A for i,v in enumerate(B) for w in B[i:]]

if __name__=='__main__':
    d,h,idx=map(int,sys.argv[1:4]);cs=cases(d,h)
    print('case',idx,'of',len(cs),cs[idx],flush=True)
    print(solve(d,cs[idx],certificate=f'basis-d{d}-h{h}-{idx}.json'),flush=True)
