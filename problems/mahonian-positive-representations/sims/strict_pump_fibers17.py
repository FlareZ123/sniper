#!/usr/bin/env python3
"""Exact diagnostics for strict MAK pumping costs and Newton coefficient fibers."""
from itertools import combinations
from math import comb
from random import Random

RNG = Random(17071226)

def std(values):
    rank = {x:i for i,x in enumerate(sorted(values))}
    return tuple(rank[x] for x in values)

def Q(w):
    return sum(sum(y<a for y in w[i+2:])+sum(y<b for y in w[:i])
               for i,(a,b) in enumerate(zip(w,w[1:])) if a>b)

def local(w, tables):
    a,b=w[0],w[-1]
    h=0
    for j in range(1,len(w)-1):
        h += tables[0][std((a,w[j],b))]
    for j in range(1,len(w)-2):
        h += tables[1][std((a,w[j],w[j+1],b))]
    for j in range(len(w)-2):
        h += tables[2][std(w[j:j+3])]
    return h

def make_word(runs, counts):
    nr=sum(map(len,runs))
    words=[[(x,0) for x in run] for run in runs]
    for I in range(nr+1):
        labels=[r for (J,r),c in counts.items() if I==J for _ in range(c)]
        RNG.shuffle(labels)
        for j,r in enumerate(labels,1):
            words[r].append((I-1,j))
    return std(tuple(x for run in words for x in sorted(run)))

def test_pumps():
    from itertools import permutations
    tables=[{p:RNG.randrange(-5,6) for p in permutations(range(k))} for k in (3,4,3)]
    checks=trials=0
    for _ in range(1000):
        K=RNG.randrange(4,7); R=RNG.randrange(2,7)
        marks=list(range(2*K*R)); RNG.shuffle(marks)
        runs=[sorted(marks[i:i+2*K]) for i in range(0,len(marks),2*K)]
        if any(a[-1]<b[0] for a,b in zip(runs,runs[1:])): continue
        eligible={I:[r for r,z in enumerate(runs) if z[K-1]<I<=z[K]]
                  for I in range(len(marks)+1)}
        counts={(I,r):RNG.randrange(K,K+3) if RNG.random()<0.15 else 0
                for I,ls in eligible.items() for r in ls}
        trials+=1
        for I,rs in eligible.items():
            if len(rs)<2: continue
            for r,s in combinations(rs,2):
                cc=dict(counts); cc[I,r]=K; cc[I,s]=K
                w=make_word(runs,cc); base=Q(w)+local(w,tables)
                w2=make_word(runs,cc); assert Q(w2)+local(w2,tables)==base
                cr=dict(cc); cr[I,r]+=1
                cs=dict(cc); cs[I,s]+=1
                wr=make_word(runs,cr); ws=make_word(runs,cs)
                lr=Q(wr)+local(wr,tables)-base
                ls=Q(ws)+local(ws,tables)-base
                # marks >= I are above the open interval; marks < I below.
                expected=sum(a[-1]>=I and b[0]<I
                             for a,b in zip(runs[r:s],runs[r+1:s+1]))
                assert ls-lr==expected>=1,(runs,I,r,s,lr,ls,expected)
                def homogeneous(m):
                    zz=[(a,0) for a in runs[0][:K]]+[(I-1,j) for j in range(1,m+1)]+[(a,0) for a in runs[-1][-K:]]
                    v=std(zz); return Q(v)+local(v,tables)
                threshold=homogeneous(K+1)-homogeneous(K)
                assert homogeneous(K+2)-homogeneous(K+1)==threshold
                assert lr>=threshold and ls>=threshold
                checks+=1
    return trials,checks

def conv(a,b,n):
    return [sum(a[i]*b[s-i] for i in range(s+1)) for s in range(n+1)]

def differences(a):
    out=[]
    while a:
        out.append(a[0]); a=[y-x for x,y in zip(a,a[1:])]
    return out

def test_newton():
    cases=0
    for _ in range(1000):
        t=RNG.randrange(1,7); K=RNG.randrange(1,6)
        bs=[RNG.randrange(0,7) for _ in range(t)]
        D=t+sum(bs); N=D+5
        f=[1]+[0]*N
        for b in bs: f=conv(f,[comb(K+b+s,b) for s in range(N+1)],N)
        ds=differences(f)
        assert all(x>0 for x in ds[:D]) and all(x==0 for x in ds[D:])
        shift=RNG.randrange(0,8)
        f=[1]+[0]*(N+shift)
        for b in bs: f=conv(f,[comb(K+b+s,b) for s in range(N+shift+1)],N+shift)
        ds=differences(f[shift:])
        assert all(x>0 for x in ds[:D]) and all(x==0 for x in ds[D:])
        cases+=1
    return cases

if __name__=='__main__':
    print('strict pump:',test_pumps())
    print('Newton positivity:',test_newton())
    print('PASS')
