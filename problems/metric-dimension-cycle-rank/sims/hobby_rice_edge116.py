"""Deterministic stress checks for Agent 116's conditional rounding/metric lemmas.
These are not a substitute for the universal proof or Borsuk--Ulam.
"""
import collections, itertools, random
from fractions import Fraction

def distances(n,E):
    A=[[] for _ in range(n)]
    for x,y in E:
        A[x].append(y); A[y].append(x)
    D=[]
    for s in range(n):
        d=[n]*n; d[s]=0; q=collections.deque([s])
        while q:
            x=q.popleft()
            for y in A[x]:
                if d[y]==n:
                    d[y]=d[x]+1; q.append(y)
        D.append(d)
    return D

def markers(paths,h):
    S=[]; flats=turns=0
    for p in paths:
        ds=[h[y]-h[x] for x,y in zip(p,p[1:])]
        assert all(abs(d)<=1 for d in ds)
        cuts=set()
        for i,d in enumerate(ds):
            if not d:
                flats+=1; cuts.add(i)
            elif i and ds[i-1] and d!=ds[i-1]:
                turns+=1; cuts.add(i)
        a=0
        for i in sorted(cuts|{len(p)-1}):
            S.append(p[a] if h[p[a]]<=h[p[i]] else p[i]); a=i+1
    assert len(S)==len(paths)+flats+turns
    return S,flats+turns

def check(paths,h,E):
    n=len(h);D=distances(n,E)
    if n in D[0]:return False
    S,cuts=markers(paths,h)
    assert len(S)==len(set(S))
    V=[tuple(D[s][x] for s in S) for x in range(n)]
    A=[tuple(min(D[s][x],D[s][y]) for s in S) for x,y in E]
    assert len(set(V))==n,(paths,h,E,S,V)
    assert len(set(A))==len(E),(paths,h,E,S,A)
    return True

def test_random(N):
    R=random.Random(116); tested=0
    for _ in range(N):
        k=R.randrange(1,6); sizes=[R.randrange(1,10) for _ in range(k)]
        P=[]; h=[]; F=[]; ids=[]; n=0
        for i,l in enumerate(sizes):
            p=list(range(n,n+l));P.append(p);n+=l;ids += [i]*l
            hh=[R.randrange(-2,3)]
            for _ in range(l-1):hh.append(hh[-1]+R.choice([-1,0,1]))
            h+=hh;F+=list(zip(p,p[1:]))
        E=F+[(i,j) for i in range(n) for j in range(i+1,n)
             if ids[i]!=ids[j] and h[i]==h[j] and R.random()<0.45]
        tested+=check(P,h,E)
    return tested

def test_rounding(N):
    R=random.Random(117)
    for _ in range(N):
        sizes=[R.randrange(1,12) for _ in range(R.randrange(1,7))]
        # exact sign words on 1/5 edge subintervals; interval sign changes
        # between separate paths are counted globally, as in Hobby--Rice.
        ss=[R.choice([-1,1]) for _ in range(5*sum(s-1 for s in sizes))]
        changes=sum(a!=b for a,b in zip(ss,ss[1:])); offset=0;n=0;h=[];paths=[]
        for l in sizes:
            p=list(range(n,n+l));n+=l;paths.append(p)
            hh=[Fraction(R.randrange(-15,16),5)]
            for i in range(l-1):
                hh.append(hh[-1]+Fraction(sum(ss[offset:offset+5]),5));offset+=5
            h+=[x.__floor__() for x in hh]
        _,cuts=markers(paths,h)
        assert cuts<=changes,(sizes,ss,h,cuts,changes)
    return N

if __name__=='__main__':
    print('connected random induced-path instances:',test_random(50000),flush=True)
    print('exact rational rounding instances:',test_rounding(50000),flush=True)
