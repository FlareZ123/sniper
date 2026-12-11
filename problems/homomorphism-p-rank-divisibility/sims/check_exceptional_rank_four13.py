#!/usr/bin/env python3
"""Exact rank-four stabilizer and one-swap witness polynomial census."""
from collections import Counter
from itertools import product, combinations
from math import comb
from check_dependent_binary13 import allbases, permutation, rank, vecs, v2

PS=[permutation(b) for b in allbases(4)]
I=tuple(range(16)); exceptional=(0x8f,0x1ad,0x3bf,0xbdf)
assert len(PS)==20160

def act(p,s): return sum(1<<(p[x]-1) for x in vecs(s))
def compose(a,b): return tuple(a[b[x]] for x in range(16))
def transpose(p): return tuple(sum(((p[1<<i]&x).bit_count()%2)<<i for i in range(4)) for x in range(16))

# Orbit classification and stabilizer for every full-rank subset of an
# exceptional source; canonicalize with all ordered independent bases.
seen={}
for S in exceptional:
    minima=Counter(); t=S
    while t:
        if rank(vecs(t),4)==4:
            if t not in seen:
                images=Counter(act(p,t) for p in PS)
                rep=min(images); aut=images[rep]
                for x in images: seen[x]=(rep,aut)
            minima[seen[t]]+=1
        t=(t-1)&S
    crit={rep:cnt for (rep,aut),cnt in minima.items() if v2(aut*cnt)==2}
    assert all(aut==12 for (rep,aut),cnt in minima.items() if v2(aut*cnt)==2)
    assert set(crit)<=set(exceptional)
    print(f'{S:x}: critical J representatives and subset counts',sorted((f'{t:x}',n) for t,n in crit.items()))

for J in exceptional:
    aut=[transpose(p) for p in PS if act(p,J)==J]
    assert len(aut)==12
    inv=[p for p in aut if p!=I and compose(p,p)==I]
    assert Counter(rank([p[x]^x for x in range(16)],4) for p in inv)=={1:4,2:3}
    subs=set()
    for a,b in combinations(inv,2):
        if compose(a,b)==compose(b,a):
            subs.add(tuple(sorted((I,a,b,compose(a,b)))))
    assert len(subs)==3
    for V in subs:
        assert sorted(rank([p[x]^x for x in range(16)],4) for p in V)==[0,1,1,2]
        assert rank([p[x]^x for p in V for x in range(16)],4)==2
        assert rank([x for x in range(16) if all(p[x]==x for p in V)],4)==2
print('all critical elementary normalizer codes are simultaneous disjoint switches PASS')

# Faithful untwisted labels (a+1,a, b,c,d) with a arbitrary and b,c,d
# independently 0 or the next basis vector. Weight of f: 1 if f=0,
# t if nonzero outside S, tu if f in S. Count coefficient of t^i u^j.
for S in exceptional:
    support=set(vecs(S)); coeff=Counter(); direct=Counter()
    for p in PS:
        sc=[int(p[f] in support) for f in range(16)]
        pair=Counter((int(a!=0)+int((a^1)!=0),sc[a]+sc[a^1]) for a in range(16))
        rest=Counter((sum(x),sum(x[i]*sc[1<<(i+1)] for i in range(3))) for x in product((0,1),repeat=3))
        for (i,j),c in pair.items():
            for (k,l),d in rest.items(): coeff[i+k,j+l]+=c*d
        for a,b,c,d in product(range(16),(0,2),(0,4),(0,8)):
            fs=(a^1,a,b,c,d)
            direct[sum(f!=0 for f in fs),sum(p[f] in support for f in fs)]+=1
    assert coeff==direct and sum(coeff.values())==20160*128
    exp=Counter()
    for (i,j),c in coeff.items():
        for a in range(i+1):
            for b in range(j+1): exp[a,b]+=c*comb(i,a)*comb(j,b)
    low=[(a,b,c,v2(c)+a+b) for (a,b),c in sorted(exp.items()) if c and v2(c)+a+b<9]
    assert len(low)==1 and low[0][:2]==(0,5) and low[0][3]==8
    # Thus with t=1+B, u=1+Delta, B even, v2(Delta)=1, total v2=8.
    v=sum(c*3**i*3**j for (i,j),c in coeff.items())
    assert v2(v)==8
    print(f'{S:x}: sole degree-weight valuation<9',low,'exact C3 coefficient',v)
print('all four witness polynomials PASS (independent direct and factored counts)')
