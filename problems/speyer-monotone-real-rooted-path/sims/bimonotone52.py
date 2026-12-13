#!/usr/bin/env python3
"""Exact local segment diagnostic; not a substitute for the analytic proof."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement
import random


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def poly(a):
    p=[1]
    for u in a: p=mul(p,[1,u])
    return p

def sgn(x): return (x>0)-(x<0)
def evalp(p,x):
    y=0
    for a in p: y=y*x+a
    return y

def det(A):
    A=[list(row) for row in A]; n=len(A)
    if n==0: return 1
    sign=last=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if A[i][k]),None)
        if p is None: return 0
        if p!=k: A[k],A[p]=A[p],A[k]; sign=-sign
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=A[i][j]*A[k][k]-A[i][k]*A[k][j]
                assert v%last==0
                A[i][j]=v//last
            A[i][k]=0
        last=A[k][k]
    return sign*A[-1][-1]

def check(a,b):
    n=len(a); P,Q=poly(a),poly(b)
    d=[y-x for x,y in zip(P[1:],Q[1:])]
    J=[i for i,x in enumerate(d) if x]
    if not J: return None
    a0=J[0]; b0=n-1-J[-1]; h=[]; Z=set(range(n))-set(J)
    for i,j in zip(J,J[1:]):
        L=j-i-1
        v=L+int(sgn(d[j])==sgn(d[i])*(-1)**(L+1))
        h.append(v)
        if v==L+1: Z.add(j)
    Z=sorted(Z); r=1+a0+b0+sum(h); assert r==len(Z)+1
    # Construct explicit weak alternating witness in the ORIGINAL d list.
    start=sgn(d[J[0]])*(-1)**a0
    want=[start*(-1)**i for i in range(r)]
    pos=[]; k=0
    for i,x in enumerate(d):
        if k<r and x*want[k]>=0: pos.append(i); k+=1
    assert k==r
    # Cancel exact common multiplicities; greedy alternating signs in reduced
    # descending root differences (nonzero by disjointness).
    C=Counter(a)&Counter(b)
    aa=sorted((Counter(a)-C).elements()); bb=sorted((Counter(b)-C).elements())
    assert len(aa)==len(bb) and set(aa).isdisjoint(bb)
    take=[]; k=0
    for u,v in reversed(list(zip(aa,bb))):
        if k<r and sgn(v-u)==want[k]: take.append((u,want[k])); k+=1
    assert k==r,(a,b,d,want,aa,bb)
    take.reverse()
    U=[u for u,s in take]; sigma=take[0][1]
    assert sigma==sgn(d[J[-1]])*(-1)**b0
    # Exact cofactor construction.
    R=poly(sorted((Counter(a)-Counter(U)).elements())); K=poly(U)
    T=[[R[j-i] if 0<=j-i<len(R) else 0 for i in range(r)] for j in range(n)]
    v=[sgn(d[J[0]])*(-1)**(a0+i)*det([[T[j][l] for l in range(r) if l!=i] for j in Z]) for i in range(r)]
    H=mul(R,[0]+v)
    assert H[0]==0
    for j in range(n):
        assert sgn(H[j+1])==(0 if j in Z else sgn(d[j]))
        assert H[j+1]*d[j]>=0
    assert all(not x or sgn(x)*(-1)**(r-1-i)==sigma for i,x in enumerate(v))
    assert any(v)
    # Cluster endpoint count transfer; disjoint rational one-sided brackets.
    bounds=[]; half=F(1,2)
    eps=F(1)
    for j,x in enumerate(H[1:]):
        if x: eps=min(eps,F(abs(d[j]),2*abs(x)))
    distinct=sorted(set(a))
    for t,(u,s) in enumerate(take):
        assert s==sigma*(-1)**t
        lo=next(i for i,x in enumerate(a) if x==u)
        hi=n-1-next(i for i,x in enumerate(reversed(a)) if x==u)
        ix=lo if s<0 else hi
        slack=s*(b[ix]-u); assert slack>0,(a,b,u,s,ix,aa,bb)
        delta=half*min([F(u),F(slack)]+[F(abs(z-u)) for z in distinct if z!=u])
        w=F(u)+s*delta
        assert 0< w and min(u,b[ix])<w<max(u,b[ix])
        A=evalp(K,-w); B=evalp(v,-w)
        assert sgn(A)==-sigma and sgn(B)==sigma,(a,b,take,t,A,B)
        eps=min(eps,abs(A)/(2*abs(B)))
        bounds.append((u,w,ix,A,B))
    assert len({ix for _,_,ix,_,_ in bounds})==r
    for u,w,ix,A,B in bounds:
        assert sgn(A+eps*B)==-sigma
        assert sgn(eps*evalp(v,-F(u)))==sigma
    # intervals from u to w are pairwise disjoint interiors, and avoid all
    # retained distinct old values.  A selected double uses opposite sides.
    intervals=sorted((min(F(u),w),max(F(u),w)) for u,w,*_ in bounds)
    assert all(hi<=lo2 for (_,hi),(lo2,_) in zip(intervals,intervals[1:]))
    assert all(not (lo<z<hi) for lo,hi in intervals for z in distinct)
    assert eps>0
    return (len(C)>0, len(set(a))<n, len(J)<n, len(set(sgn(x) for x in d if x))>1, r)

def main():
    stats=Counter(); rng=random.Random(5201213)
    def run(a,b):
        flags=check(a,b)
        if flags is None: return
        stats['cases']+=1
        for name,flag in zip(['common','repeated','frozen','mixed_sign'],flags[:4]): stats[name]+=int(flag)
        stats['max_selected']=max(stats['max_selected'],flags[4])
    for n in range(1,7):
        roots=list(combinations_with_replacement(range(1,6 if n<6 else 5),n))
        for a in roots:
            for b in roots: run(a,b)
    for _ in range(2500):
        n=rng.randrange(2,13)
        a=tuple(sorted(rng.choices(range(1,18),k=n)))
        b=tuple(sorted(rng.choices(range(1,18),k=n)))
        run(a,b)
    print(dict(stats)); print('PASS: exact cofactor coefficients, root sign brackets and coordinate slack')
if __name__=='__main__': main()

# Higher-alternation stress test: the targets are implicit algebraic roots of
# a sufficiently small, exact rational signed coefficient perturbation.
def high_patterns():
    from itertools import product
    rng=random.Random(5201214); total=0; max_r=0
    def run(d):
        nonlocal total,max_r
        n=len(d); J=[i for i,x in enumerate(d) if x]
        if not J: return
        P_roots=tuple(range(3,3+n)); P=poly(P_roots)
        signs=[]; E=F(1)
        for i,u in enumerate(P_roots):
            value=evalp(d,-u)
            assert value # base >=3, leading nonzero dominates smaller powers
            signs.append(sgn(value)*(-1)**i)
            w=F(u)+F(signs[-1],4)
            p=evalp(P,-w); q=evalp(d,-w)
            assert sgn(p)==-sgn(value)
            if q: E=min(E,abs(p)/(2*abs(q)))
        # Q=P+E*[0]+E*d: its degree-n roots lie in the prescribed disjoint
        # one-sided brackets, verified at both endpoints.  Thus signs above
        # are the true sorted-root secant signs, not a floating approximation.
        for i,u in enumerate(P_roots):
            w=F(u)+F(signs[i],4)
            assert sgn(evalp(P,-w)+E*evalp(d,-w))==-sgn(evalp(d,-u))
        a0=J[0]; b0=n-1-J[-1]; Z=set(range(n))-set(J)
        for i,j in zip(J,J[1:]):
            L=j-i-1
            if sgn(d[j])==sgn(d[i])*(-1)**(L+1): Z.add(j)
        Z=sorted(Z); r=len(Z)+1
        start=sgn(d[J[0]])*(-1)**a0
        want=[start*(-1)**i for i in range(r)]
        k=0; U=[]
        for u,s in reversed(list(zip(P_roots,signs))):
            if k<r and s==want[k]: U.append(u); k+=1
        assert k==r,(d,signs,want)
        U.reverse(); sigma=want[-1]
        R=poly(sorted(set(P_roots)-set(U))); K=poly(U)
        T=[[R[j-i] if 0<=j-i<len(R) else 0 for i in range(r)] for j in range(n)]
        v=[sgn(d[J[0]])*(-1)**(a0+i)*det([[T[j][l] for l in range(r) if l!=i] for j in Z]) for i in range(r)]
        H=mul(R,[0]+v)
        assert H[0]==0 and any(v)
        assert all(sgn(H[j+1])==(0 if j in Z else sgn(d[j])) for j in range(n))
        assert all(not x or sgn(x)*(-1)**(r-1-i)==sigma for i,x in enumerate(v))
        for t,u in enumerate(U):
            assert signs[P_roots.index(u)]==sigma*(-1)**t
        total+=1; max_r=max(max_r,r)
    for n in range(1,9):
        for d in product((-1,0,1),repeat=n): run(d)
    for _ in range(1000): run(tuple(rng.choices((-1,0,1),k=rng.randrange(9,15))))
    print({'high_patterns':total,'max_selected':max_r}); print('PASS: exact algebraic-target signed support masks')

if __name__=='__main__': high_patterns()
