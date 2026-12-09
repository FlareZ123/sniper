#!/usr/bin/env python3
"""Exact formal factor checks and optional bounded census replay; Python stdlib."""
from collections import Counter, defaultdict
from itertools import combinations, accumulate
import argparse

ZERO=(0,)*4
class P(dict):
    def __init__(self,x=0):
        super().__init__({ZERO:x} if isinstance(x,int) and x else {} if isinstance(x,int) else {k:v for k,v in x.items() if v})
    def __add__(self,x):
        r=Counter(self);r.update(P(x));return P(r)
    __radd__=__add__
    def __neg__(self):return P({k:-v for k,v in self.items()})
    def __sub__(self,x):return self+-P(x)
    def __rsub__(self,x):return P(x)+-self
    def __mul__(self,x):
        r=Counter()
        for a,v in self.items():
            for b,w in P(x).items():r[tuple(i+j for i,j in zip(a,b))]+=v*w
        return P(r)
    __rmul__=__mul__
    def __pow__(self,n):
        r=P(1)
        for _ in range(n):r=r*self
        return r
Q,A,B,C=[P({tuple(int(i==j) for i in range(4)):1}) for j in range(4)]
def prod(xs):
    r=P(1)
    for x in xs:r=r*x
    return r
def H(g,j):
    return sum((prod(1-prod(g[a:b]) for a,b in zip((0,)+cuts,cuts+(5,))) for cuts in combinations(range(1,5),j)),P(0))
def parity(g,h,j):return (1-Q)**2*(H(g,j)-H(h,j))+Q*(H(g,j+2)-H(h,j+2))
def symbolic():
    W=B
    g=[A,Q,A*Q,A*Q,Q*W]
    h=[A,A*Q**2,W,Q,A*Q]
    assert parity(g,h,1)==Q*(A-1)*(Q-1)*(A*Q-1)*(A*Q**2-W)
    h=[A,W,A*Q**2,Q,A*Q]
    assert parity(g,h,1)==(Q-1)*(A*Q**2-W)*(A**2*Q**2+A*Q**3-2*A*Q**2-2*A*Q+A+Q)
    g=[Q,A,B,C,Q*A*B];h=[Q,A,A*B,B,Q*C]
    assert parity(g,h,1)==-Q*(B-1)*(Q-1)**2*(A**2*B-C)
    g=[Q,A,Q,C,Q**2*A];h=[Q,A,A*Q,Q,Q*C]
    assert parity(g,h,2)==(Q-1)**4*(Q+1)*(A**2*Q-C)
    g=[Q,A,Q,A**2*Q,Q**2*A];h=[Q,A,A*Q,Q,A**2*Q**2]
    assert parity(g,h,1)==P(0) and parity(g,h,2)==P(0)
    g=[A,B,A,A*B,B];h=[A,A*B,B,A,B]
    assert parity(g,h,1)==P(0) and parity(g,h,2)==P(0)
    print('PASS 8 formal parity/factor identities')
def value(g):
    n=sum(g)-1; base=1<<(2*n+2);ones=set(accumulate(g[:-1]));u,v=0,1
    for i in range(1,n+1):u,v=v,(base-(i in ones))*v-u
    return v
def coeffs(g):
    ones=set(accumulate(g[:-1]));p,q=[],[1]
    for i in range(1,sum(g)):
        r=[0]+q[:]
        if i in ones:
            for j,c in enumerate(q):r[j]-=c
        for j,c in enumerate(p):r[j]-=c
        p,q=q,r
    return q
def canon(g):g=tuple(g);return min(g,g[::-1])
def pair(a,b):return frozenset((canon(a),canon(b)))
def predicted(n):
    out=set()
    if (n+1)%3==0:
        m=(n+1)//3
        for e in range(1,(m-1)//2+1):
            a=m-e;out.add(pair((a,e,a,a+e,e),(a,a+e,e,a,e)))
    if n>=8 and n%4==0:
        b=n//4-1;out.add(pair((1,b,1,2*b+1,b+2),(1,b,b+1,1,2*b+2)))
    if n==9:out.add(pair((1,1,2,2,4),(1,3,3,1,2)))
    return out
def replay(path,maxn):
    actual=defaultdict(set);hash_buckets=0;false=0
    for line in open(path):
        n,*gs=line.split('|');n=int(n);gs=[tuple(map(int,g.split())) for g in gs];hash_buckets+=1
        fibres=defaultdict(set)
        for g in gs:
            assert len(g)==5 and min(g)>=1 and sum(g)==n+1 and canon(g)==g
            fibres[value(g)].add(g)
        for f in fibres.values():
            if len(f)>1:actual[n].add(frozenset(f))
            else:false+=1
    for n in range(4,maxn+1):assert actual[n]==predicted(n),(n,actual[n],predicted(n))
    print('PASS census',maxn,'hash buckets',hash_buckets,'true fibres',sum(map(len,actual.values())),'false singleton buckets',false)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--census');ap.add_argument('--maxn',type=int,default=80);args=ap.parse_args()
    symbolic();assert coeffs((1,1,2,2,4))==coeffs((1,3,3,1,2))==[-1,-4,17,13,-34,-6,21,-2,-4,1]
    print('PASS isolated polynomial')
    if args.census:replay(args.census,args.maxn)
