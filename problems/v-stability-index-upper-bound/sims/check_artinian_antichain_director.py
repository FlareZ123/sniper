"""Small exact independent capacity-grid test; requires NumPy."""
from itertools import combinations
from math import comb
import numpy as np

def comps(s,n):
    if n==1:
        yield (s,)
    else:
        for a in range(s+1):
            for b in comps(s-a,n-1): yield (a,)+b

def reduction(U,d):
    t=len(U); n=len(U[0]); lower=[(0,)*n]
    for r in range(t*(d-1)+1):
        cur=[tuple(sum(h[l]*U[l][j] for l in range(t)) for j in range(n)) for h in comps(r+1,t)]
        if all(any(all(a>=b and (a-b)%d==0 for a,b in zip(u,v)) for v in lower) for u in cur): return r
        lower+=cur
    raise AssertionError('reduction')

def check(U,d):
    t=len(U); n=len(U[0]); R=reduction(U,d); W=comb(R+t-1,t-1); K=R*W+1
    kmax=K+2; N=d*kmax+1
    G=list(U)+[tuple(d*(i==j) for j in range(n)) for i in range(n)]
    a=np.zeros((N,)*n,dtype=np.int16)
    for idx in np.ndindex(a.shape):
        a[idx]=max((int(a[tuple(x-y for x,y in zip(idx,g))])+1 for g in G if all(x>=y for x,y in zip(idx,g))),default=0)
    base=a[(slice(None,-1),)*n]; is_soc=np.ones_like(base,dtype=bool)
    for j in range(n):
        sl=tuple(slice(1,None) if i==j else slice(None,-1) for i in range(n))
        is_soc &= a[sl]==base+1
    sets=[set() for _ in range(kmax+1)]
    for idx in np.argwhere(is_soc & (base<kmax)):
        idx=tuple(idx); k=int(base[idx])+1
        sets[k].add(sum(idx)-d*k+1)
    assert all(sets[k] for k in range(1,kmax+1))
    assert sets[K]==sets[K+1]==sets[K+2],(U,d,R,K,sets)
    assert all(sets[k]<=sets[k+1] for k in range(max(1,W*max(R-2,0)+2),kmax))
    onset=next(k for k in range(1,kmax+1) if all(min(sets[j])==min(sets[kmax]) for j in range(k,kmax+1)))
    return R,K,onset, sum(map(len,sets)), int(is_soc.sum())

def main():
    cases=[]
    for n,d in [(2,3),(2,4),(2,5),(3,2),(3,3)]:
        mixed=[u for u in comps(d,n) if max(u)<d]
        pairs=list(combinations(mixed,2))
        if n==3 and d==3: pairs=pairs[:4]+pairs[-4:]
        cases.extend((u,d) for u in pairs)
    largest=0; layers=0; socles=0; more=[]
    for U,d in cases:
        R,K,v,nd,ns=check(U,d); largest=max(largest,v); layers+=K+2; socles+=ns
        if v>R: more.append((U,d,R,K,v))
    print(f'{len(cases)} ideals, {layers} literal power layers, {socles} socle grid points; max observed vstab={largest}; vstab>R examples={more}')
if __name__=='__main__': main()
