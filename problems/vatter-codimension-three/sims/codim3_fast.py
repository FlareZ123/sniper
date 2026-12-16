#!/usr/bin/env python3
"""Intrinsic codimension-three formula, via 2r-dimensional range emptiness.
All coordinates are zero-based. Uses no length m+3 permutations in formula().
The --verify option is an independent direct insertion-union comparison.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import defaultdict
from bisect import bisect_left
import argparse,random

class RangeIndex:
    """Static orthogonal emptiness index. Tiny subtrees use a bounded direct scan.
    O(N log^(d-1)(N+1)) space, O(N log^d(N+1)) build, O(log^d(N+1)) query
    for fixed dimension d. Inclusive integer box bounds.
    """
    __slots__=('a','b','lo','hi','nxt','pts','axis','d')
    def __init__(self, pts, axis=0):
        assert pts
        self.axis=axis; self.d=len(pts[0]); self.a=self.b=self.nxt=None
        self.pts=None
        if len(pts)<=12:
            self.pts=tuple(pts);self.lo=min(p[axis] for p in pts);self.hi=max(p[axis] for p in pts)
            return
        P=sorted(pts,key=lambda p:p[axis]);self.lo=P[0][axis];self.hi=P[-1][axis]
        if axis+1<self.d:self.nxt=RangeIndex(P,axis+1)
        n=len(P)//2
        self.a=RangeIndex(P[:n],axis);self.b=RangeIndex(P[n:],axis)
    def exists(self, low, high):
        k=self.axis
        if self.hi<low[k] or self.lo>high[k]:return False
        if self.pts is not None:
            return any(all(low[j]<=p[j]<=high[j] for j in range(k,self.d)) for p in self.pts)
        if low[k]<=self.lo and self.hi<=high[k]:
            return self.nxt.exists(low,high) if self.nxt is not None else True
        return self.a.exists(low,high) or self.b.exists(low,high)

def allowed(b,x,y):return x==len(b) or y not in (b[x],b[x]+1)

def restrict(code,ids):
    zs=sorted(code[i][2] for i in ids)
    return tuple((code[i][0],code[i][1],zs.index(code[i][2])) for i in ids)

def delete_key(b,E):
    vals=tuple(sorted(b[e] for e in E));S=set(E)
    return tuple(v-bisect_left(vals,v) for i,v in enumerate(b) if i not in S),vals

def box_bound(m,r,X,Y,dx,dy):
    low=[0]*(2*r);high=[m-1]*(2*r)
    for axis,thresholds,counts in [(0,X,dx),(r,Y,dy)]:
        for x,c in zip(thresholds,counts):
            if c>0:high[axis+c-1]=min(high[axis+c-1],x-1)
            if c<r:low[axis+c]=max(low[axis+c],x)
    if any(a>b for a,b in zip(low,high)):return None
    return low,high

def collision_codes(b,r,B2=frozenset()):
    """Minimal lex-earlier collision codes of size r=2 or 3.
    Enumerate only r-deletions of b and O_r(1) count profiles for each.
    """
    assert r in (2,3)
    m=len(b)
    if r>m:return set()
    groups=defaultdict(list)
    for E in combinations(range(m),r):
        K,V=delete_key(b,E);groups[K].append(E+V)
    ds=tuple(combinations_with_replacement(range(r+1),r))
    dxs=tuple(d for d in ds if d[0]==0)
    out=set()
    for points in groups.values():
        index=RangeIndex(points)
        for P in points:
            E,V=P[:r],P[r:]; z=tuple(V.index(b[e]) for e in E)
            for dx in dxs:
                X=tuple(e-j+dx[j] for j,e in enumerate(E))
                assert tuple(sorted(X))==X and min(X)>=0 and max(X)<=m
                for dy in ds:
                    Y=tuple(v-j+dy[j] for j,v in enumerate(V))
                    assert tuple(sorted(Y))==Y and min(Y)>=0 and max(Y)<=m
                    code=tuple((X[j],Y[z[j]],z[j]) for j in range(r))
                    if code in out or not all(allowed(b,x,y) for x,y,_ in code):continue
                    if r==3 and any(restrict(code,P) in B2 for P in combinations(range(r),2)):continue
                    box=box_bound(m,r,X,Y,dx,dy)
                    if box is not None and index.exists(*box):out.add(code)
    return out

def active3poly(m):return (m**6+6*m**5+10*m**4+16*m**3+55*m**2+26*m+30)//6

def degree(b,x,axis):
    return (len(b)+1 if x==len(b) else len(b)-1) if axis==0 else (len(b) if x in (0,len(b)) else len(b)-1)

def lift(b,P):
    return (len(b)**2+1+sum(degree(b,x,0)+degree(b,y,1) for x,y,z in P)
            +sum(allowed(b,p[0],q[1]) for p in P for q in P))

def pair_orient(P,i):
    a=P[i];b=P[1-i]
    return a[:2],b[:2],i==0,a[2]<b[2]

def merge_pairs(a,b):
    u,v,s,t=a;u2,w,p,q=b
    if u!=u2:return
    cs=[u,v,w]
    def orders(axis,k,l):
        for o in permutations(range(3)):
            if [cs[i][axis] for i in o]!=sorted(c[axis] for c in cs):continue
            if (o.index(0)<o.index(1))!=k or (o.index(0)<o.index(2))!=l:continue
            yield o
    for X in orders(0,s,p):
        for Y in orders(1,t,q):
            code=tuple((*cs[i],Y.index(i)) for i in X)
            ids=tuple(j for j,i in enumerate(X) if i!=0)
            yield restrict(code,ids)

def formula(b,verbose=False):
    assert len(b)>=1 and sorted(b)==list(range(len(b)))
    m=len(b);B=collision_codes(b,2);C=collision_codes(b,3,B)
    T1=sum(lift(b,P) for P in B)
    groups=defaultdict(list)
    for P in B:
        for i in range(2):
            o=pair_orient(P,i);groups[o[0]].append(o)
    T2=T3=0
    for L in groups.values():
        for a,b0 in product(L,repeat=2):
            for p in merge_pairs(a,b0):
                T2+=1;T3+=p in B
    assert T2%2==0 and T3%6==0
    ans=active3poly(m)-T1+T2//2-T3//6-len(C)
    if verbose:return ans,len(B),T1,T2//2,T3//6,len(C)
    return ans

def brute(b,r):
    G={b}
    for _ in range(r):
        G={tuple(x+(x>=v) for x in p[:j])+(v,)+tuple(x+(x>=v) for x in p[j:]) for p in G for j in range(len(p)+1) for v in range(len(p)+1)}
    return len(G)

def verify(max_all,random_n,random_count):
    rng=random.Random(92127)
    for m in range(1,max_all+1):
        count=0
        for b in permutations(range(m)):
            v=formula(b,True);g=brute(b,3)
            assert v[0]==g,(b,v,g)
            g2=brute(b,2);a2=(m**4+2*m**3+m**2+6*m+2)//2
            assert a2-v[1]==g2,(b,v,g2)
            count+=1
        print(m,count,'all PASS',flush=True)
    for m in range(max_all+1,random_n+1):
        for b in [tuple(range(m)),tuple(range(m-1,-1,-1))]+[tuple(rng.sample(range(m),m)) for _ in range(random_count)]:
            v=formula(b,True);g=brute(b,3)
            assert v[0]==g,(b,v,g)
        print(m,random_count+2,'selected PASS',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--verify',action='store_true');ap.add_argument('--max-all',type=int,default=5);ap.add_argument('--random-n',type=int,default=9);ap.add_argument('--random-count',type=int,default=3);ap.add_argument('pattern',nargs='*',type=int);a=ap.parse_args()
    if a.verify:verify(a.max_all,a.random_n,a.random_count)
    elif a.pattern:print(formula(tuple(x-1 for x in a.pattern),True))
