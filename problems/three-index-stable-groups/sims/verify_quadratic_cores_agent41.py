#!/usr/bin/env python3
"""Finite tables for the structural classification of 3-index-stable 2-groups.
Labels are F2-coordinate bit masks. This checks only small tables in the
analytic proof, not a bounded search for the arbitrary-dimensional result.
"""
from itertools import combinations, product
from collections import Counter
from functools import reduce

def bad(Q):
    return next(((i,j) for i,j in combinations(range(len(Q)),2)
                 if Q[i] and Q[j] and Q[i]!=Q[j]
                 and Q[i^j] not in (0,Q[i],Q[j])),None)

def values(s,p):
    n=len(s)
    return [reduce(int.__xor__,[s[i] for i in range(n) if v>>i&1]
        +[a for (i,j),a in p.items() if v>>i&1 and v>>j&1],0)
        for v in range(1<<n)]

def radical(Q):
    return [v for v in range(len(Q)) if all(Q[v]^Q[u]^Q[u^v]==0 for u in range(len(Q)))]

def sig(Q):
    C=Counter(Q)
    return C[0],tuple(sorted(C[i] for i in (1,2,3)))

def eq(Q,P,B,swap):
    # P on new coordinates should equal Q in basis B, possibly swapping colors.
    old=[]
    for v in range(len(P)):
        u=reduce(int.__xor__,[b for i,b in enumerate(B) if v>>i&1],0)
        old.append(Q[u])
    return all((({0:0,1:2,2:1,3:3}[x]) if swap else x)==y for x,y in zip(old,P)) and len({reduce(int.__xor__,[b for i,b in enumerate(B) if v>>i&1],0) for v in range(len(P))})==len(P)

def run():
    # Independent three colors.
    survivors=[]
    for u,v,w in product([0,1,2],[0,1,4],[0,2,4]):
        Q=[0,1,2,u,4,v,w,1^2^4^u^v^w]
        if bad(Q) is None:survivors.append((u,v,w))
    assert survivors==[(0,0,0)]
    print('independent-colors 27 cases: only (0,0,0)')
    # Rank-two nonzero repeated plane U=(0,a,b,a).
    table=[]
    for i in range(4):
        row=[]
        for j in range(4):
            hs=[]
            for h in range(4):
                Q=[0,1,2,1,h,h^1^i,h^2^j,h^1^i^j]
                if bad(Q) is None:hs.append(h)
            row.append(tuple(hs))
        table.append(row)
    assert table==[[(0,),(0,1),(1,),(0,1)],[(0,2),(0,1),(0,2),(0,1)],[(2,),(2,3),(1,),(0,1)],[(0,2),(2,3),(0,2),(0,1)]]
    print('rank-two coset table',table)
    cores=[]
    d2=values([1,2],{(0,1):2});cores.append(d2)
    A0=A2=B0=B1=None; AK=[]
    for typ,(i,j) in enumerate([(1,0),(0,1)]):
        for h in [0,2 if typ==0 else 1]:
            p={(0,1):2,(0,2):i,(1,2):j};Q=values([1,2,h],p)
            assert bad(Q) is None
            if typ==0:
                if h==0:A0=Q
                else:A2=Q
                cores.append(Q)
            elif h==0:B0=Q;cores.append(Q)
            else:B1=Q
            p[2,3]=2 if typ==0 else 1
            Q=values([1,2,h,0],p)
            if typ==0:assert bad(Q) is None;AK.append(Q)
            else:assert bad(Q) is not None
            print('e=1 nonradical K',typ,h,'bad',bad(Q))
    assert eq(A2,B1,[4,1,2],True)
    assert eq(AK[0],AK[1],[1,2,4^8,8],False)
    cores.append(AK[0]);valid=[]
    for u,v,w in product([0,2],[0,1],[0,1]):
        p={(0,1):2,(0,2):1,(1,2):0,(0,3):0,(1,3):1,(2,3):u^v^w}
        Q=values([1,2,u,v],p)
        fail=bad(Q)
        print('e=2',u,v,w,'bad',fail)
        if fail is None:
            valid.append((u,v,w,Q))
            p[3,4]=1;assert bad(values([1,2,u,v,0],p)) is not None
    assert [t[:3] for t in valid]==[(0,0,0),(0,1,1),(2,1,1)]
    assert eq(AK[0],valid[1][3],[6,9,8,2],True)
    cores.extend([valid[0][3],valid[2][3]])
    assert len(cores)==7
    assert all(bad(Q) is None and radical(Q)==[0] for Q in cores)
    signatures=[(len(Q).bit_length()-1,*sig(Q)) for Q in cores]
    assert len(set(signatures))==7
    print('seven core signatures',signatures)

if __name__=='__main__':run()
