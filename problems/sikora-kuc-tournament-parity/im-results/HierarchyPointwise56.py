#!/usr/bin/env python3
"""Exact pointwise EGF envelope for nearly balanced recursive tournaments.
Python standard library only. All proof decisions use integers or Fractions.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product, combinations
from math import factorial
import argparse, time

S=10**30
STEP=50


def canonical(incoming):
    """Minimum full orientation code over indegree-sorted labellings."""
    groups=defaultdict(list)
    for i,mask in enumerate(incoming): groups[mask.bit_count()].append(i)
    groups=[groups[k] for k in sorted(groups)]
    best=None
    for blocks in product(*(permutations(g) for g in groups)):
        order=sum(blocks,())
        code=0
        for j in range(len(order)):
            for i in range(j): code=(code<<1)|((incoming[order[j]]>>order[i])&1)
        best=code if best is None else min(best,code)
    return best


def decode(q,code):
    inc=[0]*q
    for j in range(q-1,0,-1):
        for i in range(j-1,-1,-1):
            if code&1: inc[j]|=1<<i
            else: inc[i]|=1<<j
            code>>=1
    assert code==0
    return inc


def representatives(qmax):
    reps={0}
    for q in range(2,qmax+1):
        nxt=set()
        for code in reps:
            inc=decode(q-1,code)
            for mask in range(1<<(q-1)):
                x=[v|((1<<(q-1)) if (mask>>i)&1==0 else 0) for i,v in enumerate(inc)]+[mask]
                nxt.add(canonical(x))
        reps=nxt
        print('REP',q,len(reps),flush=True)
        yield q,reps


def quotient_polynomials(qmax):
    ps={}
    for q,reps in representatives(qmax):
        pp=[set(),set(),set()]
        for code in reps:
            inc=decode(q,code)
            for p in (0,1):
                for par in (0,1):
                    terms=Counter()
                    for e in range(1<<q):
                        k=e.bit_count()
                        if k%2!=par: continue
                        b=sum(1 for i in range(q) if e>>i&1 and (p+(inc[i]&e).bit_count())%2==0)
                        terms[q-k,b,k-b]+=1
                    assert sum(terms.values())==2**(q-1)
                    r=p+1 if par else 0
                    # For the 0/1-selected terms no individual AM-GM penalty is needed.
                    assert terms[(q,0,0)]==(1 if par==0 else 0)
                    assert terms[(q-1,1,0)]==(q if r==1 else 0)
                    assert terms[(q-1,0,1)]==(q if r==2 else 0)
                    pp[r].add(tuple(sorted((m,c) for m,c in terms.items() if c)))
        ps[q]=[tuple(sorted(v)) for v in pp]
        print('POLYS',q,[len(v) for v in pp],flush=True)
    return ps


def ceil(x):
    return -(-x.numerator//x.denominator)


def base(x):
    """Scaled upper bound for z<=4/STEP, from b1=2, b3<=2, b_m<=2^m."""
    assert 0<=x<=F(4,STEP)
    s=2*x
    v=[1+s**4/(24*(1-s/5)),s+s**5/(120*(1-s/6)),x**3/3+s**7/(5040*(1-s/8))]
    return tuple(ceil(S*a) for a in v)


def interp(B,j,i):
    """Child argument j/STEP, using convexity in the unnormalised EGF."""
    if j<=4: return base(j/STEP)
    k=j.numerator//j.denominator
    assert k+1<i
    f=j-k
    return tuple(ceil((1-f)*a+f*b) for a,b in zip(B[k],B[k+1]))


def envelope(ps,eps,hi):
    B=[base(F(i,STEP)) for i in range(5)]
    mons={q:sorted({v for r in ps[q] for terms in r for v,c in terms}) for q in ps}
    for i in range(5,hi*STEP+1):
        cur=list(B[-1]) # retain monotonicity of the upper grid
        for q,pq in ps.items():
            U=interp(B,(1-eps)*i/q,i);V=interp(B,(1+eps)*i/q,i)
            assert all(0<u<=v for u,v in zip(U,V)),(i,q,U,V)
            ss=[u+v for u,v in zip(U,V)]
            h=[F(v-u,v+u) for u,v in zip(U,V)]
            dist=[[abs(x-y) for y in h] for x in h]
            # use exact rational AM-GM of positive affine factors, rounded upward
            vals={}
            pw=[[s**j for j in range(q+1)] for s in ss]
            den=(2*S)**q
            for a,b,d in mons[q]:
                penalty=F(1)
                if b+d>=2:
                    med=min(a*dist[0][j]+b*dist[1][j]+d*dist[2][j] for j in range(3))
                    penalty=(1+med/q)**q
                z=F(S*pw[0][a]*pw[1][b]*pw[2][d],den)*penalty
                vals[a,b,d]=ceil(z)
            for r in range(3):
                cur[r]=max(cur[r],max(sum(c*vals[v] for v,c in terms) for terms in pq[r]))
        B.append(tuple(cur))
    return B


def check_grid(B,lo,hi,c):
    """Exp(c z) lower Taylor series, exact rational cross-products."""
    E=200
    ef=factorial(E)
    ed=c.denominator*STEP
    eden=ed**E*ef
    ex=[ed**(E-j)*(ef//factorial(j)) for j in range(E+1)]
    worst=0.; at=None
    for i in range(lo*STEP,hi*STEP):
        t=0
        for a in reversed(ex):t=t*(c.numerator*i)+a
        lhs=2*max(B[i+1])*eden
        rhs=S*t
        assert lhs<=rhs,(i,lhs/rhs)
        if lhs/rhs>worst:worst=lhs/rhs;at=F(i,STEP)
    print('GRID PASS', (hi-lo)*STEP, 'intervals', 'worst diagnostic ratio',worst,'at',at,flush=True)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--qmax',type=int,default=8);ap.add_argument('--eps',type=F,default=F(3,250));ap.add_argument('--c',type=F,default=F(199,200));ap.add_argument('--lo',type=int,default=10);a=ap.parse_args()
    hi=ceil(a.lo*a.qmax/(1-a.eps))
    assert 0<=a.eps<F(1,2) and 0<a.c<1
    t=time.time();ps=quotient_polynomials(a.qmax);B=envelope(ps,a.eps,hi);check_grid(B,a.lo,hi,a.c)
    print('THEOREM CERTIFIED',a.qmax,'epsilon',a.eps,'c',a.c,'base interval',a.lo,hi,'seconds',time.time()-t)
if __name__=='__main__':main()
