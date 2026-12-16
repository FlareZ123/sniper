#!/usr/bin/env python3
"""Exact proof for every C5 with two attached stars (all nonnegative integer multiplicities).
No third-party packages, numerical root computations, or bounded graph-size assumptions.
A failure to find a coefficient certificate aborts; no heuristic acceptance."""
import itertools, math
from collections import defaultdict
Z=(0,0,0)
class P(dict):
    def __init__(self,x=0):
        super().__init__(x if isinstance(x,dict) else ({Z:x} if x else {}))
    def __add__(a,b):
        b=b if isinstance(b,P) else P(b);c=P(a)
        for k,v in b.items():
            c[k]=c.get(k,0)+v
            if not c[k]: del c[k]
        return c
    __radd__=__add__
    def __neg__(a): return P({k:-v for k,v in a.items()})
    def __sub__(a,b): return a+-b
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        if isinstance(b,int): return P({k:v*b for k,v in a.items()} if b else {})
        c=defaultdict(int)
        for x,u in a.items():
            for y,v in b.items(): c[tuple(i+j for i,j in zip(x,y))]+=u*v
        return P({k:v for k,v in c.items() if v})
    __rmul__=__mul__
    def __pow__(a,n):
        c=P(1)
        for i in range(n):c=c*a
        return c
    def subs(a,vs):
        return sum((v*math.prod(p**e for p,e in zip(vs,k)) for k,v in a.items()),P())
    def pos(a): return all(v>=0 for v in a.values())
    def negs(a): return sum(v<0 for v in a.values())
X=P({(1,0,0):1});Y=P({(0,1,0):1});T=P({(0,0,1):1});vs=[X,Y,T]
def parts(s):
    if not s:yield ();return
    x,*r=s
    for p in parts(r):
        yield ((x,),)+p
        for j in range(len(p)):yield p[:j]+((x,)+p[j],)+p[j+1:]
def coeff(a,b,d,omit=0):
    V=[i for i in range(7) if not (omit>>i&1)]
    ed={tuple(sorted((i,(i+1)%5))) for i in range(5)}
    ed|={(i,5) for i in range(5) if a>>i&1}|{(i,6) for i in range(5) if b>>i&1}
    if d:ed.add((5,6))
    out=[0]*5
    for par in parts(V):
        if all(tuple(sorted(e)) in ed for s in par for e in itertools.combinations(s,2)):
            out[len(V)-len(par)]+=1
    return out
def core_rep(a,b):
    def orb(x):
        return [sum(((x>>i)&1)<<((s+i*k)%5) for i in range(5)) for s in range(5) for k in [1,-1]]
    return min(tuple(sorted((x,y))) for x,y in zip(orb(a),orb(b)))==(a,b)
def m1(a,b,d):
    c=coeff(a,b,d);A=coeff(a,b,d,1<<5);B=coeff(a,b,d,1<<6);C=[1,5,5];x=X+T;y=Y+T
    p=[P(i) for i in c]
    for i in range(1,5):
        p[i]+=x*A[i-1]+y*B[i-1]+((x*y-(1-d)*T)*C[i-2] if i>=2 else P())
    return p
def disc(a,b,c,d):
    return (256*d**3-192*a*c*d*d-128*b*b*d*d+144*b*c*c*d-27*c**4
            +144*a*a*b*d*d-6*a*a*c*c*d-80*a*b*b*c*d+18*a*b*c**3
            +16*b**4*d-4*b**3*c*c-27*a**4*d*d+18*a**3*b*c*d
            -4*a**3*c**3-4*a*a*b**3*d+a*a*b*b*c*c)
def shift(p,j,k):
    c=defaultdict(int)
    for e,v in p.items():
        for i in range(e[j]+1):
            t=list(e);t[j]=i;c[tuple(t)]+=v*math.comb(e[j],i)*k**(e[j]-i)
    return P({e:v for e,v in c.items() if v})
def fix(p,j,k):
    c=defaultdict(int)
    for e,v in p.items():
        t=list(e);t[j]=0;c[tuple(t)]+=v*k**e[j]
    return P({e:v for e,v in c.items() if v})
def leading_neg(p):
    pos=[e for e,v in p.items() if v>0]
    return [e for e,v in p.items() if v<0 and not any(all(a<=b for a,b in zip(e,f)) for f in pos)]
def go(p,base=(0,0,0),active=(0,1,2),limit=12):
    if p.pos():return 1
    assert active and not leading_neg(p)
    # Search heuristic only; exact split proof below.
    opts=[];num=p.negs()
    for j in active:
        for k in [1,2,4,8,12,16,24,32]:
            if k>limit:break
            q=shift(p,j,k);nn=q.negs()
            opts.append((100*nn+k*num,k,j,q))
            if not nn:break
    opts.sort(key=lambda t:t[:3]);_,k,j,q=opts[0]
    # The disjoint cases x_j=0,...,k-1, and x_j=k+y, y>=0, cover all integers.
    n=1
    for t in range(k):
        n+=go(fix(p,j,t),base,tuple(i for i in active if i!=j),limit)
    b=list(base);b[j]+=k;assert max(b)<=40
    return n+go(q,tuple(b),active,limit)
def main():
    total=nodes=worst=0
    for a in range(32):
        for b in range(a,32):
            if not core_rep(a,b):continue
            for d in [0,1]:
                _,q,r,s,t=m1(a,b,d)
                F=3*q*q-8*r
                G=3*q**4+16*r*r-16*q*q*r+16*q*s-64*t
                D=disc(q,r,s,t)
                for f in [F,G,D]:
                    for i,j in [(0,1),(1,0)]:
                        sub=vs.copy();sub[i]=vs[i]+vs[j]
                        n=go(f.subs(sub));nodes+=n;worst=max(worst,n)
                total+=1
    assert total==156
    print("CERTIFIED",total,"cores",nodes,"subdivision nodes",worst,"maximum single tree")
if __name__=="__main__":main()
