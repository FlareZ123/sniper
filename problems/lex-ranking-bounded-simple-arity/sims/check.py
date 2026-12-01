#!/usr/bin/env python3
from collections import Counter
from itertools import combinations,permutations
from math import prod
from random import Random
from rank import S3,subpatterns,simple,restricted_permanent,prefix_count,prefix_321,rank,unrank
rng=Random(2812026);patterns=sorted(S3);checked=rchecked=0
for n in range(6):
    perms=list(permutations(range(1,n+1)));profiles={p:subpatterns(p,3) for p in perms}
    pref={p[:i] for p in perms for i in range(n+1)}
    for bits in range(64):
        F=frozenset(p for j,p in enumerate(patterns) if bits>>j&1)
        ok=[p for p in perms if not(F&profiles[p])]
        expected=Counter(p[:i] for p in ok for i in range(n+1))
        for p in pref:
            assert prefix_count(n,p,F)==expected[p],(n,F,p,expected[p]);checked+=1
        if n<=4:
            for i,p in enumerate(ok):
                assert rank(p,F)==i and unrank(n,i,F)==p;rchecked+=1
    print('all 64 bases n=',n,'prefix tests=',checked,'rank tests=',rchecked,flush=True)
for n in range(6,9):
    perms=list(permutations(range(1,n+1)))
    av=[p for p in perms if all(not(p[i]>p[j]>p[k]) for i,j,k in combinations(range(n),3))]
    expected=Counter(p[:i] for p in av for i in range(n+1))
    for _ in range(100):
        p=rng.choice(perms)[:rng.randrange(n+1)]
        assert prefix_321(n,p)==expected[p];checked+=1
    for _ in range(30):
        k=rng.randrange(len(av));p=av[k]
        assert rank(p,{(3,2,1)})==k and unrank(n,k,{(3,2,1)})==p;rchecked+=1
print('prefix total',checked,'rank/unrank total',rchecked,flush=True)
weighted=0
for n in range(1,8):
    perms=list(permutations(range(1,n+1)));profiles={p:subpatterns(p,n) for p in perms}
    s2=[p for p in perms if (2,4,1,3) not in profiles[p] and (3,1,4,2) not in profiles[p]]
    s4=[p for p in perms if not any(len(q)>4 and simple(q) for q in profiles[p])]
    for s,cl in ((2,s2),(4,s4)):
        for F in ((),((2,1,3),),((2,4,1,3),),((1,3,2,4),(3,2,1))):
            ok=[p for p in cl if not(set(F)&profiles[p])]
            for _ in range(4):
                A=[[rng.randrange(-2,4) for j in range(n)] for i in range(n)]
                assert restricted_permanent(A,F,s)==sum(prod(A[i][v-1] for i,v in enumerate(p)) for p in ok),(n,s,F)
                weighted+=1
    print('weighted tests through n=',n,':',weighted,flush=True)
print('PASS')
from rank import restricted_eval,restricted_lex_rank,restricted_unrank
margtests=directrank=0
for n in range(1,7):
    perms=list(permutations(range(1,n+1)));profiles={p:subpatterns(p,n) for p in perms}
    for s in (2,4):
        F=((1,3,2,4),)
        ok=[p for p in perms if not(set(F)&profiles[p]) and not any(len(q)>s and simple(q) for q in profiles[p])]
        for _ in range(3):
            A=[[rng.randrange(-2,3) for _ in range(n)] for _ in range(n)]
            val,G=restricted_eval(A,F,s,marginals=True)
            assert val==sum(prod(A[i][v-1] for i,v in enumerate(p)) for p in ok)
            expected=[[0]*n for _ in range(n)]
            for p in ok:
                for i,v in enumerate(p):
                    expected[i][v-1]+=prod(A[j][w-1] for j,w in enumerate(p) if j!=i)
            assert G==expected,(n,s,A,G,expected);margtests+=1
        for k in sorted({0,len(ok)//2,len(ok)-1}):
            p=ok[k];assert restricted_lex_rank(p,F,s)==k
            assert restricted_unrank(n,k,F,s)==p;directrank+=1
        for _ in range(2):
            mask=[[rng.randrange(2) for _ in range(n)] for _ in range(n)]
            good=[p for p in ok if all(mask[i][v-1] for i,v in enumerate(p))]
            if good:
                k=rng.randrange(len(good));p=good[k]
                assert restricted_unrank(n,k,F,s,mask)==p
                assert restricted_eval(mask,F,s,target=p)==k;directrank+=1
print('all-cell derivatives:',margtests,'direct rank/unrank including masks:',directrank,'PASS')
