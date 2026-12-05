#!/usr/bin/env python3
"""Independent state/interval diagnostics for the rook descent (not a proof)."""
import itertools
import random
from collections import Counter

def adj(x,y): return x[0]!=y[0] and x[1]!=y[1]
def F(r,u): return min(r,max(0,(r+u-2)//2))

def state(r,f,u,m):
    C=set(range(f+u))
    S={(r+j,f+j) for j in range(u)}|{(r+u+2*j+d,f+u+j) for j in range(m) for d in (0,1)}
    R=set(range(r))
    V={(i,c) for i in R for c in C}|S
    return R,C,S,V

def verify_one(R,C,S,I):
    counts=Counter(c for _,c in S)
    U={c for c,n in counts.items() if n==1}
    M={c for c,n in counts.items() if n==2}
    fresh=C-U
    V=set(I)
    assert len({i for i,c in S})==len(S)
    assert U<=C and not(M&C) and len(fresh)>=3
    assert V=={(i,c) for i in R for c in C}|S
    assert all(I[x][0]<=I[y][1] and I[y][0]<=I[x][1] for x,y in itertools.combinations(V,2) if adj(x,y))
    r,m,u=len(R),len(M),len(U)
    L=r+m+F(r,u)
    a=sorted((l for l,h in I.values()),reverse=True)[1]
    b=sorted(h for l,h in I.values())[1]
    newR,newC,newS=R.copy(),C.copy(),S.copy()
    if a<=b:
        t=a
        missing={v for v,(l,h) in I.items() if not l<=t<=h}
        assert len(missing)<=2
        mc={c for i,c in missing}&M
        if mc:
            assert len(mc)==1 and all(c in mc for i,c in missing)
            newS={v for v in S if v[1] not in mc}
            mode='core_matched'
        else:
            cols={c for i,c in missing}
            newC-=cols
            newS={v for v in S if v[1] not in cols}
            mode='core_columns'
    else:
        E=sorted(v for v,(l,h) in I.items() if h<=b)[:2]
        A=sorted(v for v,(l,h) in I.items() if l>=a)[:2]
        assert len(E)==len(A)==2 and not(set(E)&set(A))
        assert not any(adj(x,y) for x in E for y in A)
        (i,c),(j,d)=E
        if i==j:
            assert i in R and all(x[0]==i for x in A)
            assert all(l<=b and h>=a for v,(l,h) in I.items() if v[0]!=i)
            want=fresh if u<=2 else U
            xs=[(i,x) for x in want if I[(i,x)][0]<=a and I[(i,x)][1]>=b]
            assert xs
            x=min(xs); t=max(b,I[x][0])
            assert t<=min(a,I[x][1])
            newR.remove(i);newS.add(x)
            if x[1] in U: newC.remove(x[1])
            mode='row_fresh' if x[1] in fresh else 'row_match'
        elif c==d:
            assert c in C and all(x[1]==c for x in A)
            t=b
            newC.remove(c);newS={v for v in S if v[1]!=c}
            mode='column'
        else:
            assert set(A)=={(i,d),(j,c)}
            assert i in R and j in R
            t=b
            newC-={c,d};newS={v for v in S if v[1] not in {c,d}}
            mode='corners'
    nV={(i,c) for i in newR for c in newC}|newS
    assert nV<=V
    assert all(I[v][0]<=t<=I[v][1] for v in nV)
    ncounts=Counter(c for _,c in newS)
    nU={c for c,n in ncounts.items() if n==1}; nM={c for c,n in ncounts.items() if n==2}
    assert max(ncounts.values(),default=0)<=2 and nU<=newC and not(nM&newC)
    assert len({i for i,c in newS})==len(newS) and not(newR&{i for i,c in newS})
    nL=len(newR)+len(nM)+F(len(newR),len(nU))
    assert nL>=L-1
    assert len(newC-nU)>=len(fresh)-2
    if len(newC-nU)==len(fresh)-2:
        assert newR==R and newS==S and C-newC<=fresh and len(C-newC)==2
    return mode

def order_intervals(V,order):
    pos={v:t for t,v in enumerate(order)}
    return {v:(pos[v],max([pos[v]]+[pos[w] for w in V if adj(v,w)])) for v in V}

def main():
    counts=Counter();rng=random.Random(4011)
    for r in range(1,5):
        for f in range(3,6):
            for u in range(5):
                for m in range(3):
                    R,C,S,V=state(r,f,u,m)
                    for _ in range(100):
                        order=sorted(V);rng.shuffle(order)
                        I=order_intervals(V,order)
                        counts[verify_one(R,C,S,I)]+=1
    assert set(counts)=={'core_columns','corners','row_fresh','core_matched','row_match','column'}
    assert sum(counts.values())==18000
    print('PASS',dict(counts),sum(counts.values()))

if __name__=='__main__': main()
