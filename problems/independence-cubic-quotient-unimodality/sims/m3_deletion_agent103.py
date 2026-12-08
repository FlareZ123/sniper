#!/usr/bin/env python3
"""Exact necessary clique-vector certificate for M=3, alpha=6.
No external dependencies. FFK/Frohmader and vertex-deletion induction are
explained in the accompanying manuscript. All arithmetic is integral.
"""
from bisect import bisect_right
from functools import cache
from itertools import combinations

INF = 10**8
N = 48


def shadow(r, k, cap):
    seen = [set() for _ in range(k)]
    tab = [[0] for _ in range(k)]
    m = 0
    for n in range(k-1, 128):
        faces = sorted(tuple(reversed(s)) for s in combinations(range(n), k-1)
                       if len({x % r for x in (*s, n)}) == k)
        for rev in faces:
            face = tuple(reversed(rev)) + (n,)
            for j in range(1, k):
                seen[j].update(combinations(face, j))
                tab[j].append(len(seen[j]))
            m += 1
            if m == cap:
                return tab
    raise AssertionError("shadow table not completed")


S = {(r,k): shadow(r,k,{2:500,3:6000,4:9000,5:10000,6:5000}[k])
     for r in range(3,7) for k in range(2,r+1)}


def sh(r,k,m,j):
    a=S[r,k][j]
    assert 0 <= m < len(a), (r,k,m,j,len(a))
    return a[m]


def inv(r,k,x,j):
    a=S[r,k][j]
    assert 0 <= x < a[-1], (r,k,x,j,a[-1])
    return bisect_right(a,x)-1


@cache
def turan(r,n,k):
    c=[1]+[0]*k
    for i in range(r):
        p=(n+i)//r
        for j in range(k,0,-1):
            c[j]+=p*c[j-1]
    return c[k]


@cache
def triangles(r,d,l):
    # Sum_{uv in E} (deg u + deg v - d) <= 3*c_3.
    a,w=divmod(2*l,d)
    g=max(0,((d-w)*a*a+w*(a+1)*(a+1)-d*l+2)//3)
    if l==turan(r,d,2):
        return turan(r,d,3)  # Equality in Turan's theorem.
    return g


@cache
def lower(r,k,a,b):
    """Necessary lower bound on c_k given c_{k-2}=a, c_{k-1}=b.
    Graph is K_{r+1}-free, k>=4. INF denotes excluded count pairs.
    """
    if not b:
        return 0
    j=k-2
    if b>inv(r,k-1,a,j):
        return INF
    if b<=inv(k-1,k-1,a,j):
        return 0  # Safe lower bound, NOT graphical feasibility.
    v=max(sh(r,k-1,b,1),2 if k==4 else sh(r,k-2,a,1))
    if k==4:
        while turan(r,v,2)<a:
            v+=1
    ans=INF
    for l in range(1,(k-2)*a//v+1):
        lo=max(0,b-inv(r,k-1,a-l,j))
        hi=min(b,turan(r-1,l,2) if k==4 else inv(r-1,k-2,l,j-1))
        for x in range(hi,lo-1,-1):
            h=triangles(r-1,l,x) if k==4 else lower(r-1,k-1,l,x)
            if h<ans:
                ans=min(ans,h+lower(r,k,a-l,b-x))
    return ans


def main():
    P=inv(6,6,3*N-7,2)
    assert P==729
    assert all(sh(6,6,p,5)>=3*p for p in range(1,86))
    survivors=[]
    for n in range(6,N+1):
        for p in range(86,P+1):
            if sh(6,6,p,2)>3*n-7:
                continue
            for D in range(1,min(3*n-6,3*p-sh(6,6,p,5))+1):
                c=[1,n,3*n-6-D,3*n-8-3*D+p,n-3-3*D+3*p,3*p-D,p]
                if min(c)<0 or any(c[j]<sh(6,k,c[k],j) for k in range(2,7) for j in range(1,k)):
                    continue
                for k in range(4,7):
                    L=lower(6,k,c[k-2],c[k-1])
                    if L>c[k]:
                        survivors.append((n,p,D,k,L,c[k]))
                        break
                else:
                    raise AssertionError(('unexcluded necessary vector',c))
    print('n,p,D,layer,lower,actual:')
    for row in survivors: print(*row)
    assert survivors==[(46,128,1,6,142,128),(47,128,1,6,142,128),
                       (48,127,1,6,140,127),(48,128,1,6,139,128),(48,172,1,5,540,515)]
    print('PASS: no strict-negative M=3 graph of order <=48')


if __name__=='__main__': main()
