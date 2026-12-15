"""Exact rank-two collision flats, primitive gap-cone triangulation (m<=6)."""
from itertools import combinations
from fractions import Fraction as F
from math import gcd, factorial
from collections import Counter, defaultdict


def det(a):
    n=len(a)
    if n==0: return 1
    if n==1: return a[0][0]
    return sum((-1)**j*a[0][j]*det([r[:j]+r[j+1:] for r in a[1:]]) for j in range(n))


def rows(m):
    ans=[]
    for k in (3,4):
        for ix in combinations(range(m),k):
            c=[0]*m
            for i,v in zip(ix,(1,-2,1) if k==3 else (1,-1,-1,1)): c[i]=v
            ans.append((frozenset(ix),tuple(sum(c[j:]) for j in range(1,m))))
    return ans


def rref2(a,b):
    A=[list(map(F,a)),list(map(F,b))]; piv=[]
    for j in range(len(a)):
        k=len(piv)
        z=next((i for i in range(k,2) if A[i][j]),None)
        if z is None: continue
        A[k],A[z]=A[z],A[k]; v=A[k][j]; A[k]=[x/v for x in A[k]]
        for i in range(2):
            if i==k: continue
            v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[k])]
        piv.append(j)
        if len(piv)==2: break
    assert len(piv)==2
    return tuple(map(tuple,A)),tuple(piv)


def loss(m,A,piv):
    classes=set()
    for i,j in combinations(range(m),2):
        v=[F(i<=k<j) for k in range(m-1)]
        for row,p in zip(A,piv):
            z=v[p]; v=[x-z*y for x,y in zip(v,row)]
        classes.add(tuple(v))
    return m*(m-1)//2-len(classes)


def rays(a,b):
    n=len(a); R=set()
    for k in range(1,4):
        for J in combinations(range(n),k):
            u=[a[j] for j in J];v=[b[j] for j in J]
            if k==1:
                if u[0] or v[0]: continue
                z=[1]
            elif k==2:
                w=u if any(u) else v
                if not any(w): continue
                z=[w[1],-w[0]]
            else:
                z=[u[1]*v[2]-u[2]*v[1],u[2]*v[0]-u[0]*v[2],u[0]*v[1]-u[1]*v[0]]
            if sum(x*y for x,y in zip(u,z)) or sum(x*y for x,y in zip(v,z)):continue
            if all(x<0 for x in z): z=[-x for x in z]
            if not all(x>0 for x in z): continue
            g=gcd(*z);w=[0]*n
            for j,x in zip(J,z):w[j]=x//g
            R.add(tuple(w))
    return sorted(R)


def cross(o,a,b):return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])


def triangulate(R,d):
    if d<=2:
        assert len(R)==d,(R,d)
        return [R]
    assert d==3 and len(R)>=3
    P=[tuple(F(x,sum(r)) for x in r) for r in R]
    for i,j in combinations(range(len(R[0])),2):
        Q=[(p[i],p[j],k) for k,p in enumerate(P)]
        if any(cross(Q[0],Q[1],x) for x in Q[2:]):break
    else: raise AssertionError('no independent plane')
    Q.sort();assert len({q[:2] for q in Q})==len(Q)
    lo=[];hi=[]
    for q in Q:
        while len(lo)>=2 and cross(lo[-2],lo[-1],q)<=0:lo.pop()
        lo.append(q)
    for q in reversed(Q):
        while len(hi)>=2 and cross(hi[-2],hi[-1],q)<=0:hi.pop()
        hi.append(q)
    h=lo[:-1]+hi[:-1];assert len(h)==len(R),(R,h)
    return [[R[h[0][2]],R[h[i][2]],R[h[i+1][2]]] for i in range(1,len(h)-1)]


def coefficient(a,b):
    R=rays(a,b);n=len(a);d=n-2
    if not R or any(all(r[j]==0 for r in R) for j in range(n)):return F(0)
    ans=F(0)
    for rr in triangulate(R,d):
        g=gcd(*(det([[r[j] for j in J] for r in rr]) for J in combinations(range(n),d)))
        assert g>0
        den=factorial(d+1)
        for r in rr:den*=sum(r)
        ans+=F(g,den)
    return ans


def census(m):
    seen={};cnt=Counter();acc=defaultdict(F)
    for (U,a),(V,b) in combinations(rows(m),2):
        if len(U|V)!=m:continue
        A,piv=rref2(a,b)
        if A in seen:continue
        seen[A]=(a,b)
        c=coefficient(a,b)
        if not c:continue
        L=loss(m,A,piv)
        cnt[L]+=1;acc[L]+=c
    return len(seen),dict(sorted(cnt.items())),dict(sorted(acc.items()))

if __name__ == "__main__":
    expected = {
        4: (6, {2: 2, 3: 1}, {2: F(1,4), 3: F(1,6)}),
        5: (43, {2: 11, 3: 12, 4: 6}, {2: F(1,4), 3: F(23,72), 4: F(1,4)}),
        6: (103, {2: 9, 3: 54, 4: 18, 5: 5, 6: 1},
            {2: F(1,32), 3: F(49,192), 4: F(5,48), 5: F(1,24), 6: F(1,96)}),
    }
    for m in range(4,7):
        observed = census(m)
        print(m, observed)
        assert observed == expected[m]
    # Exact elementary coefficient bound at x=500; all summands decrease.
    x=500
    assert F(1,48*x)+F(595,x*x)+F(105,x**3)+F(10,x**4) < F(1,288)
    print("rank-two coefficients and census-free bound passed")
