#!/usr/bin/env python3
"""Independent exact diagnostics for Agent63's one-arm minimax theorem.
No external packages; the manuscript's proofs are analytic.
Vertices in the promised input family are ordered R_0,L_0,R_1,L_1,... .
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations


def literal_deck(k, d):
    r = 2*k+1
    bits = [j % 2 for j in range(r)]
    if d is not None:
        bits[d] ^= 1
        bits[d+1] ^= 1
    w = [z for a in bits for z in (a, 1-a)]
    m = len(w)
    prefix = [0]
    for z in w:
        prefix.append(prefix[-1]+z)
    out = Counter({(1,0): 1, (1,1): 1, (2,1): 1})  # arm-only intervals
    # Root-containing sets: root x, retained arm prefix with 0,1,1 y's.
    for h, y in enumerate((0,1,1)):
        out[1+h+m, y+prefix[-1]] += 1
    for a in range(m):
        for b in range(a+1,m+1):
            s, y = b-a, prefix[b]-prefix[a]
            out[s,y] += 1
            for h, u in enumerate((0,1,1)):
                out[1+h+m-s, u+prefix[-1]-y] += 1
    return out


def mul(A,B):
    C=Counter()
    for (i,j),a in A.items():
        for (u,v),b in B.items():
            C[i+u,j+v]+=a*b
    return {xy:c for xy,c in C.items() if c}


def add(*As):
    C=Counter()
    for A in As:C.update(A)
    return {xy:c for xy,c in C.items() if c}


def kernels():
    # keys: (total degree, y-degree); x=(1,0), y=(1,1), Z=(2,1).
    g={(1,1):1,(1,0):-1}; b={(0,0):1,(1,0):1}; z={(2,1):1}
    M=mul(mul(z,g),mul(b,b))
    N=mul(mul(b,g),{(3,2):1,(2,1):1,(1,0):1,(1,1):-1})
    return M,N


def sigs(k, literal=False):
    H=2*k
    M,N=kernels()
    out=[]; C=None
    for d in range(H):
        delta=Counter()
        for e,K in ((d,M),(H-1-d,N)):
            for (s,y),c in K.items():delta[s+2*e,y+e]+=(-1)**d*c
        delta={xy:c for xy,c in delta.items() if c}
        if literal:
            actual=add(literal_deck(k,d),{xy:-c for xy,c in delta.items()})
            if C is None:C=actual
            assert C==actual,(k,d)
        out.append(delta)
    def d_of(v):return v//2 if v%2 else H-1-v//2
    signatures=[]
    for s in range(1,4*k+6):
        row=[]
        for v in range(H):
            row.append(tuple(sorted((y,c) for (a,y),c in out[d_of(v)].items() if a==s)))
        signatures.append(tuple(row))
    return signatures


def partition_data(k, literal=False):
    H=2*k; rows=sigs(k,literal)
    E={}; O={}; other=[]
    for row in rows:
        supp=tuple(i for i,x in enumerate(row) if x)
        classes=defaultdict(set)
        for i in supp:classes[row[i]].add(i)
        if len(supp)==3:
            assert len(classes)==3 and supp==tuple(range(supp[0],supp[0]+3)),(k,supp)
            E[supp[0]]=row
        elif len(supp)==4:
            j=supp[0]
            assert j%2==0 and supp==tuple(range(j,j+4))
            assert set(map(frozenset,classes.values()))=={frozenset((j,j+3)),frozenset((j+1,j+2))}
            O[j//2]=row
        else:
            assert len(supp)<=2
            other.append(row)
        assert len(set(row))<=4
    assert set(E)==set(range(max(0,H-2)))
    assert set(O)==set(range(k-1))
    return E,O,rows


def support(row):return {i for i,x in enumerate(row) if x}


def check_adaptive(k,E,O):
    H=2*k
    if k==1:return 0
    t=k//2
    if k%2==0:
        blocks=[set(range(4*j,4*j+4)) for j in range(t)]
        for j in range(t):assert support(O[2*j])==blocks[j]
        return 1
    # R_i=2i,L_i=2i+1. Each tuple: unmatched cell, special edge,
    # E start, common guess, exactly two misses.
    cases=[]
    for i in range(t):
        u=2*i+2; j=2*i
        cases.append((u,j,2*j,2*u+1,{2*(2*i+1)+1,2*u}))
        u=2*i; j=2*i+1
        cases.append((u,j,2*j+1,2*u,{2*(2*i+1),2*u+1}))
    cases.append((0,2*t-1,2*(2*t-1),1,{0,4*t+1}))
    misses=Counter()
    for u,j,start,guess,miss in cases:
        edges=list(range(0,u,2))+list(range(u+1,k-1,2))
        assert j in edges and len(edges)==t
        blocks=[support(O[e]) for e in edges if e!=j]
        assert len(support(E[start]))==3 and guess//2==u
        blocks.append(support(E[start])|{guess})
        assert all(len(b)==4 for b in blocks)
        union=set().union(*blocks)
        assert len(union)==4*t and set(range(H))-union==miss
        misses.update(miss)
    assert set(misses)==set(range(H)) and set(misses.values())=={1}
    # Subsampling q blocks from t preserves exact marginal q/t.
    for q in range(1,t+1):assert F(q,t)*F(k-1,k)==F(2*q,k)
    return len(cases)


def check_fixed(k,E):
    H=2*k;m,r=divmod(H,3)
    if m==0:return 0
    N=[sum(i%3==a for i in range(H)) for a in range(3)]
    gaps=range(m+1) if r else range(1)
    occup=Counter()
    for j in gaps:
        starts=[3*i for i in range(j)]+[3*i+r for i in range(j,m)]
        if r==0:starts=[3*i for i in range(m)]
        blocks=[support(E[s]) for s in starts]
        assert all(len(b)==3 for b in blocks)
        U=set().union(*blocks)
        assert len(U)==3*m and set(range(H))-U==set(range(3*j,3*j+r))
        occup.update(U)
    for i in range(H):assert F(occup[i],len(gaps))==F(m,N[i%3])
    for q in range(m+1):
        p=min(F(1),F(3*q+1,H),F(2*q+1,H-m))
        if r==0 and q==m:assert p==1;continue
        base=[F(q,n) for n in N]
        if p>=max(base):g=[N[a]*p-q for a in range(3)]
        else:
            assert r==2 and q>F(m,2)
            g=[F(1,2),F(1,2),F(0)]
        assert sum(g)==1 and min(g)>=0
        for a in range(3):
            assert not g[a] or N[a]>q
            assert base[a]+g[a]/N[a]>=p
        assert min(base[a]+g[a]/N[a] for a in range(3))==p
    return len(gaps)


def check_dual(k,rows):
    H=2*k;S={i for i in range(H) if i%3!=2}
    # Use designated common responses, not normalized class IDs.
    unique=list(dict.fromkeys(rows))
    # Deduplicate equal response partitions, including mirrored O queries.
    def norm(row):
        ids={};return tuple(ids.setdefault(x,len(ids)) for x in row)
    dedup={norm(row):row for row in unique};rows=list(dedup.values())
    tested=0
    for q in range(min(len(rows),5)+1):
        for qs in combinations(rows,q):
            assert len(set(zip(*qs)))<=3*q+1 if qs else True
            if qs:assert len({tuple(row[i] for row in qs) for i in S})<=2*q+1
            tested+=1
    return tested


def main():
    literals=cases=tilings=dual=0
    for k in range(1,81):
        E,O,rows=partition_data(k,literal=k<=30)
        if k<=30:literals+=2*k
        cases+=check_adaptive(k,E,O)
        tilings+=check_fixed(k,E)
        if k<=6:dual+=check_dual(k,rows)
    print(f'PASS {literals} literal deck comparisons; {cases} adaptive matching plans; {tilings} fixed tilings; {dual} exact query-set dual diagnostics.')

if __name__=='__main__':main()
