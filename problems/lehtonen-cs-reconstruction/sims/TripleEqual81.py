#!/usr/bin/env python3
"""Exact equal-multiplicity symmetric binary deck decision, plus literal audit.
No external libraries. Author-level analytic companion, not a new original count.
"""
from math import gcd
from itertools import permutations
from collections import Counter

class DSU:
    def __init__(self,n): self.p=list(range(n)); self.z=[1]*n
    def find(self,x):
        while self.p[x]!=x:
            self.p[x]=self.p[self.p[x]]; x=self.p[x]
        return x
    def union(self,x,y):
        x,y=self.find(x),self.find(y)
        if x==y:return
        if self.z[x]<self.z[y]:x,y=y,x
        self.p[y]=x; self.z[x]+=self.z[y]

def smaller_threshold(b,a,s):
    if s>=b-1:return 1
    k,u=divmod(b-1-s,a)
    return 2*k+(1 if u==0 else 2 if u==1 else 3)

def units(a,b,s):
    assert 2<=a<b and s>=1
    return (gcd(a+1,b)==gcd(b+1,a)==1 and
            s>=a-1+b//(a+1) and s>=smaller_threshold(b,a,s))

def cycle(a,b,s, shortcut=True):
    """Return (aligns, witness count or None). Requires s>=a, (a+1)s>=b."""
    Q=(a+1)*s; P=a*a; B=a*b-1; A=b-P; C=Q-b; D=gcd(A,B)
    assert s>=a and C>=0
    if (a-1)%D:return False,1
    if shortcut and C>=P-1 and P*s>=B:return True,None
    # Circular interval difference array marks EXACT starts of the A-edges.
    d=[0]*(B+1)
    def add(l,r):
        d[l]+=1; d[r+1]-=1
    for j in range(1,s+1):
        if C+1>=B:add(0,B-1);break
        l=(P*j)%B; r=l+C
        if r<B:add(l,r)
        else:add(l,B-1);add(0,r-B)
    g=DSU(B); n=0
    for t in range(B):
        n+=d[t]
        if n:g.union(t,(t+A)%B)
    N=(1+a+b)*s
    for x in range(1,N):
        j=min(s,x//b)
        if g.find((a*x)%B)!=g.find((x-A*j)%B):return False,x
    return True,None

class RangeEqual:
    """Exact equality of ranges of two strings via power-of-two substring DSU.
    A level has all starts of length 2**k on BOTH strings. A component's
    spanning star is propagated down to equalities of its two halves.
    """
    def __init__(self,n):
        self.n=n; self.ns=[]; self.d=[]
        k=0
        while 1<<k<=n:
            m=n-(1<<k)+1;self.ns.append(m);self.d.append(DSU(2*m));k+=1
    def add(self,l,r,h):
        # first string [l,l+h) equals second string [r,r+h)
        assert 0<=l<=self.n-h and 0<=r<=self.n-h and h>0
        k=h.bit_length()-1; q=1<<k; m=self.ns[k]
        self.d[k].union(l,m+r);self.d[k].union(l+h-q,m+r+h-q)
    def finish(self):
        for k in range(len(self.d)-1,0,-1):
            m=self.ns[k]; m2=self.ns[k-1]; q=1<<(k-1)
            g=self.d[k]; down=self.d[k-1]
            for i in range(2*m):
                j=g.find(i)
                if i==j:continue
                i0=(i//m)*m2+i%m; j0=(j//m)*m2+j%m
                down.union(i0,j0);down.union(i0+q,j0+q)
        return self.d[0]

def marked(a,b,s, shortcut=True):
    """Exact nonunit exchange by O(a*s) reflected range equalities in boundary."""
    d=b-a; N=(1+a+b)*s
    assert s>=a and (a+1)*s>=b
    if shortcut and s>=2*a-1:return True,None
    # Group literal reflection intervals by residue. Counts in a residue are
    # r+d*n; reverse the second string so reflection becomes range equality.
    groups=[[] for _ in range(d)]
    for u in range((2*a+1)*s+1):
        q,r=divmod(u,d)
        lo=max(0,(u-s+a-1)//a); hi=min(2*s,u//a)
        for t in range(lo,hi+1):
            L=q+max(0,t-s); R=q+min(s,t)
            groups[r].append((L,R))
    for r, intervals in enumerate(groups):
        n=(N-r)//d+1
        g=RangeEqual(n)
        for L,R in intervals:
            g.add(L,n-1-R,R-L+1)
        p=g.finish()
        for x in range(n):
            if p.find(x)!=p.find(n+n-1-x):return False,r+d*x
    return True,None

def whole(a,b,s,shortcut=True):
    if not units(a,b,s):return False
    return cycle(a,b,s,shortcut)[0] and marked(a,b,s,shortcut)[0]

def literal(a,b,s,p):
    n=(1+a+b)*s+1;g=DSU(2*n)
    for i in range(s+1):
        for j in range(s+1):
            for k in range(s+1):
                g.union(i+a*j+b*k,n+p[0]*i+p[1]*j+p[2]*k)
    for x in range(n):
        if g.find(x)!=g.find(n+x):return False,x
    return True,None

def audit():
    count=Counter(); failures=[]
    for a in range(2,12):
        for b in range(a+1,36):
            for s in range(1,min(2*a+3,23)):
                # Verify unit dependencies at every small boundary, and complete
                # canonical permutations whenever the units permit reconstruction.
                if not units(a,b,s):
                    if literal(a,b,s,(a,1,b))[0] and literal(a,b,s,(b,a,1))[0]:
                        raise AssertionError(('unit',a,b,s))
                    count['unit_negative']+=1;continue
                count['unit_positive']+=1
                assert literal(a,b,s,(a,1,b))[0] and literal(a,b,s,(b,a,1))[0]
                for name,p,fn in [('cycle',(a,b,1),cycle),('marked',(1,b,a),marked)]:
                    truth=literal(a,b,s,p)[0]
                    assert fn(a,b,s,False)[0]==truth,(name,a,b,s,truth)
                    assert fn(a,b,s,True)[0]==truth,(name,'shortcut',a,b,s,truth)
                    count[name]+=1
                    if not truth:count[name+'_negative']+=1
                assert whole(a,b,s)==all(literal(a,b,s,p)[0] for p in permutations((1,a,b)))
                count['whole']+=1
    # Larger finite nondivisible obstruction, missed by very small sweeps.
    for a,b,s in [(9,37,11),(11,67,15),(13,79,17),(15,121,23),(15,121,27),(20,386,37)]:
        assert units(a,b,s)
        assert marked(a,b,s,False)[0]==literal(a,b,s,(1,b,a))[0]
        assert cycle(a,b,s,False)[0]==literal(a,b,s,(a,b,1))[0]
        count['large']+=1
    print(dict(count))

if __name__=='__main__':audit()
