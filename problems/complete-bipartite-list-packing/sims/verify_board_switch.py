#!/usr/bin/env python3
"""Exhaustive exact arithmetic regression for fractional-board-switching-agent18.md."""
from collections import defaultdict, Counter
from itertools import product, permutations
from fractions import Fraction as F
from math import prod

def run_switch(rows):
    n=len(rows);d=len(rows[0]);D=d-1
    boards=list(product(*[sorted(set(permutations(row))) for row in rows]))
    Bsd=defaultdict(list)
    for f in product(*[sorted(set(r)) for r in rows]):
        if len(set(f))==n:Bsd[tuple(sorted(f))].append(f)
    def col(X,j): return tuple(r[j] for r in X)
    def amb(f):return len(Bsd.get(tuple(sorted(f)),[]))>1 and len(set(f))==n
    A={X:sum(amb(col(X,j)) for j in range(d)) for X in boards}
    mass={X:F(1) for X in boards}
    ndeal=0
    for X in boards:
        if not A[X]:continue
        for j in range(d):
            f=col(X,j)
            if not amb(f):continue
            opts=Bsd[tuple(sorted(f))];M=len(opts)
            for g in opts:
                if g==f:continue
                diff=[i for i in range(n) if f[i]!=g[i]]
                where=[[k for k in range(d) if X[i][k]==g[i]] for i in diff]
                for ks in product(*where):
                    Y=list(X)
                    for i,k in zip(diff,ks):
                        rr=list(X[i]);rr[j],rr[k]=rr[k],rr[j];Y[i]=tuple(rr)
                    Y=tuple(Y)
                    if X>=Y:continue
                    assert A[Y]>=1
                    choice=None
                    for k in sorted(set(ks)):
                        S={i for i,ki in zip(diff,ks) if ki==k}
                        u=tuple(g[i] if i in S else f[i] for i in range(n))
                        v=tuple(f[i] if i in S else g[i] for i in range(n))
                        if len(set(u))<n and len(set(v))<n:
                            choice=S;break
                    if choice is None:continue
                    U=tuple(Y[i] if i in choice else X[i] for i in range(n))
                    V=tuple(X[i] if i in choice else Y[i] for i in range(n))
                    for l in range(d):
                        if l!=j:
                            assert sorted([col(U,l),col(V,l)])==sorted([col(X,l),col(Y,l)])
                    w=F(1,(M-1)*max(A[X],A[Y])*prod(map(len,where)))
                    rev=prod(rows[i].count(f[i]) for i in diff)
                    assert rev==prod(map(len,where))
                    mass[X]-=w;mass[Y]-=w;mass[U]+=w;mass[V]+=w
                    ndeal+=1
    assert min(mass.values())>=0 and sum(mass.values())==len(boards)
    checked=capcount=0;maxres=maxratio=F(0)
    for j in range(d):
        base=defaultdict(int); new=defaultdict(F); Ef=defaultdict(int);cnt=Counter()
        for X in boards:
            f=col(X,j)
            if len(set(f))==n:
                B=tuple(sorted(f));base[B]+=1;new[B]+=mass[X]
                Ef[f]+=A[X]-1;cnt[f]+=1
        for B,opts in Bsd.items():
            M=len(opts)
            if M==1:
                assert new[B]==base[B]
                continue
            assert new[B]<=base[B]
            denom=cnt[opts[0]]
            assert all(cnt[f]==denom for f in opts)
            def delta(f,g):
                idx={x:i for i,x in enumerate(f)}
                p=[idx[x] for x in g]
                seen=set();r=c=0
                for i in range(n):
                    if i in seen or p[i]==i:continue
                    c+=1;h=i
                    while h not in seen:
                        seen.add(h);r+=1;h=p[h]
                return F(1,D**(r-c))
            bound=sum(F(Ef[f],cnt[f]) for f in opts)+sum(delta(f,g) for f in opts for g in opts if f!=g)/(M-1)
            ratio=new[B]/denom
            assert ratio<=bound
            if bound<=1:assert ratio<=1;capcount+=1
            maxres=max(maxres,bound);maxratio=max(maxratio,ratio);checked+=1
    return len(boards),ndeal,checked,capcount,maxres,maxratio

def main():
    cases=[
        [[0,2,3],[0,1,4],[1,2,5]],
        [[0,2,3,6],[0,1,4,7],[1,2,5,8]],
        [[0,0,2,3],[0,0,1,4],[1,2,5,6]],
        [[0,1,2],[0,1,3],[0,1,4]],
        [[0,1,2,5],[0,1,3,6],[0,2,4,7]],
    ]
    expected=[
        (216,18,3,3,F(1),F(1,2)),
        (13824,768,4,4,F(4,9),F(2,9)),
        (3456,768,4,4,F(2,3),F(4,9)),
        (216,36,9,0,F(2),F(5,3)),
        (13824,4224,20,0,F(7,3),F(37,27)),
    ]
    for rows,answer in zip(cases,expected):
        result=run_switch(rows)
        print(result)
        assert result==answer
    D=47
    E=2*(2*F(1,D**2)+F(1,D**3))
    assert E==F(190,103823) and 2*(F(1,D**2)+E)==F(474,103823)
    print("PASS")

if __name__=="__main__":
    main()
