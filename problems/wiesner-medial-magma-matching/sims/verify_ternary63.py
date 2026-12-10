#!/usr/bin/env python3
"""Exact small-field replay of the ternary two-branch AA geometry."""
from collections import Counter
from itertools import product


def check(mod):
    n = len(mod)-1
    q = 3**n
    def digits(x):
        return [(x//3**j)%3 for j in range(n)]
    def pack(a):
        return sum((z%3)*3**j for j,z in enumerate(a))
    ds = [digits(x) for x in range(q)]
    add = [[pack([a+b for a,b in zip(ds[x],ds[y])]) for y in range(q)] for x in range(q)]
    neg = [pack([-a for a in ds[x]]) for x in range(q)]
    def mul_raw(x,y):
        c=[0]*(2*n-1)
        for i,a in enumerate(ds[x]):
            for j,b in enumerate(ds[y]): c[i+j]+=a*b
        for i in range(2*n-2,n-1,-1):
            for j in range(n): c[i-n+j]-=c[i]*mod[j]
        return pack(c[:n])
    mul=[[mul_raw(x,y) for y in range(q)] for x in range(q)]
    inv=[0]+[next(y for y in range(1,q) if mul[x][y]==1) for x in range(1,q)]
    sq={mul[x][x] for x in range(1,q)}
    assert len(sq)==(q-1)//2
    t=next(x for x in range(1,q) if x not in sq)
    cube=[mul[mul[x][x]][x] for x in range(q)]
    assert len(set(cube))==q
    # Precompute both additive maps for every (b,c).
    maps={}
    for b,c in product(range(q),repeat=2):
        maps[b,c]=[[add[mul[b][x]][mul[mul[u][c]][cube[x]]] for x in range(q)] for u in (1,t)]
    loads=Counter()
    patterns=Counter()
    worst=0
    l0=(q-1)**2//2+2*(q-1); l1=(q-1)**2//2
    for a,b,c in product(range(q),repeat=3):
        if a==b==c==0: continue
        roots=[[x for x,v in enumerate(f) if v==neg[a]] for f in maps[b,c]]
        if b and c:
            good=[i for i,u in enumerate((1,t)) if mul[neg[b]][inv[mul[u][c]]] not in sq]
            assert len(good)==1
            i=good[0]; assert len(roots[i])==1
            assert len(roots[1-i]) in (0,3)
            chosen=(i,roots[i][0])
        elif b or c:
            assert len(roots[0])==len(roots[1])==1
            chosen=(0,roots[0][0])
        else:
            assert not roots[0] and not roots[1]
            chosen=('inf',0)
        loads[chosen]+=1
        patterns[len(roots[0]),len(roots[1]),int(c==0)]+=1
        weight=l0*len(roots[0])+l1*len(roots[1])+(q-1)*(c==0)
        assert weight<=4*l0
        worst=max(worst,weight)
    assert loads['inf',0]==q-1
    assert all(loads[0,x]==l0 and loads[1,x]==l1 for x in range(q))
    assert sum(loads.values())==q**3-1
    # Four-common-output projective directions, used in the arbitrary-assignment lower bound.
    directions=0
    incidence=Counter()
    for u,v in product(range(q),range(1,q)):
        roots=[[x for x,w in enumerate(f) if w==neg[u]] for f in maps[v,1]]
        if sum(map(len,roots))!=4: continue
        directions+=1
        for i in range(2):
            for x in roots[i]: incidence[i,x]+=1
    assert directions==q*(q-1)//3
    for i in range(2):
        assert incidence[i,0]==q-1
        for x in range(1,q): assert incidence[i,x]==(2*q-3)//3
    print('four-root directions=',directions,'marginal at zero=',q-1,'at nonzero=',(2*q-3)//3)
    print('q=',q,'t=',t,'loads=',l0,l1,q-1,'patterns=',dict(sorted(patterns.items())),'max AA=',worst)


if __name__=='__main__':
    for modulus in ([0,1],[1,0,1],[2,2,0,1]):
        check(modulus)
