#!/usr/bin/env python3
"""Exact finite diagnostics for fresh-palette leaf extension. No external dependencies."""
from collections import Counter, defaultdict
from itertools import permutations, product
from fractions import Fraction
from math import comb
import random

# Edge dictionary uses (u,v) for oriented graphs; sorted endpoints otherwise.
def graph(colors, edges, directed=False):
    return tuple(colors), {(a,b) if directed else tuple(sorted((a,b))):l for a,b,l in edges}, directed

def emb(P,H):
    pc,pe,ori=P; hc,he,ori2=H; assert ori==ori2
    choices=[[v for v,c in enumerate(hc) if c==a] for a in pc]
    order=sorted(range(len(pc)),key=lambda x:(len(choices[x]),-sum(x in e for e in pe)))
    f={}; used=set()
    def rec(t):
        if t==len(order): yield tuple(f[x] for x in range(len(pc))); return
        x=order[t]
        for v in choices[x]:
            if v in used: continue
            f[x]=v
            if all(he.get((f[a],f[b]) if ori else tuple(sorted((f[a],f[b]))))==l
                   for (a,b),l in pe.items() if a in f and b in f):
                used.add(v); yield from rec(t+1); used.remove(v)
            del f[x]
    yield from rec(0)

def copy_key(P,f):
    _,pe,ori=P
    return tuple(sorted(f)),tuple(sorted(((f[a],f[b]) if ori else tuple(sorted((f[a],f[b]))),l) for (a,b),l in pe.items()))

def copies(P,H):
    return {copy_key(P,f) for f in emb(P,H)}

def signature(S,parent,color,label,out):
    return (color,S[0][parent],label,out if S[2] else False)

def extend_pattern(S, groups):
    c,e,ori=S; cs=list(c); es=[(a,b,l) for (a,b),l in e.items()]; profiles=Counter()
    for p,color,label,out,r in groups:
        sig=signature(S,p,color,label,out); profiles[sig,p]+=r
        for _ in range(r):
            z=len(cs);cs.append(color);es.append((p,z,label) if out or not ori else (z,p,label))
    return graph(cs,es,ori),profiles

def orbit_profiles(S,profs,f):
    return {tuple(sorted((sig,f[a[p]],r) for (sig,p),r in profs.items())) for a in emb(S,S)}

def extend_host(S,H,groups,buckets,d,seed):
    F,profs=extend_pattern(S,groups); hc,he,ori=H
    ss={copy_key(S,f):f for f in emb(S,H)}
    T=len(ss); assert T
    old=Counter(v for X in ss for v in X[0]); W=Counter(); M=None
    for f in ss.values():
        ps=orbit_profiles(S,profs,f)
        if M is None: M=len(ps)
        assert len(ps)==M
        for profile in ps:
            used=set()
            for sig,v,r in profile:
                b=buckets[sig,v]; assert (sig,b) not in used, 'bucket collision'
                used.add((sig,b)); W[sig,v]+=r
    # W stores M times the orbit-averaged weights. Each row has exactly d neighbors.
    es=[(a,b,l) for (a,b),l in he.items()]; cs=list(hc); leaves=[]; rng=random.Random(seed)
    cells=defaultdict(list)
    for (sig,v),b in buckets.items(): cells[sig,b].append(v)
    for (sig,b),vs in sorted(cells.items()):
        if not sum(W[sig,v] for v in vs): continue
        for _ in range(d):
            # Arbitrary complementary pairs suffice for identities; allow zero-weight leaves here.
            A={v for v in vs if rng.randrange(2)}
            for B in (A,set(vs)-A):
                z=len(cs); cs.append(sig[0]); leaves.append((z,sig,B))
                for v in B: es.append((v,z,sig[2]) if sig[3] or not ori else (z,v,sig[2]))
    HH=graph(cs,es,ori)
    actual=copies(F,HH); D=Counter(v for X in actual for v in X[0]); C=1
    for r in profs.values(): C*=comb(d,r)
    assert len(actual)==T*M*C,(len(actual),T,M,C)
    for v in range(len(hc)): assert D[v]==M*C*old[v]
    for z,sig,B in leaves:
        assert D[z]*d==C*sum(W[sig,v] for v in B)
    assert sum(D.values())==len(F[0])*len(actual)
    return len(HH[0]),len(actual),len(ss),M,len(leaves)

