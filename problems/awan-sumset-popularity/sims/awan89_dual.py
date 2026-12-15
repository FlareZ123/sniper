"""Exact terminal-pair reduction for R=h/U<5. No numerical LP."""
import math
from functools import lru_cache
from itertools import combinations
from fractions import Fraction as F

@lru_cache(None)
def parents(a,b):
    x=pow(b,-1,a) if a>1 else 1
    y=(x*b-1)//a
    assert x*b-a*y==1 and 0<=x<=a and 0<=y<=b
    return (x,y),(a-x,b-y)
@lru_cache(None)
def path(a,b):
    if not a or not b:return frozenset()
    p,q=parents(a,b)
    return path(*p)|path(*q)|{(a,b)}
def signedpath(p):
    a,b=p;return {(x if a>0 else -x,y) for x,y in path(abs(a),b)}
def signedparents(p):
    a,b=p;return [(x if a>0 else -x,y) for x,y in parents(abs(a),b)]
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def reflect(p):return (-p[0],p[1])

def candidate_pairs(cap=5,small_m=11):
    cand=[]
    for a in range(1,3*cap):
        for b in range(1,2*cap):
            if math.gcd(a,b)>1:continue
            r=min(a%b,b-a%b)
            if b-r>=cap or a-r>=2*cap:continue
            cand.append((a,b))
    assert all(len(path(*p))+2<=small_m for p in cand if p[1]>1)
    seen=set()
    for p in cand:
        for q0 in cand:
            for q in (q0,reflect(q0)):
                if p[1]==q[1]==1:continue
                if p in signedpath(q) or q in signedpath(p):continue
                M=len(signedpath(p)|signedpath(q))+2
                if M<=small_m:continue
                k=min(tuple(sorted((p,q))),tuple(sorted((reflect(p),reflect(q)))))
                if k in seen:continue
                seen.add(k)
                yield M,p,q

def ineqs(p,q,cap=5):
    cs=[((1,0,0,0),0),((-1,0,0,0),-1),((0,1,0,0),0),((0,0,1,0),0),((0,0,0,1),0)]
    dirs=[(1,0),(0,1),(1,1),(-1,1),p,q]
    for a,b in dirs:
        g=(b,-a)
        u,v,up,um,P,Q=map(lambda d:abs(dot(d,g)),dirs)
        cs.append(((P-Q,u-v,v-up,v-um),cap*u-Q))
    return cs

def solve4(rows):
    a=[list(co)+[b] for co,b in rows];den=1
    for k in range(4):
        r=next((r for r in range(k,4) if a[r][k]),None)
        if r is None:return None
        a[r],a[k]=a[k],a[r]
        if k==3:break
        piv=a[k][k]
        for i in range(k+1,4):
            for j in range(k+1,5):
                v=piv*a[i][j]-a[i][k]*a[k][j]
                assert v%den==0
                a[i][j]=v//den
            a[i][k]=0
        den=piv
    z=[F(0)]*4
    for i in reversed(range(4)):
        z[i]=F(a[i][-1]-sum(a[i][j]*z[j] for j in range(i+1,4)),a[i][i])
    return z

def dual(p,q,cap=5):
    cs=ineqs(p,q,cap)
    for rows in combinations(cs,4):
        z=solve4(rows)
        if z is not None and all(dot(co,z)>=b for co,b in cs):return z
    return None

def residuals(cap=5):
    pairs=list(candidate_pairs(cap));left=[]
    for M,p,q in pairs:
        z=dual(p,q,cap)
        if z is None:left.append((M,p,q))
    print('cap',cap,'pairs',len(pairs),'certified',len(pairs)-len(left),'residuals',left,flush=True)
    return left

if __name__=='__main__':
 import sys
 cap=int(sys.argv[1]) if len(sys.argv)>1 else 5
 residuals(cap)
