#!/usr/bin/env python3
"""Independent exact two-center C5 certificate. Python standard library only.

Enumerates every labelled pair of neighborhoods, not symmetry orbits. Computes
rank polynomials by restricted-growth set partitions and certifies the Rayleigh
difference on a half-line by exact rational Sturm counting of odd roots.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache


def trim(p):
    p = tuple(p)
    while p and not p[-1]:
        p = p[:-1]
    return p


def add(p, q):
    return trim(tuple((p[i] if i < len(p) else 0) +
                      (q[i] if i < len(q) else 0)
                      for i in range(max(len(p), len(q)))))


def scale(p, c):
    return trim(tuple(c*x for x in p))


def mul(p, q):
    if not p or not q:
        return ()
    r = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i+j] += a*b
    return trim(r)


def deriv(p):
    return trim(tuple(i*p[i] for i in range(1,len(p))))


def val(p, x):
    s = 0
    for a in reversed(p):
        s = s*x + a
    return s


def divmodp(p, q):
    assert q
    r = list(map(F,p)); q = tuple(map(F,q))
    out = [F(0)]*max(0,len(r)-len(q)+1)
    while len(r) >= len(q):
        j = len(r)-len(q); c = r[-1]/q[-1]; out[j]=c
        for i,a in enumerate(q):
            r[i+j] -= c*a
        r=list(trim(r))
    return trim(out),tuple(r)


def exactdiv(p,q):
    a,b=divmodp(p,q); assert not b
    return a


def monic(p):
    return scale(p, F(1)/p[-1]) if p else ()


def gcd(p,q):
    while q:
        p,q=q,divmodp(p,q)[1]
    return monic(p)


def oddpart(p):
    # Yun square-free decomposition, retaining factors of odd multiplicity.
    p=monic(p); c=gcd(p,deriv(p)); w=exactdiv(p,c); out=(F(1),); i=1
    while len(w)>1:
        y=gcd(w,c); z=exactdiv(w,y)
        if i%2: out=mul(out,z)
        w=y; c=exactdiv(c,y); i+=1
    assert len(c)==1
    assert len(gcd(out,deriv(out)))==1
    return out


def changes(seq):
    s=[(x>0)-(x<0) for x in seq if x]
    return sum(a!=b for a,b in zip(s,s[1:]))


def roots_above_squarefree(p,L):
    if len(p)<=1:return 0
    if val(p,L)==0:
        p=exactdiv(p,(-L,F(1)))
    if len(p)<=1:return 0
    seq=[p,deriv(p)]
    while True:
        r=scale(divmodp(seq[-2],seq[-1])[1],-1)
        if not r:break
        seq.append(r)
    assert len(seq[-1])==1
    return changes([val(p,L) for p in seq])-changes([p[-1] for p in seq])


@lru_cache(None)
def nonnegative_halfline(p,L):
    if not p:return True
    if p[-1]<=0:return False
    return roots_above_squarefree(oddpart(p),L)==0


# Encode all set partitions as required edges and their clique-partition ranks.
def partition_requirements(n):
    edges={e:i for i,e in enumerate(combinations(range(n),2))}
    out=[]
    def go(v,blocks):
        if v==n:
            required=sum(1<<edges[e] for B in blocks for e in combinations(B,2))
            out.append((required,n-len(blocks)));return
        for B in blocks:
            B.append(v);go(v+1,blocks);B.pop()
        blocks.append([v]);go(v+1,blocks);blocks.pop()
    go(0,[])
    return edges,out


def edge_mask(edges,adj):
    return sum(1<<edges[tuple(sorted(e))] for e in adj)


def mp(n,rank,adj,part):
    edges,req=part; mask=edge_mask(edges,adj)
    c=[0]*(rank+1)
    for reqmask,r in req:
        if reqmask&mask==reqmask:
            assert r<=rank
            c[rank-r]+=(-1)**r
    return trim(c)


def main():
    C=[tuple(sorted((i,(i+1)%5))) for i in range(5)]
    q=(5,-5,1)
    part6=partition_requirements(6); part7=partition_requirements(7)
    assert len(part6[1])==203 and len(part7[1])==877
    P=[]; nb=[]
    for m in range(32):
        N=[i for i in range(5) if m>>i&1];nb.append(N)
        e=sum(i in N and j in N for i,j in C);d=len(N)
        p=mp(6,3,C+[(i,5) for i in N],part6)
        assert p==add(mul((0,1),q),add(scale((1,-3,1),-d),scale((-2,1),e)))
        if d:
            L=F(1,8) if d==1 else F(1,5)
            assert val(p,L)<0 and val(q,L)>0
        P.append(p)
    total=0; differences=set(); tests=set(); zero=0
    for m in range(32):
        for n in range(32):
            for d in (0,1):
                adj=C+[(i,5) for i in nb[m]]+[(i,6) for i in nb[n]]+([(5,6)] if d else [])
                p=mp(7,4,adj,part7)
                D=add(mul(P[m],P[n]),scale(mul(p,q),-1))
                differences.add(D);total+=1;zero+=not D
                if not m or not n:
                    assert D==scale(mul((0,1),mul(q,q)),d)
                else:
                    L=F(1,8) if max(len(nb[m]),len(nb[n]))==1 else F(1,5)
                    assert nonnegative_halfline(D,L),(m,n,d,D,L)
                    tests.add((D,L))
    print('labelled cores',total,'distinct Rayleigh differences',len(differences),
          'zero cases',zero,'distinct halfline tests',len(tests))
    print('All exact odd-root Sturm counts are zero.')


if __name__=='__main__':main()
