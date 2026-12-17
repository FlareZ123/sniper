#!/usr/bin/env python3
"""Finite exact diagnostics for shared-exception rank-ready certificates."""
from fractions import Fraction as F
from itertools import product
from random import Random

def xor_all(xs):
    a=0
    for x in xs: a^=x
    return a

def affine_restore(rng):
    cells=assignments=0
    for n in range(1,11):
        for _ in range(100):
            h=rng.randrange(0,n+2)
            g=rng.choice([2,4,6])
            # Each local alternative is a genuine finite subset of a disjoint pool.
            # Its labels carry arbitrary realized incoming profiles to h anchors.
            pool=[]; choices=[]
            for j in range(n):
                b=rng.randrange(4)
                size=b+g+rng.randrange(1,4)
                p=[rng.randrange(1<<h) for _ in range(size)]
                a0=rng.sample(range(size),b)
                a1=rng.sample(range(size),b+g)
                pool.append(p); choices.append([a0,a1])
            base=rng.randrange(1<<h)
            target=rng.randrange(1<<h)
            synd=[[xor_all(p[k] for k in a) for a in ab] for p,ab in zip(pool,choices)]
            rhs=target^base^xor_all(s[0] for s in synd)
            cols=[s[0]^s[1] for s in synd]
            span={0}
            for c in cols: span|={x^c for x in span}
            rank=len(span).bit_length()-1
            counts={}
            for X in product([0,1],repeat=n):
                literal=base
                count=0
                for p,ab,j in zip(pool,choices,X):
                    literal^=xor_all(p[k] for k in ab[j])
                    count+=len(ab[j])
                algebra=xor_all(c for c,j in zip(cols,X) if j)
                assert (literal==target)==(algebra==rhs)
                assert count==sum(len(ab[0]) for ab in choices)+g*sum(X)
                if literal==target: counts[count]=counts.get(count,0)+1
                assignments+=1
            assert sum(counts.values())==((1<<(n-rank)) if rhs in span else 0)
            d=n-2*rank
            if counts and d>0:
                assert max(counts.values())**2*d<=4*sum(counts.values())**2
            cells+=1
    return cells,assignments

def trim_support(rng):
    checks=0
    for _ in range(2000):
        n=rng.randrange(2,31)
        weights=[F(rng.randrange(1,20),100) for _ in range(n)]
        rows=[[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i):
                rows[i][j]=rows[j][i]=rng.randrange(2)
        degree=[sum(w*b for w,b in zip(weights,row)) for row in rows]
        edit=sum(w*d for w,d in zip(weights,degree))
        bad={i for i,d in enumerate(degree) if d>1}
        loss=sum(weights[i] for i in bad)
        assert loss<=edit
        keep=[i for i in range(n) if i not in bad]
        assert all(sum(weights[j]*rows[i][j] for j in keep)<=1 for i in keep)
        # Random disjoint marks: eligible retained coverage at delta/2 loses at most 2*loss.
        marks=[[] for _ in range(rng.randrange(1,8))]
        for i in range(n): marks[rng.randrange(len(marks))].append(i)
        old=[sum(weights[i] for i in M) for M in marks]
        new=[sum(weights[i] for i in M if i not in bad) for M in marks]
        delta=F(rng.randrange(1,20),10)
        before=sum(x for x in old if x>=delta)
        after=sum(y for x,y in zip(old,new) if x>=delta and y>=delta/2)
        assert after>=before-2*loss
        checks+=1
    return checks

def monotone_refinement(rng):
    checks=0
    for _ in range(3000):
        n=rng.randrange(1,25); m=rng.randrange(1,25)
        cut=sorted(rng.randrange(m+1) for i in range(n))
        a=[rng.randrange(2) for _ in range(n)]
        b=[rng.randrange(2) for _ in range(m)]
        for c,d in product([0,1],repeat=2):
            I=[i for i in range(n) if a[i]==c]
            J=[j for j in range(m) if b[j]==d]
            new=[sum(j<cut[i] for j in J) for i in I]
            assert new==sorted(new)
            for ii,i in enumerate(I):
                for jj,j in enumerate(J):
                    assert (jj<new[ii])==(j<cut[i])
            checks+=1
    # Degree/incidence: split each mark into two ordered target types.
    for _ in range(1000):
        n=rng.randrange(1,31)
        w=[F(rng.randrange(1,20),10) for _ in range(n)]
        edges={(i,j) for i in range(n) for j in range(i) if rng.randrange(3)==0}
        deg=[sum(i in e for e in edges) for i in range(n)]
        full=[sum(w[j if i==k else k] for j,k in edges if i in (j,k)) for i in range(n)]
        # Recompute explicitly to avoid relying on the algebraic formula.
        sub=[]
        for i,x in enumerate(w):
            z=x*F(rng.randrange(11),10)
            sub.extend((i,t,y) for t,y in enumerate([z,x-z]) if y)
        E2={(i,j) for i in range(len(sub)) for j in range(i)
            if sub[i][0]==sub[j][0] or (max(sub[i][0],sub[j][0]),min(sub[i][0],sub[j][0])) in edges}
        D2=[sum(i in e for e in E2) for i in range(len(sub))]
        rate2=[sum(sub[j if i==k else k][2] for j,k in E2 if i in (j,k)) for i in range(len(sub))]
        assert max(rate2,default=0)<=max(full,default=0)+max(w)
        assert sum(x*d for (_,_,x),d in zip(sub,D2))<=2*sum(x*d for x,d in zip(w,deg))+sum(w)
        checks+=1
    return checks

def selective_boost(rng):
    checks=0
    for n in range(1,11):
        for _ in range(50):
            bad={i for i in range(n) if rng.randrange(4)==0}
            g=[rng.choice([F(1,2),F(4,3),F(5,2)]) for i in range(n)]
            lhs=F(0)
            for flags in product([0,1],repeat=n):
                if any(flags[i] for i in bad): continue
                z=F(1,2**n)
                for i,f in enumerate(flags):
                    if f: z*=g[i]
                lhs+=z
            rhs=F(1,2**len(bad))
            for i in range(n):
                if i not in bad: rhs*=(1+g[i])/2
            assert lhs==rhs
            checks+=1
    return checks

if __name__=="__main__":
    rng=Random(13140)
    print("affine-restoration cells and literal assignments:",affine_restore(rng))
    print("support trimming cases:",trim_support(rng))
    print("monotone/weighted-degree refinements:",monotone_refinement(rng))
    print("selective boosting product identities:",selective_boost(rng))
    print("PASS")
