#!/usr/bin/env python3
'''Exact five-color overlap-graph continuation; no SAT solver needed.'''
from itertools import combinations, product
import argparse, json
Q=range(5)
E=list(combinations(Q,2))
FULL=31
N=1<<len(E)

def graph(cols):
    return sum(1<<j for j,(a,b) in enumerate(E) if cols[a]&cols[b])

def independent(g,S):
    return not any(g>>j&1 and S>>a&1 and S>>b&1 for j,(a,b) in enumerate(E))

def successors(g):
    opts=[]
    for c in Q:
        domain=FULL^(1<<c)
        indep=[s for s in range(32) if not s&~domain and independent(g,s)]
        opts.append([domain^s for s in indep if not any(s!=t and s&~t==0 for t in indep)])
    return {graph(cols) for cols in product(*opts)}

def backwards(T,A):
    return {g for g in range(N) if T[g]&A}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--json');args=ap.parse_args()
    T=[successors(g) for g in range(N)]
    assert sum(map(len,T))==67153
    A={g for g in range(N) if any(independent(g,FULL^(1<<c)) for c in Q)}
    for k,want in enumerate((66,131,366,376)):
        assert len(A)==want; print('alpha4',k,len(A)); A=backwards(T,A)
    bip={g for g in range(N) if any(independent(g,s) and independent(g,FULL^s) for s in range(32))}
    assert A==bip and backwards(T,A)==A
    B={g for g in range(N) if independent(g,15)}
    for k,want in enumerate((16,37,211,376)):
        assert len(B)==want; print('fixed4',k,len(B)); B=backwards(T,B)
    assert B==bip and backwards(T,B)==B
    K=[sum(1<<h for h in range(N) if not g&h) for g in range(N)]
    out=[]
    for t,(good,nbad) in enumerate(zip((59049,344906,603096,642686,650986,653546),(10,840,1490,1070,1050,1180))):
        assert sum(x.bit_count() for x in K)==good
        bad=[]
        for g in range(N):
            for h in range(N):
                v=bool(K[g]>>h&1)
                assert v==bool(K[h]>>g&1)
                if v:
                    assert all(K[g^(1<<e)]>>h&1 for e in range(10) if g>>e&1)
                    assert all(K[g]>>(h^(1<<e))&1 for e in range(10) if h>>e&1)
                    continue
                if any(not (K[g^(1<<e)]>>h&1) for e in range(10) if g>>e&1):continue
                if any(not (K[g]>>(h^(1<<e))&1) for e in range(10) if h>>e&1):continue
                bad.append((g,h))
        assert len(bad)==nbad;out.append(bad)
        print('join',t,good,nbad,flush=True)
        new=[]
        for g in range(N):
            v=0
            for u in T[g]:v|=K[u]
            new.append(v)
        if t==5:assert new==K
        K=new
    print('stable fixed4 and two-sided join: PASS')
    if args.json:
        with open(args.json,'w') as f:json.dump(out,f)
if __name__=='__main__':main()
