#!/usr/bin/env python3
"""Exact diagnostics for private-support and signed cross-basis bounds."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import comb, isqrt
from random import Random
from check_mstd_stability144 import rank
from check_affine_half144 import add, sub, neg, canon


def basis(rows):
    out=[]
    for r in rows:
        if rank(out+[r])>len(out): out.append(r)
    return out


def check_private(A):
    A=set(A); dim=len(next(iter(A))); zero=(0,)*dim
    E=sorted(x for x in A if neg(x) not in A)
    V=sorted({canon(x) for x in A if x!=zero and neg(x) in A})
    s=len(V); e=len(E); X=V+E; d=rank(X); t=rank(E)
    rows=set(); signed=list(product(range(s+e),[-1,1]))
    for n in range(1,5):
        for occ in combinations_with_replacement(signed,n):
            r=[0]*(s+e)
            for i,sgn in occ: r[i]+=sgn
            if not any(r[s:]): continue
            if all(sum(r[i]*X[i][j] for i in range(s+e))==0 for j in range(dim)):
                rows.add(tuple(r))
    H={(i,j) for r in rows for i in range(s) for j in range(e) if r[i] and r[s+j]}
    bad=[sub(v,E[j]) for i in range(s) for j in range(e) if (i,j) not in H for v in (V[i],neg(V[i]))]
    sums={add(x,y) for x,y in product(A,repeat=2)}; diffs={sub(x,y) for x,y in product(A,repeat=2)}
    assert len(bad)==2*(s*e-len(H))==len(set(bad))
    assert set(bad)<=diffs-sums
    pp=sorted({r[:s] for r in rows if any(r[:s])})
    B=basis(pp); h=len(B); assert h+d<=s+t
    count=Counter(i for r in B for i,a in enumerate(r) if a)
    r0=s-len(count); priv=sum(n==1 for n in count.values()); q3=0
    for r in B:
        private=[i for i,a in enumerate(r) if a and count[i]==1]
        if len(private)==3:
            q3+=1
            for i in private: assert sum((i,j) in H for j in range(e))<=1
    assert 2*(s-r0)-priv<=3*h and priv<=2*h+q3
    assert e*r0+3*max(0,e-1)*q3<=s*e-len(H)
    if len(sums)>len(diffs) and e>=2:
        assert 4*(s*e-len(H))<e*(e+1)
        assert 10*t>10*d-6*s-(e+1)
    # Reach every E count between the two extremes by basis exchange.
    maxE=basis(E+V); minE=basis(V+E); B=maxE[:]
    assert sum(x in E for x in maxE)==t
    for q in range(t,sum(x in E for x in minE),-1):
        assert sum(x in E for x in B)==q
        pair=[x for x in B if x in V]
        new=next(x for x in V if rank(pair+[x])>len(pair))
        rem=next(x for x in B if x in E and rank([v for v in B if v!=x]+[new])==d)
        B=[x for x in B if x!=rem]+[new]
    assert sum(x in E for x in B)==d-rank(V)


def check_graph(a,b,W):
    # Coordinates are doubled: signed units are +/-2, halves +/-1.
    d=a+b; Z=(0,)*d
    U=[tuple(2*(i==j) for j in range(d)) for i in range(d)]
    C={add(x,y) for v in U[:a] for w in U[a:] for x in (v,neg(v)) for y in (w,neg(w))}
    W=sorted({canon(x) for x in W if x!=Z and canon(x) not in {canon(u) for u in U}})
    n=len(W); adj=[set() for _ in W]; exc=set(); sim=0; represented=set()
    groups=[defaultdict(set),defaultdict(set)]
    for i,x in enumerate(W):
        for block,offset in ((x[:a],0),(x[a:],1)):
            if sum(abs(z) for z in block)==1:
                key=next(j for j,z in enumerate(block) if z)
                other=x[a:] if offset==0 else x[:a]
                y=other if block[key]==1 else neg(other)
                groups[offset][key].add(y)
    for i,j in combinations(range(n),2):
        x,y=W[i],W[j]; vals=[v for v in (add(x,y),sub(x,y)) if v in C]
        if not vals: continue
        adj[i].add(j);adj[j].add(i); represented.update(canon(v) for v in vals)
        if len(vals)==2: sim+=1
        else:
            other=sub(x,y) if add(x,y) in C else add(x,y)
            if not any(other[:a]) or not any(other[a:]): exc.add((i,j))
    g=sum(map(len,adj))//2
    assert sim<=4*n
    bound=0
    for gg in groups:
        for H in gg.values():
            H=list(H); aa=[set() for _ in H]
            for i,j in combinations(range(len(H)),2):
                if sum(abs(x) for x in add(H[i],H[j]))==2 and max(map(abs,add(H[i],H[j])),default=0)==2:
                    aa[i].add(j); aa[j].add(i)
            assert all(len(aa[i]&aa[j])<=2 for i,j in combinations(range(len(H)),2))
            ne=sum(map(len,aa))//2; nn=len(H)
            assert 4*ne*ne<=2*ne*nn+2*nn*nn*(nn-1)
            bound+=ne
    assert len(exc)<=bound
    for i,j in exc: adj[i].remove(j); adj[j].remove(i)
    for i,j in combinations(range(n),2):
        if j in adj[i]: assert len(adj[i]&adj[j])<=4
    assert 4*(g-len(exc))<=n*(n+4)
    assert len(represented)<=g+sim
    # Entire signed cross-target supply, including a zero summand.
    M={v for x in W for v in (x,neg(x))}; B={v for x in U for v in (x,neg(x))}|{Z}
    one={canon(add(x,y)) for x in M for y in B if add(x,y) in C}
    assert len(one)<=24*n
    twice={canon(add(x,x)) for x in M if add(x,x) in C}
    assert len(twice)<=n
    return g,len(exc),sim


def main():
    rng=Random(1441845); p=g=0; totals=[0,0,0]
    for _ in range(120):
        dim=rng.randrange(1,4); A=set()
        for j in range(rng.randrange(1,5)):
            x=tuple(rng.randrange(-2,3) for _ in range(dim)); A.update([x,neg(x)])
        for j in range(rng.randrange(1,5)):
            A.add(tuple(rng.randrange(-3,4) for _ in range(dim)))
        check_private(A); p+=1
    check_private({(x-7,) for x in [0,2,3,4,7,11,12,14]});p+=1
    # Exhaustive small graph and signed unit/half-unit constructions.
    for a,b in [(1,1),(1,2),(2,2),(3,3)]:
        if a+b<=4:
            W=list(product(range(-2,3),repeat=a+b))
            if a+b<=3:
                t=check_graph(a,b,W); totals=[x+y for x,y in zip(totals,t)];g+=1
        for _ in range(300):
            W=[tuple(rng.randrange(-2,3) for _ in range(a+b)) for j in range(rng.randrange(1,30))]
            if rng.randrange(2):
                i=rng.randrange(a)
                W += [tuple(int(h==i) for h in range(a))+tuple(rng.randrange(-2,3) for _ in range(b)) for j in range(12)]
            if rng.randrange(2):
                j=rng.randrange(b)
                W += [tuple(rng.randrange(-2,3) for _ in range(a))+tuple(int(h==j) for h in range(b)) for i in range(12)]
            t=check_graph(a,b,W); totals=[x+y for x,y in zip(totals,t)];g+=1
    c=F(777,2000); x=F(3263,10000); alpha=1-c
    assert 4*alpha*alpha< F(3,2)
    assert 21-48*alpha*alpha > (F(7,2)*(1-x)-alpha)**2
    for u in (F(0),x):
        L=c-F(3,10)+u/5
        assert L*(c-L)-(F(1,2)+u/2-c)**2/8-u*u/4>0
    assert c-F(3,10)+x/5<c/2
    assert (1-x)/2>F(1,4)
    print(f'PASS {p} projected mixed-rank cases, {g} signed graphs, edges/exceptional/simultaneous={totals}, exact endpoint margins')

if __name__=='__main__': main()
