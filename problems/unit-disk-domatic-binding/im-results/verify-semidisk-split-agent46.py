#!/usr/bin/env python3
"""Rational semidisk realization of the same PTT split graph.
Each halfdisk is (left coordinate, bottom coordinate, diameter).
"""
from fractions import Fraction as F
from math import isqrt, lcm

def construct(d):
    z=F(1,1000*d)
    N=100*(1000*d)**2
    t=F(isqrt(N*N//2),N)-4*z*z
    assert t>0 and t*t/2+2*z*z<F(1,4)
    assert 2*(t+8*z*z)**2>1
    sigma=F(1,256)
    lam=64*sigma*z*z
    assert 2*d*lam<F(1,16) and d*lam<sigma*z
    leafL=lam**(d-1)
    M=8/leafL+3
    R={}; Q={}; expected={}
    def go(w,a,b,c):
        L=b-a; h=c-a
        R[w]=(a,h,b-h)
        if len(w)==d-1:
            m=(a+b)/2; tau=L/64
            q=('path',w)
            Q[q]=(m-tau/4,m-tau/2,tau)
            expected[q]={w[:i] for i in range(len(w)+1)}
            return
        l=lam*L; C=c+L/4
        m=a+3*L/4+(d-1)*l
        s=sigma*L
        q=('sib',w)
        Q[q]=(m-s*t/2,C-m-s*(F(1,2)+t/2),s)
        expected[q]={w+(i,) for i in range(d)}
        for i in range(d):
            aa=a+3*L/4+2*i*l
            go(w+(i,),aa,aa+l,C)
    go((),F(0),F(1),-M)
    return R,Q,expected,M

def hits(u,v):
    # Centers (x,y) and radii, all cleared to integers.
    if u[0]>v[0]: u,v=v,u
    x,y,r=u; X,Y,R=v
    dx=X-x; dy=abs(Y-y)
    a=r*r-dx*dx
    if a<0: return False
    if dy<=R: return True
    return (dy-R)**2<=a

def strict_point(u,p):
    x,y,r=u; X,Y=p
    return X>x and (X-x)**2+(Y-y)**2<r*r

def audit(d,literal=True):
    r,q,expected,M=construct(d)
    def center(t): return (t[0],t[1]+t[2]/2,t[2]/2)
    r={w:center(t) for w,t in r.items()}; q={w:center(t) for w,t in q.items()}
    p=(M/4,-M/2)
    D=lcm(*(x.denominator for t in list(r.values())+list(q.values())+[p] for x in t))
    r={w:tuple(int(x*D) for x in t) for w,t in r.items()}; q={w:tuple(int(x*D) for x in t) for w,t in q.items()}
    p=tuple(int(x*D) for x in p)
    n=(d**d-1)//(d-1)
    assert len(r)==len(q)==n
    assert all(strict_point(t,p) for t in r.values())
    cross=0; rowpairs=0
    for k,t in q.items():
        e=expected[k]
        assert len(e)==d and all(hits(t,r[w]) for w in e)
        if literal:
            assert {w for w,u in r.items() if hits(t,u)}==e
            cross+=n
    if literal:
        l=list(q.values())
        for i,t in enumerate(l):
            for u in l[:i]:
                assert not hits(t,u)
                rowpairs+=1
    print(f'd={d} resources={n} rows={n} cross_edges={d*n} cross_pair_checks={cross} row_pair_checks={rowpairs}: PASS',flush=True)

if __name__=='__main__':
    import sys
    dmax=int(sys.argv[1]) if len(sys.argv)>1 else 6
    for d in range(2,dmax+1):
        audit(d,literal=d<=5)
