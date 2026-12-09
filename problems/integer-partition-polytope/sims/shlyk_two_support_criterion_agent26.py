"""Exact classification of Shlyk support vertices with two distinct sizes.
Author Agent 26. All arithmetic is integer except exact rational slope bounds.
Run this file to replay the independent finite convex-hull diagnostic.
"""
from fractions import Fraction
from math import gcd,isqrt
from functools import lru_cache


def short_relation(u,v,b,p):
    """Does u*x+v*y=0 mod b have a nonzero solution in [-p,p]^2?"""
    h=gcd(v,b)
    t=b//h
    inv=pow(v//h,-1,t) if t>1 else 0
    step=h//gcd(u,h)
    for x in range(0,p+1,step):
        y=(-((u*x)//h)*inv)%t
        lo=-p+(y+p)%t
        if lo<=p and (x or lo or lo+t<=p):
            return True
    return False


def smaller_threshold(a,b):
    """max of the shortest L-infinity relations for splits of a."""
    ans=0
    for u in range(1,(a+1)//2):
        v=a-u
        lo=0
        hi=min(v//gcd(u,v),isqrt(b//gcd(gcd(u,v),b)))
        assert short_relation(u,v,b,hi)
        while hi-lo>1:
            mid=(lo+hi)//2
            if short_relation(u,v,b,mid):hi=mid
            else:lo=mid
        ans=max(ans,hi)
    return ans


def lower_slope(a,b,u,p,q,sign):
    """Min slope (z-p)/|t| for sign(t)=sign in a split b=u+v.
    None if there are no feasible points on that side.
    Requires p<b/gcd(a,b), q>=a/gcd(a,b).
    """
    v=b-u
    g=gcd(a,b);A=a//g;B=b//g
    h=gcd(g,u);m=g//h;T=m*B
    inv=pow(A,-1,B) if B>1 else 0
    N=a*p+b*q
    ans=None
    for j in range(B):
        r=m*j
        z=(p-sign*(u*r//g)*inv)%B
        upper=(N-a*z)//(u if sign>0 else v)
        first=r if r else T
        if first>upper:continue
        last=first+(upper-first)//T*T
        s=first if z<p else last
        slope=Fraction(z-p,s)
        if ans is None or slope<ans:ans=slope
    return ans


def larger_split_nonvertex(a,b,u,p,q):
    plus=lower_slope(a,b,u,p,q,1)
    minus=lower_slope(a,b,u,p,q,-1)
    return plus is not None and minus is not None and plus+minus<=0


def classify(a,b,p,q):
    assert 1<=a<b and p>=1 and q>=1
    if a==1:return p<b and p+q>=b-1
    if p==1 or b==2*a:return False
    g=gcd(a,b);A=a//g;B=b//g
    if p>=B or q<A or p+q<B-A:return False
    if p<smaller_threshold(a,b):return False
    if g==1:return True
    for u in range(1,(b+1)//2):
        if a in (u,b-u):continue
        if not larger_split_nonvertex(a,b,u,p,q):return False
    if q==1:
        for w in range(1,b//2+1):
            if w==a or b%w:continue
            h=gcd(a,w)
            if p<w//h or b//w<a//h:return False
    return True


def classify_two(b,p,q):
    if b%2:return 2<=p<b and q>=2 and p+q>=b-2
    B=b//2
    return 2<=p<B and ((q>=2 and p+q>=B-1) or (q==1 and b%4==0 and p==B-1))


def hull(points):
    p=sorted(set(points))
    if len(p)<=1:return p
    def cross(a,b,c):
        return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def chain(P):
        C=[]
        for x in P:
            while len(C)>=2 and cross(C[-2],C[-1],x)<=0:C.pop()
            C.append(x)
        return C
    return chain(p)[:-1]+chain(reversed(p))[:-1]


@lru_cache(maxsize=500000)
def vertex_items(items):
    n=sum(a*m for a,m in items)
    if len(items)==1:return True
    if len(items)==2:
        (a,p),(b,q)=items;g=gcd(a,b)
        return p<b//g or q<a//g
    (a,p),(b,q),(c,r)=items
    points=[]
    for x in range(n//a+1):
        for y in range((n-a*x)//b+1):
            if (n-a*x-b*y)%c==0:points.append((x,y))
    return (p,q) in hull(points)


def inverses(items):
    from collections import Counter
    for a,m in items:
        rest=Counter(dict(items));del rest[a]
        if m==1:
            for k in range(2,a+1):
                if a%k==0 and a//k not in rest:
                    p=rest.copy();p[a//k]+=k
                    yield tuple(sorted(p.items()))
        for u in range(1,(a+1)//2):
            v=a-u
            if u not in rest or v not in rest:
                p=rest.copy();p[u]+=m;p[v]+=m
                yield tuple(sorted(p.items()))


def support(items):
    return vertex_items(items) and not any(vertex_items(z) for z in inverses(items))


def main():
    from itertools import product
    tests=0; split_tests=0; relation_tests=0; simple_tests=0; count=0
    for b in range(2,19):
        for a in range(1,b):
            g=gcd(a,b);A=a//g;B=b//g
            R=smaller_threshold(a,b)
            for u in range(1,(a+1)//2):
                v=a-u
                for p in range(0,min(a,b)+1):
                    brute=any((x or y) and (u*x+v*y)%b==0 for x,y in product(range(-p,p+1),repeat=2))
                    assert short_relation(u,v,b,p)==brute
                    relation_tests+=1
            for p in range(1,min(12,b)+1):
                for q in range(1,min(12,b)+1):
                    c=classify(a,b,p,q); s=support(((a,p),(b,q)))
                    assert c==s,(a,b,p,q,c,s)
                    tests+=1;count+=c
                    if a==2:
                        assert c==classify_two(b,p,q);simple_tests+=1
                    if a>=2 and 2<=p<B and q>=A and p+q>=B-A and b!=2*a:
                        for u in range(1,(b+1)//2):
                            v=b-u
                            if a in (u,v):continue
                            z=tuple(sorted(((a,p),(u,q),(v,q))))
                            assert larger_split_nonvertex(a,b,u,p,q)==(not vertex_items(z)),(a,b,u,p,q)
                            split_tests+=1
    print('two-size support classification:',tests,'direct hull comparisons,',count,'supports')
    print('split slope tests:',split_tests,'; modular short relation tests:',relation_tests,'; a=2 closed form tests:',simple_tests,'PASS')


if __name__=='__main__':main()
