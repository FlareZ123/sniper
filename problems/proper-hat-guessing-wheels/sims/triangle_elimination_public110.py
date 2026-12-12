#!/usr/bin/env python3
"""Exact unrestricted q9 P5 triangle-separator CNF and literal prefix witness.
Usage: python triangle_elimination_public110.py [output.cnf]
       python triangle_elimination_public110.py output.cnf solver.log
The second command reconstructs a literal separator from a SAT DIMACS model.
"""
from itertools import product, combinations
from functools import lru_cache
from collections import Counter
from pathlib import Path
import sys
Q=range(9); H=range(3); E=list(combinations(H,2)); D=[tuple(x for x in Q if x not in e) for e in E]

def feasible(S):
    n=[s.bit_count() for s in S]
    if max(n)>2:return False
    if max(n)<=1:return True
    e=n.index(2);h,k=E[e];l=3-h-k
    i=E.index(tuple(sorted((h,l))));j=E.index(tuple(sorted((k,l))))
    x=S[e]&-S[e];y=S[e]^x
    return ((S[i]&~x)|(S[j]&~y)).bit_count()<=1 or ((S[i]&~y)|(S[j]&~x)).bit_count()<=1

@lru_cache(None)
def patterns(a,c):
    L=[tuple(b for b in d if b not in (a,c)) if a in d and c in d else () for d in D]
    options=[[sum(1<<b for b in K) for r in range(3) for K in combinations(l,r)] for l in L]
    P=[tuple((e,b) for b in K) for e,l in enumerate(L) for K in combinations(l,3)]
    for S in product(*options):
        if feasible(S):continue
        demand=tuple((e,b) for e,l in enumerate(L) for b in l if S[e]>>b&1)
        if all(feasible(tuple(s^(1<<b) if i==e else s for i,s in enumerate(S))) for e,b in demand):P.append(demand)
    assert len(set(P))==len(P)
    return P

def build():
    G={};B={};C=[];n=0
    for s,h,b in product(range(2),H,Q):
        if h==b:continue
        row=[]
        for a in Q:
            if a in (h,b):continue
            n+=1;G[s,h,b,a]=n;row.append(n)
        C.append(tuple(row));C.extend((-x,-y) for x,y in combinations(row,2))
    for s,e in product(range(2),range(3)):
        for c in D[e]:
            row=[]
            for b in D[e]:
                if b==c:continue
                n+=1;B[s,e,c,b]=n;row.append(n)
            C.extend(tuple(-v for v in x) for x in combinations(row,4))
    for s,a,c in product(range(2),Q,Q):
        for S in patterns(a,c):
            row=[]
            for e,b in S:
                h,k=E[e];row.extend((-B[s,e,c,b],G[s,h,b,a],G[s,k,b,a]))
            C.append(tuple(dict.fromkeys(row)))
    for b,d in product(Q,repeat=2):
        for S in patterns(b,d):C.append(tuple(B[s,e,c,x] for e,c in S for s,x in enumerate((b,d))))
    assert n==588 and len(C)==89526
    return G,B,C

# SAT-found but independently verified one-sided prefix table. 9 denotes an invalid view.
PF='987861563498234303749454565'
PT='999999999973777387935667865955777525973777322933777323955111325953111345955777545893668562999999999397776546797000502797666866397000842893000802395666866797666566339886886339888743999999999579111747839888787779111707339888583839888583379000707'

def prefix_check():
    assert len(PF)==27 and len(PT)==243
    F={(h,b):int(PF[9*h+b]) for h,b in product(H,Q) if h!=b}
    T={(h,a,c):int(PT[81*h+9*a+c]) for h,a,c in product(H,Q,Q) if h not in (a,c)}
    assert all(v in Q and v not in k for k,v in F.items()) and all(v in Q and v not in k for k,v in T.items())
    rows=[];weight=0
    for e,(h,k) in enumerate(E):
        ms=[]
        for c in D[e]:
            S=[b for b in D[e] if b!=c and all(F[h,b]==a or F[k,b]==a or T[h,a,c]==b or T[k,a,c]==b for a in D[e] if a!=b)]
            assert len(S)<=3;ms.append(sum(1<<b for b in S));weight+=(1+(c<3))*len(S)
        rows.append(ms)
    assert rows==[[168,192,192,192,264,84,100],[168,386,386,386,168,272,168],[392,321,321,321,416,321,192]] and weight==66
    print('PREFIX WITNESS: weighted blockage',weight,'of 72; masks',rows)

def assign(a,c,S):
    hubs=[h for h in H if h not in (a,c)]
    for x in product(*[[b for b in Q if b not in (h,a,c)] for h in hubs]):
        g=dict(zip(hubs,x))
        if all(not S[e] or not (S[e]&~((1<<g[h])|(1<<g[k]))) for e,(h,k) in enumerate(E)):return g
    raise AssertionError((a,c,S))

def decode(G,B,C,log):
    yes={int(x) for l in Path(log).read_text().splitlines() if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
    assert all(any((v>0)==(abs(v) in yes) for v in row) for row in C)
    F={k[:-1]:k[-1] for k,v in G.items() if v in yes};BB={k for k,v in B.items() if v in yes};T={}
    for (s,h,b),a in F.items():T[(0,h,-1,b) if s==0 else (4,h,b,-1)]=a
    for s,a,c in product(range(2),Q,Q):
        S=[0]*3
        for e,(h,k) in enumerate(E):
            if a not in D[e] or c not in D[e]:continue
            for b in D[e]:
                if (s,e,c,b) in BB and a!=b and F[s,h,b]!=a and F[s,k,b]!=a:S[e]|=1<<b
        for h,v in assign(a,c,S).items():T[(1,h,a,c) if s==0 else (3,h,c,a)]=v
    for b,d in product(Q,repeat=2):
        S=[0]*3
        for e in range(3):
            if b not in D[e] or d not in D[e]:continue
            for c in D[e]:
                if c not in (b,d) and (0,e,c,b) not in BB and (1,e,c,d) not in BB:S[e]|=1<<c
        for h,v in assign(b,d,S).items():T[2,h,b,d]=v
    n=0
    for e,(h,k) in enumerate(E):
        for w in product(D[e],repeat=5):
            if any(w[i]==w[i+1] for i in range(4)):continue
            assert any(T[i,z,w[i-1] if i else -1,w[i+1] if i<4 else -1]==w[i] for i in range(5) for z in (h,k));n+=1
    assert n==27216
    print('LITERAL CHECK PASS',n)
    import json
    Path('triangle-witness.json').write_text(json.dumps({'q':9,'m':5,'edges':E,'table':[[list(k),v] for k,v in sorted(T.items())]},separators=(',',':'))+'\n')

if __name__=='__main__':
    prefix_check()
    for a,c in [(3,3),(3,4),(0,3),(0,0),(0,1)]:print('FORBIDDEN',a,c,dict(sorted(Counter(map(len,patterns(a,c))).items())))
    G,B,C=build();print('CNF',len(G),len(B),len(C))
    if len(sys.argv)>1:
        with open(sys.argv[1],'w') as f:
            print('p cnf 588',len(C),file=f)
            for row in C:print(*row,0,file=f)
    if len(sys.argv)>2:decode(G,B,C,sys.argv[2])
