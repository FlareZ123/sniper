#!/usr/bin/env python3
"""Independent exact regression for Alon--Defant arbitrary profile.
No external libraries. Brute graph-cell optimization vs weighted downsets vs
Ferrers DP, plus strict witness for necessity of scalar recurrence hypothesis.
"""
from itertools import product
from functools import lru_cache, cmp_to_key
from fractions import Fraction
from math import prod
import random

@lru_cache(None)
def ideals(d):
    if d == 0: return (0,1)
    prev=ideals(d-1); shift=1<<(d-1)
    return tuple(a|(b<<shift) for a in prev for b in prev if b&~a==0)

def suffix_profile(values,N):
    out=[N+1]*(N+1)
    for m,c in values: out[m]=min(out[m],c)
    for i in range(N-1,-1,-1):out[i]=min(out[i],out[i+1])
    assert all(x<=N for x in out)
    return out

def weights(a,b):
    d=len(a)
    return [prod(b[i] if m>>i&1 else a[i] for i in range(d)) for m in range(1<<d)]

def boolean_brute(a,b):
    W=weights(a,b);L=len(W);N=sum(W);cost=W[::-1]
    def sums(f):
        x=y=0
        while f:
            bit=f&-f;j=bit.bit_length()-1;f^=bit;x+=W[j];y+=cost[j]
        return x,y
    return suffix_profile(map(sums,ideals(len(a))),N)

def raw_cells_brute(parts):
    cells=list(product(*(range(len(p)) for p in parts)));n=len(cells)
    w=[prod(parts[i][v[i]] for i in range(len(parts))) for v in cells]
    adj=[sum(1<<j for j,u in enumerate(cells) if all(x!=y for x,y in zip(v,u))) for v in cells]
    N=sum(w);ms=[0]*(1<<n);ns=[0]*(1<<n);ws=[0]*(1<<n)
    for s in range(1,1<<n):
        bit=s&-s;j=bit.bit_length()-1;t=s^bit
        ws[s]=ws[t]+w[j];ns[s]=ns[t]|adj[j];ms[s]=ms[t]+w[j]
    return suffix_profile(((ms[s],ws[ns[s]]) for s in range(1<<n)),N)

def ferrers_dp(a,b):
    N=prod(x+y for x,y in zip(a,b))
    if not all(b):return [0]*(N+1)
    IA=[i for i in range(len(a)) if b[i]<=a[i]]
    IB=sorted((i for i in range(len(a)) if b[i]>a[i]),key=lambda i:Fraction(b[i],a[i]),reverse=True)
    WA=weights([a[i] for i in IA],[b[i] for i in IA]);WB=weights([a[i] for i in IB],[b[i] for i in IB]);R=len(WA);C=len(WB)
    A=sorted(range(R),key=lambda m:(-WA[m],m.bit_count(),m))
    p=[0];q=[0]
    for j in range(C):p.append(p[-1]+WB[j]);q.append(q[-1]+WB[C-1-j])
    # Sparse dictionaries for independent implementation; exact suffix minima.
    D=[{} for _ in range(C+1)]
    for h in range(C+1):D[h][WA[A[0]]*p[h]]=WA[R-1-A[0]]*q[h]
    for i in A[1:]:
        E=[{} for _ in range(C+1)];best={}
        for h in range(C,-1,-1):
            for m,c in D[h].items():best[m]=min(best.get(m,N+1),c)
            dm=WA[i]*p[h];dc=WA[R-1-i]*q[h]
            E[h]={m+dm:c+dc for m,c in best.items()}
        D=E
    return suffix_profile((item for d in D for item in d.items()),N)

def failure_witness(a,b):
    # q nonincreasing, n final; criterion holds iff every nonempty
    # product of earlier q >= q_n. If it fails, swap two Ferrers blocks.
    d=len(a);q=[Fraction(y,x) for x,y in zip(a,b)];order=sorted(range(d),key=lambda i:q[i],reverse=True)
    a=[a[i] for i in order];b=[b[i] for i in order];q=[q[i] for i in order];J=[i for i in range(d-1) if q[i]<1]
    fail=bool(J) and prod(q[i] for i in J)<q[-1]
    literal=any(prod(q[i] for i in range(d-1) if m>>i&1)<q[-1] for m in range(1,1<<(d-1)))
    assert fail==literal
    if not fail:return False
    last=1<<(d-1);jm=sum(1<<i for i in J);W=weights(a,b);L=len(W)
    F=[m for m in range(L) if (not m&last and m&jm!=jm) or (m&last and not m&jm)]
    assert all((m^(1<<i)) in F for m in F for i in range(d) if m>>i&1)
    assert all((L-1-m) not in F for m in F)
    target=a[-1]*prod(a[i]+b[i] for i in range(d-1));mass=sum(W[m] for m in F);cost=sum(W[L-1-m] for m in F)
    assert mass>target and cost<sum(W)-target and mass+cost==sum(W)
    return True

def main():
    rng=random.Random(149);n=0;bad=0;raw=0
    # Exhaustively use small binary-weight vectors; mixed and tie cases.
    options=[(1,1),(1,2),(2,1),(2,3),(3,2)]
    for d in range(1,5):
        for p in product(options,repeat=d):
            a,b=zip(*p);assert ferrers_dp(a,b)==boolean_brute(a,b),(a,b);n+=1;bad+=failure_witness(a,b)
    # Random dimension 5, up to 5/coordinate; 7581 downsets each.
    for _ in range(80):
        a=[rng.randrange(1,5) for i in range(5)];b=[rng.randrange(1,5) for i in range(5)]
        assert ferrers_dp(a,b)==boolean_brute(a,b),(a,b);n+=1;bad+=failure_witness(a,b)
    # Raw nonbinary graph-cell subsets (allow unequal parts and ties).
    for d in range(1,5):
        for _ in range(25):
            ts=[rng.choice([2,3]) for i in range(d)]
            while prod(ts)>16:ts[rng.randrange(d)]=2
            p=[[rng.randrange(1,4) for j in range(t)] for t in ts]
            a=[max(v) for v in p];b=[sum(v)-max(v) for v in p]
            assert ferrers_dp(a,b)==raw_cells_brute(p),p;raw+=1
    assert ferrers_dp([3]*3,[1]*3)[46]==10
    print(f'PASS Ferrers vs all Boolean ideals {n}; raw graph-cell subsets {raw}; strict recurrence failure witnesses {bad}; K_3,1 cubed threshold46=10')
if __name__=='__main__':main()
