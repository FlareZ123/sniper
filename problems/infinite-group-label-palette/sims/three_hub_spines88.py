#!/usr/bin/env python3
"""Finite transfer certificate for three-hub, three-port low spines.

Uses Agent14's bounded_width2.py low-degree rooted lower certificate.
Every state represents actual colorings of its rooted decoration; all
path lengths are handled by finite subset closure, not a graph-order scan.
Run: python three_hub_spines88.py [bounded_width2_d5.json]
Without an existing file, regenerate the low certificate with Agent14's Search.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations_with_replacement
from math import gcd
from pathlib import Path
import sys
import bounded_width2 as low

C = range(3)
O = [('O', z, par, m) for z, par, m in product((-2, 4), (0, 1), C)]

def pow2(g):
    return g > 0 and g & (g-1) == 0

def good(T,p):
    """Universal high-low compatibility for the entire affine lift."""
    q = tuple(p[(T[-1]+i)%3] for i in C)
    if T[0]=='O':
        _,z,par,_=T
        a=1-q[0]; b=z-q[1]+q[2]; g=gcd(a,b)
        return g==1 or (pow2(g) and (a%2 or (par-q[1])%2 or (par-q[2])%2))
    _,t,_=T
    a=t+1-q[1]; b=2*t+1-q[2]; g=gcd(a,b)
    return g==1 or (pow2(g) and ((t-q[0])%2 or a%2 or b%2))

def ports(T):
    return tuple(c for c in C if (c!=T[-1] if T[0]=='O' else c==T[-1]))

def ok(p,q):
    return gcd(*(a-b for a,b in zip(p,q)))==1

class Spines:
    def __init__(self,M,cert):
        self.M=M
        self.Rs=sorted((h,s,f) for (h,s),L in cert[0].items() for f in L)
        self.Ri={k:tuple(i for i,(h,s,f) in enumerate(self.Rs) if h+k<=5) for k in (1,2,3)}
        self.Pj=tuple(p for p in M.T if 3<=sum(p)<=5)
        self.IX={(p,c):i for i,(p,c) in enumerate(product(self.Pj,C))}
        self.V={(i,c,e):self.feasible(i,(c,e)) for i in self.Ri[2] for c,e in product(C,repeat=2)}
        self.W={i:tuple(tuple(1<<self.IX[p,c] for c in cc) for cc in product(C,repeat=3)
                        for p in self.feasible(i,cc)) for i in self.Ri[3]}
    @lru_cache(None)
    def feasible(self,i,cc):
        h,s,f=self.Rs[i]; k=len(cc); out=[]
        for n,(t,r) in enumerate(self.M.S[h]):
            p=self.M.T[t]
            if f>>n&1 and sum(p)==h+k and all(p[c]==r[c]+cc.count(c) for c in C):
                out.append(p)
        return tuple(out)
    @lru_cache(None)
    def start(self,T,i,cc=None):
        if cc is None: cc=ports(T)
        return frozenset((p,e) for c in cc for e in C for p in self.V[i,c,e] if good(T,p))
    @lru_cache(None)
    def step(self,S,i):
        return frozenset((p,e) for q,c in S for e in C for p in self.V[i,c,e] if ok(p,q))
    def accept(self,S,T,cc=None):
        if cc is None:cc=ports(T)
        return any(f in cc and good(T,p) for p,f in S)
    @lru_cache(None)
    def reachable(self,T,minimum):
        # Distinguish length categories explicitly: a state appearing at both
        # a short exceptional word and a longer word cannot hide the latter.
        roots={self.start(T,i) for i in self.Ri[2]}
        for _ in range(1,minimum): roots={self.step(S,i) for S in roots for i in self.Ri[2]}
        reached=set(roots);front=roots
        while front:
            nxt={self.step(S,i) for S in front for i in self.Ri[2]}-reached
            reached.update(nxt);front=nxt
        return frozenset(reached)
    def mask(self,T,S=None):
        return sum(1<<i for (p,c),i in self.IX.items()
                   if (good(T,p) and c in ports(T) if S is None else any(e==c and ok(p,q) for q,e in S)))
    def minimal_masks(self,T):
        A={self.mask(T,S) for S in self.reachable(T,1)}
        # Retain the direct arm separately, even if its mask equals one from
        # a non-direct arm. Monotonicity then applies within each category.
        return tuple([(self.mask(T),True)]+[(a,False) for a in sorted(A) if not any(a!=b and a&b==b for b in A)])
    def tri(self,masks,i):
        a,b,c=masks
        return any(a&x and b&y and c&z for x,y,z in self.W[i])
    def verify(self,t):
        Ts=O+[('E',t,m) for m in C]; stats=Counter()
        for T in Ts:
            for i,c in product(self.Ri[1],C):
                if T[0]=='O' and T[2]==0 and c==T[-1]:continue
                assert any(good(T,p) for p in self.feasible(i,(c,))),('private',T,i,c)
                stats['private']+=1
            for Q in Ts:
                if T[-1]==Q[-1]:continue
                # All two or more low spine vertices, all lengths.
                for S in self.reachable(T,2):
                    assert self.accept(S,Q),('pair-long',T,Q,S)
                    stats['pair-long']+=1
                for i in self.Ri[2]:
                    if self.accept(self.start(T,i),Q):
                        stats['pair-short']+=1;continue
                    h,s,_=self.Rs[i]
                    assert T[0]==Q[0]=='E' and h==2,('pair-short-obstruction',T,Q,i)
                    # At the predecessor cyclic marker, use a small-b port
                    # instead of bulk. Other endpoint remains bulk.
                    if (T[-1]+1)%3==Q[-1]:a,b=(T[-1]+2)%3,Q[-1]
                    else:a,b=T[-1],(Q[-1]+2)%3
                    assert any(good(T,p) and good(Q,p) for p in self.V[i,a,b]),('pair-repair',T,Q,i)
                    stats['pair-repair']+=1
            # Two stubs to one hub: a simple graph has >=2 spine vertices.
            for S in self.reachable(T,3):
                assert self.accept(S,T),('return-long',T,S)
                stats['return-long']+=1
            for i,j in product(self.Ri[2],repeat=2):
                S=self.step(self.start(T,i),j)
                if self.accept(S,T):stats['return-short']+=1;continue
                assert T[0]=='E' and self.Rs[i][0]==self.Rs[j][0]==0,('return-obstruction',T,i,j)
                assert self.accept(S,T,((T[-1]+2)%3,)),('return-repair',T,i,j)
                stats['return-repair']+=1
        MM={T:self.minimal_masks(T) for T in Ts}
        # Distinct markers correspond to distinct hubs. Same marker in this
        # loop means the SAME hub, and therefore at most one direct arm.
        for TT in combinations_with_replacement(Ts,3):
            if any(a[-1]==b[-1] and a!=b for a,b in combinations_with_replacement(TT,2)):continue
            for choices in product(*(MM[T] for T in TT)):
                ds=[T[-1] for T,(_,direct) in zip(TT,choices) if direct]
                if len(set(ds))!=len(ds):continue
                masks=tuple(a for a,_ in choices)
                for i in self.Ri[3]:
                    if self.tri(masks,i):stats['triple']+=1;continue
                    h=self.Rs[i][0]
                    assert len(ds)==3 and len(set(T[-1] for T in TT))==3,('triple-obstruction',TT,choices,i)
                    # A three-odd-hub cyclic direct core is ruled out by the
                    # K4 minor of a three-distinct-hub component. All-even
                    # triple components use the repeated-marker rule below.
                    assert (all(T[0]=='O' and T[2]==0 for T in TT) and h==2 or
                            all(T[0]=='E' for T in TT) and h==1),('triple-obstruction',TT,choices,i)
                    stats['triple-excluded']+=1
        # All three hubs are even and a component meets all three. Two
        # distinct hubs (the absent pair) get marker 0; singleton marker 2.
        TT=tuple(('E',t,m) for m in (0,0,2))
        for choices in product(*(MM[T] for T in TT)):
            masks=tuple(a for a,_ in choices)
            for i in self.Ri[3]:
                if self.tri(masks,i):stats['repeated-triple']+=1;continue
                assert t==2 and all(b for _,b in choices) and self.Rs[i][0]==1,('repeated-triple-obstruction',choices,i)
                # First absent-pair hub spends one small-b port; the other
                # absent-pair hub and singleton retain bulk.
                assert any(all(good(T,p) for T in TT) for p in self.feasible(i,(2,0,2))),('repeated-triple-repair',i)
                stats['repeated-triple-repair']+=1
        print('t',t,'root types',len(self.Rs),'reach sizes',[len(self.reachable(T,1)) for T in Ts],flush=True)
        print('PASS',dict(stats),'total',sum(stats.values()),flush=True)
        return stats

def main():
    M=low.Model(5)
    path=Path(sys.argv[1] if len(sys.argv)>1 else 'bounded_width2_d5.json')
    if not path.exists():low.save(low.Search(M).run(),str(path))
    cert=low.load(str(path));low.verify(M,cert)
    S=Spines(M,cert)
    for t in (2,8):S.verify(t)

if __name__=='__main__':main()
