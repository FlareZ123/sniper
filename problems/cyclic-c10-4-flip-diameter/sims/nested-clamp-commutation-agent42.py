"""Finite corroboration of nested-realization/clamp commutation; stdlib only."""
from functools import lru_cache
from itertools import combinations, product
from math import comb

@lru_cache(None)
def faces(n,l):
    return tuple(f for f in combinations(range(n),l) if separated(f,n,l))

def separated(f,n,l):
    return (len(f)==l and all(b-a>=2 for a,b in zip(f,f[1:]))
            and not(f[0]==0 and f[-1]==n-1))

@lru_cache(None)
def clamp(T,n,l,side):
    def move(f):
        if side=='L': return tuple(sorted({max(0,v-1) for v in f}))
        return tuple(sorted({min(n-2,v) for v in f}))
    return frozenset(f for a in T if separated(f:=move(a),n-1,l))

@lru_cache(None)
def cells(T,n,l):
    bad=[set(f) for f in faces(n,l) if f not in T]
    return tuple(frozenset(c) for c in combinations(range(n),2*l-1)
                 if not any(f.issubset(c) for f in bad))

@lru_cache(None)
def realize(P,n,l,sides):
    assert len(sides)==n-2*l>=0
    I=list(range(1,n-1)); K=list(range(n)); w=0; r=n-1
    R=set()
    for t in range(n-2*l+1):
        for c in cells(P,len(I),l-1):
            big={w,r}|{I[i] for i in c}
            for f in faces(len(K),l):
                ff=tuple(K[i] for i in f)
                if big.issuperset(ff): R.add(ff)
        if t==n-2*l: break
        side=sides[t]
        P=clamp(P,len(I),l-1,side)
        if side=='L': w=I[0]; r=I[-1]+1; I=I[1:]
        else: w=I[-1]; r=I[0]-1; I=I[:-1]
        K=sorted([w,r]+I)
    assert len(R)==comb(n-l-1,l-1)
    return frozenset(R)

def alternates(a,b):
    if set(a)&set(b): return False
    return all(x!=y for x,y in zip([v for _,v in sorted([(x,0) for x in a]+[(x,1) for x in b])], [v for _,v in sorted([(x,0) for x in a]+[(x,1) for x in b])][1:]))

def polygon_states(n):
    F=faces(n,2); T=frozenset(f for f in F if 0 in f)
    states={T}; queue=[T]
    for T in queue:
        for f in F:
            if f in T: continue
            bad=[g for g in T if alternates(f,g)]
            if len(bad)==1:
                U=(T-{bad[0]})|{f}
                if U not in states: states.add(U);queue.append(U)
    assert len(states)==comb(2*n-4,n-2)//(n-1)
    return queue

def check(P,n,l,sides):
    U=realize(P,n,l,sides)
    for i,side in enumerate(sides):
        U=clamp(U,n-i,l,side)
        P=clamp(P,n-i-2,l-1,side)
        assert U==realize(P,n-i-1,l,sides[i+1:])
    return len(sides)

if __name__=='__main__':
    total=0
    for n in range(6,11):
        cases=0; count=0
        for P in polygon_states(n-2):
            for sides in product('LR',repeat=n-6):
                count+=check(P,n,3,sides);cases+=1
        print(n,cases,count)
        total+=count
    print('commuting identities:',total)
