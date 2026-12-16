#!/usr/bin/env python3
"""Finite diagnostics for the quotient-field/private-center construction.

Standard library only. This checks exact field, Hall allocation, line and
operation/histogram identities. Random finite samples are not the asymptotic
existence proof. Usage: python3 medial_quotient_centers_agent6.py 4 8
"""
from collections import Counter, deque
from fractions import Fraction
from itertools import product, combinations
import random
import sys

# Primitive/irreducible binary polynomials for K of size 2q=2^m.
MODS = {2: 0b111, 3: 0b1011, 4: 0b10011, 5: 0b100101,
        6: 0b1000011, 7: 0b10000011}

def field(q):
    h = 2*q
    m = h.bit_length()-1
    assert h == 1 << m and m in MODS
    f = MODS[m]
    def mul(x,y):
        z=0
        while y:
            if y&1: z ^= x
            y >>= 1
            x <<= 1
            if x&h: x ^= f
        return z
    M=[[mul(x,y) for y in range(h)] for x in range(h)]
    assert all(len(set(M[x]))==h for x in range(1,h))
    return M

def build(q, seed=61037, full_table=True):
    H=2*q
    M=field(q)
    X=list(product(range(H),repeat=3))
    zero=(0,0,0)
    # Quotient by additive {0,1}; coset representative index x>>1.
    sq=[M[v][v] for v in range(H)]
    fourth=[sq[sq[v]] for v in range(H)]
    cube=[M[v][sq[v]] for v in range(H)]
    def P(a,v):
        return M[a[0]][v]^M[a[1]][sq[v]]^M[a[2]][fourth[v]]
    cand={d:tuple(v for v in range(1,H) if P(d,v)>>1==0)
          for d in X if d!=zero}
    assert all(len(vs) in (1,3,7) for vs in cand.values())
    L=H*H+H+1
    # Grouped augmenting paths through candidate color vertices, preserving
    # every literal difference-vector assignment.
    buckets={v:set() for v in range(1,H)}
    assignment={}
    for d,vs in cand.items():
        parent={v:(None,d) for v in vs}
        queue=deque(vs)
        end=None
        while queue:
            v=queue.popleft()
            if len(buckets[v]) < L:
                end=v
                break
            for old in sorted(buckets[v]):
                for w in cand[old]:
                    if w not in parent:
                        parent[w]=(v,old)
                        queue.append(w)
        assert end is not None
        v=end
        while True:
            prev,old=parent[v]
            buckets[v].add(old)
            assignment[old]=v
            if prev is None: break
            buckets[prev].remove(old)
            v=prev
    assert len(assignment)==H**3-1
    assert all(len(z)==L for z in buckets.values())
    assert all(v in cand[d] for d,v in assignment.items())

    lines=list(product(range(H),range(q)))
    def line(s,u):
        return {(v,(M[s][v]>>1)^u) for v in range(H)}
    pts={b:line(*b) for b in lines}
    def private(b):
        s,u=b
        return s,(sq[s]>>1)^u
    assert len(set(map(private,lines)))==len(lines)
    assert all(private(b) in pts[b] for b in lines)
    assert all(len(pts[b]&pts[c])==(0 if b[0]==c[0] else 2)
               for b,c in combinations(lines,2))
    print("q",q,"differences",len(cand),"load",L,
          "kernel sizes",dict(sorted(Counter(map(len,cand.values())).items())))
    if not full_table:
        return

    rng=random.Random(seed+q)
    A=[a for a in X if rng.randrange(1000)<93]
    assert len(A)>1
    k=max(2, next(i for i in range(1,H+1) if i**8>=q))
    centers={a:[(s,rng.randrange(q)) for s in rng.sample(range(H),k)] for a in A}
    star=(2,)
    # tagged tuples for disjoint sets: A=(0,a1,a2,a3), B=(1,s,u), star=(2,)
    AA=[(0,*a) for a in A]
    BB=[(1,*b) for b in lines]
    S=AA+BB+[star]
    table={a:{} for a in S}
    private_sets={a:set() for a in A}
    reg_counts={a:Counter() for a in A}
    normal_counts={b:Counter() for b in lines}
    h_counts={a:Counter() for a in A}
    center_uses={a:Counter() for a in A}
    for i,a in enumerate(A):
        aa=(0,*a)
        table[aa][aa]=star
        table[aa][star]=table[star][aa]=star
        for b in A[i+1:]:
            d=tuple(x^y for x,y in zip(a,b))
            v=assignment[d]
            p=(v,(P(a,v)^cube[v])>>1)
            assert p==(v,(P(b,v)^cube[v])>>1)
            z=(1,*p)
            bb=(0,*b)
            table[aa][bb]=table[bb][aa]=z
            h_counts[a][p]+=1
            h_counts[b][p]+=1
        for b in lines:
            if rng.randrange(50)<7:
                p=private(b)
                private_sets[a].add(p)
            else:
                c=rng.choice([c for c in centers[a] if c[0]!=b[0]])
                # Exact two intersections; no division code required.
                p=rng.choice(sorted(pts[b]&pts[c]))
                reg_counts[a][p]+=1
                normal_counts[b][p]+=1
                center_uses[a][c]+=1
            z=(1,*p); bb=(1,*b)
            table[aa][bb]=table[bb][aa]=z
    for b in BB+[star]:
        for c in BB+[star]:
            table[b][c]=star
    assert all(set(table[a])==set(S) for a in S)
    assert all(table[a][b]==table[b][a] for a in S for b in S)
    assert all(z[0] in (1,2) for row in table.values() for z in row.values())
    assert all(table[b][c]==star for b in BB+[star] for c in BB+[star])
    hist={a:Counter(table[a].values()) for a in S}
    def overlap(a,b):
        return sum(min(v,b.get(z,0)) for z,v in a.items())
    # Exact per-row h/support and mixed decomposition.
    for a in A:
        g={(v,(P(a,v)^cube[v])>>1) for v in range(1,H)}
        assert set(h_counts[a])<=g
        assert all(len(g & pts[b])<=8 for b in lines)
        assert all(v<=H for v in reg_counts[a].values())
        expected=Counter({star:2})
        for d in (h_counts[a],reg_counts[a],Counter(private_sets[a])):
            expected.update({(1,*p):v for p,v in d.items()})
        assert hist[(0,*a)]==expected
    for b in lines:
        assert all(p in pts[b] for p in normal_counts[b])
        actual=hist[(1,*b)]
        expected=Counter({star:len(BB)+1})
        expected.update({(1,*p):v for p,v in normal_counts[b].items()})
        expected[(1,*private(b))]+=sum(private(b) in private_sets[a] for a in A)
        assert actual==+expected
    # Exact finite bounds in terms of actual maximum occupancies.
    U=max(v for d in h_counts.values() for v in d.values())
    C=max(v for d in normal_counts.values() for v in d.values())
    J=max(len(private_sets[a]&private_sets[b]) for a,b in combinations(A,2))
    E=max(len(set(centers[a])&set(centers[b])) for a,b in combinations(A,2))
    T=max(v for d in center_uses.values() for v in d.values())
    aa_bound=7*U+J+E*T+4*k*k*q+36*k*q+4*q+2
    ab_bound=max(U+7*C,8*C)+T+4*k*q+2*q+2
    bb_bound=len(BB)+1+2*C
    maxs=Counter()
    for a,b in combinations(S,2):
        o=overlap(hist[a],hist[b])
        # Exact literal forbidden input removal identity.
        ha=hist[a].copy(); hb=hist[b].copy()
        ha[table[a][b]]-=1; hb[table[b][a]]-=1
        assert overlap(ha,hb)==o-1
        pair="AA" if a[0]==b[0]==0 else "AB" if (a[0],b[0])==(0,1) else "BB" if a[0]==b[0]==1 else "star"
        maxs[pair]=max(maxs[pair],o)
        assert o <= {"AA":aa_bound,"AB":ab_bound,"BB":bb_bound,"star":len(BB)+1}[pair]
    print("sample",seed+q,"n",len(S),"A",len(A),"k",k,
          "R",max(maxs.values()),"pair maxima",dict(maxs),
          "finite envelope",aa_bound,ab_bound,bb_bound)

def scalar():
    theta,p=Fraction(93,1000),Fraction(7,50)
    terms=(28*theta+2*p*p,(32-28*p)*theta,2+8*(1-p)*theta)
    assert max(terms)==Fraction(1652,625)
    d=max(terms)**3/(8*theta)**2
    assert d==Fraction(4508479808,135140625)
    assert d<Fraction(161,50)**3<Fraction(125,2)
    print("exact coefficient cube",d,"< (161/50)^3 < 125/2")

if __name__=="__main__":
    scalar()
    for q in map(int,sys.argv[1:] or ["4","8"]):
        build(q,full_table=q<=8)
