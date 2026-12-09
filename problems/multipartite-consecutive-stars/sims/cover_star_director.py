"""Exact diagnostics for the bounded-cover consecutive-star theorem."""
from itertools import combinations, product
from random import Random

def legal(k, x):
    return any(x-b*(k+1)>=0 and (x-b*(k+1))%k==0 for b in range(x//(k+1)+1))

def obstruction(k):
    C=k*(k-1)
    return tuple((2*j,2*j+1) for j in range(k//2)), [(tuple(range(k)),C-1)]+[(tuple(range(2*j,k)),2) for j in range(1,k//2)]

def degrees(k,E,L):
    d=[0]*k; a=[0]*k
    for u,v in E: d[u]+=1; d[v]+=1
    for S,m in L:
        for v in S: a[v]+=m
    return d,a

def qualifies(k,E,L):
    d,a=degrees(k,E,L); D=[x+y for x,y in zip(d,a)]
    return min(D)>=k+1 and all(D[u]+D[v]>=k*k for u,v in E) and all(D[v]+len(S)>=k*k for S,m in L if m for v in S)

def orientable(k,E,L):
    d,a=degrees(k,E,L); F=sum(m for S,m in L if len(S)==k)
    good=[set(x for x in range(a[v]+d[v]+1) if legal(k,x)) for v in range(k)]
    for mask in range(1<<len(E)):
        out=[0]*k
        for i,(u,v) in enumerate(E): out[v if mask>>i&1 else u]+=1
        if any(all(a[v]-q+out[v] in good[v] for v in range(k)) for q in range(F+1)): return True
    return False

def is_unique(k,E,L):
    if k%2 or len(E)!=k//2: return False
    d,a=degrees(k,E,L)
    if any(x!=1 for x in d): return False
    F=sum(m for S,m in L if len(S)==k)
    if F!=k*(k-1)-1: return False
    if sorted((a[u]-F,a[v]-F) for u,v in E)!=[(2*j,2*j) for j in range(k//2)]: return False
    expected={tuple(v for v in range(k) if a[v]-F>=2*j):2 for j in range(1,k//2)}
    actual={S:m for S,m in L if m and len(S)<k}
    return expected==actual

def run():
    count=0
    for k in range(4,202,2):
        E,L=obstruction(k); C=k*(k-1); d,a=degrees(k,E,L)
        assert qualifies(k,E,L) and is_unique(k,E,L)
        assert min(a[v]+d[v]+len(S) for S,m in L for v in S)==k*k
        S={i*k+j*(k+1) for i in range(k+3) for j in range(k+3)}
        for q in range(C):
            x=C-1-q
            assert any(x+2*j not in S or x+2*j+1 not in S for j in range(k//2))
            count+=1
    print('even family: 99 values of k,',count,'exact full-source counts PASS')
    k=3; pairs=list(combinations(range(k),2)); types=[S for i in range(1,k) for S in combinations(range(k),i)]
    total=eligible=0
    for bits in range(1<<len(pairs)):
        E=tuple(e for j,e in enumerate(pairs) if bits>>j&1)
        for F in range(8):
            for mult in product(range(4),repeat=len(types)):
                L=[(tuple(range(k)),F)]+list(zip(types,mult)); total+=1
                if qualifies(k,E,L):
                    eligible+=1; assert orientable(k,E,L)
    print('k=3 exhaustive bounded multiplicities:',total,'profiles;',eligible,'eligible PASS')
    rng=Random(0xD1EC70); total=eligible=negative=0
    for k in range(4,7):
        pairs=list(combinations(range(k),2)); types=[S for i in range(1,k) for S in combinations(range(k),i)]
        for _ in range(1500):
            E=tuple(e for e in pairs if rng.randrange(3)==0)
            C=k*(k-1); F=rng.randrange(max(0,C-5),C+3)
            L=[(tuple(range(k)),F)]+[(S,rng.randrange(3) if rng.randrange(5)==0 else 0) for S in types]
            total+=1
            if qualifies(k,E,L):
                eligible+=1; ans=orientable(k,E,L)
                if not ans: negative+=1; assert is_unique(k,E,L)
        if k%2==0:
            E,L=obstruction(k); assert not orientable(k,E,L)
    print('seeded k=4..6:',total,'profiles;',eligible,'eligible;',negative,'random negative PASS; explicit even witnesses independently rejected')
if __name__=='__main__': run()
