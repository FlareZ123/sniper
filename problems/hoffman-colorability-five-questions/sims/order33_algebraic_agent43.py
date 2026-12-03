"""Exact real-root enumeration for order-33 cubic conjugate budget.
Requires SymPy (exact rational root isolation and irreducibility). No floats
are used in pruning. Each prefix polynomial is a scaled derivative.
"""
from math import comb
from collections import Counter
from sympy import Poly, Symbol, Rational
x=Symbol('x');Q=1<<16
L=-(11*Q+5)//6; R=(11*Q+2)//3
# Outer grid endpoints, exact rational interval [L/Q,R/Q].

def ceild(a,b):return -(-a//b)

def ev(p,t):
    v=p[0];q=Q
    for a in p[1:]:v=v*t+a*q;q*=Q
    return v

def ev_range(p,a,b):
    lo=hi=p[0];q=Q
    for c in p[1:]:
        vals=(lo*a,lo*b,hi*a,hi*b)
        lo=min(vals)+c*q;hi=max(vals)+c*q;q*=Q
    return lo,hi

def bracket(p,a,b):
    va=ev(p,a);vb=ev(p,b)
    if va==0:return (a,a)
    if vb==0:return (b,b)
    if va*vb>=0:return None
    while b-a>1:
        m=(a+b)//2;v=ev(p,m)
        if v==0:return (m,m)
        if (v>0)==(va>0):a=m;va=v
        else:b=m;vb=v
    return a,b

def exact_isolate(p):
    poly=Poly.from_list(p,x)
    iv=poly.intervals(eps=Rational(1,16*Q))
    if len(iv)!=len(p)-1 or any(mult!=1 for _,mult in iv):return None
    out=[]
    for (a,b),m in iv:
        aa=int((a*Q).__floor__());bb=int((b*Q).__ceil__())
        if bb<L or aa>R:return None
        out.append((aa,bb))
    return out

def enumerate_d(d):
    stats=Counter();out=[];fallback=Counter()
    def rec(a,roots):
        j=len(a);q=[comb(d-k,j-k)*v for k,v in enumerate(a)]+[0];scale=Q**j
        lo=-10**9;hi=10**9
        for i,(l,r) in enumerate([(L,L)]+roots+[(R,R)]):
            v,w=ev_range(q,l,r)
            if (j-i)%2:hi=min(hi,ceild(-v,scale)-1)
            else:lo=max(lo,(-w)//scale+1)
        for c in range(lo,hi+1):
            # The conjugate budget and r<=4 imply these trace ranges.
            if j==1 and d==6 and not -3<=-c<=-1:continue
            if j==1 and d==5 and not -3<=-c<=1:continue
            p=q[:-1]+[c]
            # Root brackets between the outward critical-point intervals.
            ends=[(L,L)]+roots+[(R,R)]
            rr=[]
            for i in range(j):
                b=bracket(p,ends[i][1],ends[i+1][0]) if ends[i][1]<=ends[i+1][0] else None
                if b is None:break
                rr.append(b)
            if len(rr)!=j or any(rr[i][1]>=rr[i+1][0] for i in range(j-1)):
                fallback[j]+=1;rr=exact_isolate(p)
                if rr is None:continue
            if sum(l>0 for l,r in rr)>2 or sum(6*l>11*Q for l,r in rr)>1:continue
            stats[j]+=1
            if j<d:rec(a+[c],rr);continue
            u,v=rr[-1]
            if v*v<=5*Q*Q or 3*u>11*Q:continue
            if any(2*l>v or 2*r < -v for l,r in rr[:-1]):continue
            if (d-3)*(u if d>=3 else v)**3+8*sum(l**3 for l,r in rr[:-1])>0:continue
            poly=Poly.from_list(p,x)
            if not poly.is_irreducible:continue
            out.append((p,rr))
    rec([1],[])
    return stats,fallback,out