def complete_blowup(S,ns):
    cs=[]; role=[]
    for i,n in enumerate(ns): cs.extend([S[0][i]]*n); role.extend([i]*n)
    es=[]
    for u,v in permutations(range(len(cs)),2):
        if not S[2] and u>v: continue
        key=(role[u],role[v]) if S[2] else tuple(sorted((role[u],role[v])))
        if key in S[1]: es.append((u,v,S[1][key]))
    return graph(cs,es,S[2]),role

def bucket_map(S,H,groups,role=None):
    sigs={signature(S,p,c,l,o) for p,c,l,o,r in groups}
    return {(sig,v):0 if role is None else role[v] for sig in sigs for v,c in enumerate(H[0]) if c==sig[1]}

def pairs(weights,d,forbidden=()):
    W=sum(weights); used=set(forbidden); s=0; result=[]
    for j,w in enumerate(weights):
        s+=w
        if 3*s<W or 12*s>5*W: continue
        if s in used or W-s in used: continue
        used.update((s,W-s));result.append(j+1)
        if len(result)==d: return result
    raise ValueError('insufficient central prefixes')

def test():
    cases=[]
    # Nontrivial S automorphism, one signature at two adjacent parents,
    # different edge colors/directions sharing the new vertex color.
    S=graph('aaa',[(0,1,'e'),(1,2,'e'),(0,2,'e')]);H,role=complete_blowup(S,[2,2,2]);
    cases.append((S,H,[(0,'b','f',True,1),(1,'b','f',True,2),(2,'b','g',True,1)],role,2))
    # Orbit of the specified parent is smaller than its whole actual color class.
    S=graph('aaa',[(0,1,'x'),(1,2,'y')]); H,role=complete_blowup(S,[2,2,2]);
    cases.append((S,H,[(0,'b','q',True,2),(1,'c','r',True,1)],None,2))
    # Directed signature differs by direction; two parent roles of same color.
    S=graph('aaa',[(0,1,'e'),(1,2,'e'),(2,0,'e')],True); H,role=complete_blowup(S,[2,2,1]);
    cases.append((S,H,[(0,'b','f',True,1),(1,'b','f',True,1),(2,'b','f',False,1)],role,2))
    # Noncore S, including embeddings where endpoints fold in projection.
    S=graph('aba',[(0,1,'e'),(1,2,'e')]);H,role=complete_blowup(S,[2,2,2]);
    cases.append((S,H,[(0,'c','f',True,1),(1,'d','g',True,2)],None,2))
    # One color shared across signatures, differentiated by parent color.
    cases.append((S,H,[(0,'c','f',True,1),(1,'c','f',True,1)],None,2))
    total=[0]*5
    for case in cases:
        S,H,groups,role,d=case
        for seed in range(3):
            a=extend_host(S,H,groups,bucket_map(S,H,groups,role),d,seed)
            total=[x+y for x,y in zip(total,a)]
    S,H,groups,role,d=cases[0]
    try: extend_host(S,H,groups,bucket_map(S,H,groups),d,0)
    except AssertionError as e: assert str(e)=='bucket collision'
    else: raise AssertionError('missing collision negative control')
    # Central-prefix selections with zeros, repeated weights, and existing forbidden values.
    rng=random.Random(81); ntests=0; nselected=0
    for n in (1000,2500,5000):
        for _ in range(20):
            ws=[rng.randrange(0,20) for _ in range(n)]; W=sum(ws); d=10
            forbid={rng.randrange(0,W+1) for _ in range(30)}
            ps=pairs(ws,d,forbid); sums=[sum(ws[:j]) for j in ps]
            assert all(3*s>=W and 12*s<=5*W for s in sums)
            vals=sums+[W-s for s in sums]; assert len(set(vals))==2*d and not set(vals)&forbid
            for v in range(n): assert sum((v<j)+(v>=j) for j in ps)==d
            ntests+=1;nselected+=2*d
    print('PASS',len(cases)*3,'literal host checks;',total,'[vertices,copies,seed copies,orbit sizes,new leaves];',ntests,'prefix systems;',nselected,'distinct selected weights; one bucket-collision negative control')

if __name__=='__main__': test()
