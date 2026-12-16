#!/usr/bin/env python3
"""Exact diagnostics for W6/q8 alternating-line multiplicity cut."""
from itertools import permutations
from random import Random
from collections import Counter

Q = tuple(range(8)); J = tuple(range(6))
T = tuple({(i-1)%6, i, (i+1)%6} for i in J)

def check(g):
    z = C = D = B = L = U0 = M = O = 0
    occ = Counter()
    alt = Counter()
    for h in Q:
        S = set(Q)-{h}
        for a,b in permutations(sorted(S),2):
            w = tuple(a if j%2==0 else b for j in J)
            H = {j for j in J if g[h,j,w[(j-1)%6],w[(j+1)%6]] == w[j]}
            z += not H
            alt[w] += int(not H)
            base = 0
            for i in J:
                c,t = w[i],w[(i-1)%6]
                P = {x for x in S-{c,t} if g[h,(i-1)%6,c,x] == t}
                R = {x for x in S-{c,t} if g[h,(i+1)%6,x,c] == t}
                u,v = max(0,len(P)-1),max(0,len(R)-1)
                D += u+v
                if not H <= T[i]:
                    U0 += u+v
                    continue
                d = int(bool(H & (T[i]-{i})))
                A = {c} if d else set()
                K = {g[h,i,t,t]}
                union = P|R|A|K
                m = int(not P)+int(not R)
                o = len(P)+len(R)+d+1-len(union)
                l = 6-len(union)
                assert l == 3-d-u-v+m+o
                base += 3-d
                M += m; O += o; L += l
                for x in S-{t}:
                    ww = w[:i]+(x,)+w[i+1:]
                    lost = all(g[h,j,ww[(j-1)%6],ww[(j+1)%6]] != ww[j] for j in J)
                    assert lost == (x not in union)
                    if lost and x != c:
                        occ[ww] += 1
            corr = base+7*len(H)-14-4*int(not H)
            assert corr >= 0
            assert (corr==0) == (len(H)<=1 or (len(H)==2 and any((j+3)%6 in H for j in H)))
            C += corr; B += base
    # Independent row/column defect census.
    D2 = 0
    for h in Q:
        S = set(Q)-{h}
        for j in J:
            for a in S:
                for reverse in [False,True]:
                    counts=Counter(g[h,j,x,a] if reverse else g[h,j,a,x] for x in S-{a})
                    D2 += sum(max(0,n-1) for n in counts.values())
    assert D==D2
    assert B==2352+4*z+C
    assert L+D==B+U0+M+O
    assert z==sum(alt.values())
    assert L==sum(occ.values())+6*z
    # One-site nontrivial perturbations of 56 alternating words are all distinct.
    domain = set()
    for a,b in permutations(Q,2):
        w=tuple(a if j%2==0 else b for j in J)
        for i in J:
            for x in set(Q)-{a,b}:
                ww=w[:i]+(x,)+w[i+1:]
                assert ww not in domain
                domain.add(ww)
    assert len(domain)==2016 and set(occ)<=domain
    E=sum(max(0,t-1) for t in occ.values())
    F=sum(t*(t-1)//2 for t in occ.values())
    A=sum(t*(t-1)//2 for t in alt.values())
    assert L<=2016+6*z+E
    assert D+2*z+E>=336+C+U0+M+O
    assert D+F+2*A>=224+C+U0+M+O
    return D,z,C,U0,M,O,E,F,A

def make(seed, mode):
    rng=Random(seed); g={}
    for h in Q:
        S=sorted(set(Q)-{h})
        for j in J:
            perm=S[:]; rng.shuffle(perm); idx={x:i for i,x in enumerate(perm)}
            for a in S:
                for b in S:
                    if a==b:
                        if mode=='single':
                            # Each ordered two-colour alternating word has exactly one hit.
                            shift=j+1 if j%2==0 else -(j+1)
                            g[h,j,a,b]=S[(S.index(a)+shift)%7]
                        else: g[h,j,a,b]=rng.choice(sorted(set(S)-{a}))
                    elif mode in ('latin','near','single'):
                        g[h,j,a,b]=perm[(4*(idx[a]+idx[b]))%7]
                        if mode=='near' and rng.randrange(5)==0:
                            g[h,j,a,b]=rng.choice(sorted(set(S)-{a,b}))
                    else: g[h,j,a,b]=rng.choice(sorted(set(S)-{a,b}))
    return g

if __name__=='__main__':
    for mode in ('latin','near','single','random'):
        rows=[check(make(seed,mode)) for seed in range(10)]
        print(mode,len(rows),'min',tuple(map(min,zip(*rows))),'max',tuple(map(max,zip(*rows))))
    print('PASS: 40 table families; exact multiplicity, hit-mask, line and pair-failure identities')
