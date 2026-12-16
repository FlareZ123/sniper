#!/usr/bin/env python3
"""Exact finite checks for the active-one lift-bit biased assignment.

Usage: python3 medial_lift_bias_agent6.py 4 8 16
Uses field() from the earlier standard-library quotient-center checker.
The asymptotic result is analytic, not inferred from these finite samples.
"""
from collections import Counter
from fractions import Fraction
from itertools import product, combinations
import random
import sys
from medial_quotient_centers_agent6 import field

def build(q, seed=61761, full_table=True):
    H=2*q
    M=field(q)
    X=list(product(range(H),repeat=3))
    zero=(0,0,0)
    sq=[M[v][v] for v in range(H)]
    fourth=[sq[sq[v]] for v in range(H)]
    cube=[M[v][sq[v]] for v in range(H)]
    def P(a,v):
        return M[a[0]][v]^M[a[1]][sq[v]]^M[a[2]][fourth[v]]
    def bit(a,v):
        return P(a,v)&1
    cand={d:tuple(v for v in range(1,H) if P(d,v)>>1==0)
          for d in X if d!=zero}
    kernels=Counter()
    histo=Counter()
    weights={v:Fraction(0) for v in range(1,H)}
    for d,vs in cand.items():
        assert len(vs) in (1,3,7)
        lam=tuple(P(d,v) for v in vs)
        assert all(x in (0,1) for x in lam)
        kernels[(vs,lam)]+=1
        histo[len(vs)]+=1
        # Representative f_a(v) = v&1, f_{a+d}=f_a+lambda.
        score=[(v&1)+((v&1)^l) for v,l in zip(vs,lam)]
        best=max(score)
        winners=[v for v,s in zip(vs,score) if s==best]
        assert all((v&1)==int(any(w&1 for w in vs)) for v in winners)
        for v in winners:
            weights[v]+=Fraction(1,len(winners))
    mult={1:{},3:{},7:{}}
    for (vs,lam),n in kernels.items():
        j=len(vs)
        assert all(x^y in set(vs)|{0} for x in vs for y in vs)
        flag=bool(any(lam))
        if j==3:
            assert n==(H//2+2 if flag else 3*H//4)
        if j==7:
            assert flag and n==1
        if flag in mult[j]:
            assert n==mult[j][flag]
        else:
            mult[j][flag]=n
    assert histo[7]==(H-1)*(H-2)*(H-4)//24
    assert histo[3]==(H-1)*(H-2)//6*(9*H//4+6)
    assert histo[1]+histo[3]+histo[7]==H**3-1
    assert len(set(weights[v] for v in range(1,H,2)))==1
    assert len(set(weights[v] for v in range(2,H,2)))==1
    high,low=weights[1],weights[2]
    def inactive_probability(j):
        r=Fraction(1)
        for i in range(j):
            r*=Fraction(H//2-2**i,H-2**i)
        return r
    active=sum(histo[2**j-1]*(1-inactive_probability(j)) for j in (1,2,3))
    assert high*Fraction(H,2)==active
    assert high*(H//2)+low*(H//2-1)==H**3-1
    print("q",q,"kernel counts",dict(sorted(histo.items())),
          "multiplicities",mult,"active weight/Q^2",high/H**2,
          "inactive weight/Q^2",low/H**2)
    if not full_table:
        return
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
    rng=random.Random(seed+q)
    A=[a for a in X if any(bit(a,v) for v in range(1,H)) and rng.randrange(5000)<493]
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
            scores=[bit(a,v)+bit(b,v) for v in cand[d]]
            best=max(scores)
            v=rng.choice([v for v,s in zip(cand[d],scores) if s==best])
            p=(v,(P(a,v)^cube[v])>>1)
            assert p==(v,(P(b,v)^cube[v])>>1)
            z=(1,*p)
            bb=(0,*b)
            table[aa][bb]=table[bb][aa]=z
            h_counts[a][p]+=1
            h_counts[b][p]+=1
        for b in lines:
            if rng.randrange(100)<23:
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
    L=max((n for a,d in h_counts.items() for (v,z),n in d.items() if not bit(a,v)),default=0)
    U=max(L,max((n for a,d in h_counts.items() for (v,z),n in d.items() if bit(a,v)),default=0))
    for a,b in combinations(A,2):
        d=tuple(x^y for x,y in zip(a,b))
        if len(cand[d])==7:
            both=sum(bit(a,v)==bit(b,v)==1 for v in cand[d])
            assert both<=2
        assert overlap(h_counts[a],h_counts[b])<=max(2*U+5*L,3*U)
    C=max(v for d in normal_counts.values() for v in d.values())
    J=max(len(private_sets[a]&private_sets[b]) for a,b in combinations(A,2))
    E=max(len(set(centers[a])&set(centers[b])) for a,b in combinations(A,2))
    T=max(v for d in center_uses.values() for v in d.values())
    aa_bound=max(2*U+5*L,3*U)+J+E*T+4*k*k*q+36*k*q+4*q+2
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
    theta,p=Fraction(493,5000),Fraction(23,100)
    active=Fraction(7,12)/2+Fraction(3,8)*Fraction(3,4)+Fraction(1,24)*Fraction(7,8)
    assert active==Fraction(39,64)
    high,low=2*active,2*(1-active)
    assert (high,low)==(Fraction(39,32),Fraction(25,32))
    assert 4*(2*high+5*low)==Fraction(203,8)
    terms=(Fraction(203,8)*theta+2*p*p,(Fraction(263,8)-28*p)*theta,2+8*(1-p)*theta)
    assert terms==(Fraction(104311,40000),Fraction(2606491,1000000),Fraction(162961,62500))
    d=max(terms)**3/(8*theta)**2
    assert d==Fraction(1134985535032231,39821148160000)
    assert d<Fraction(153,50)**3<Fraction(161,50)**3
    print("exact coefficient cube",d,"< (153/50)^3")

if __name__=="__main__":
    scalar()
    for q in map(int,sys.argv[1:] or ["4","8","16"]):
        build(q,full_table=q<=8)
