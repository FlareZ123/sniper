#!/usr/bin/env python3
"""One nonsingleton block in an odd cyclic quotient: local band reduction."""
from rank_access22 import Literal, tournament, transitive, substitute, random_tree, BAD, reachable
from itertools import combinations
import random,argparse

def layer(r,m):
    p=[x for x in range(-r,r+1) if x];q=2*r+1
    S=[s for s in combinations(p,m) if max((0,)+s)-min((0,)+s)<=r]
    ss=set(S);g={s:[] for s in S};h={s:[] for s in S}
    for s in S:
        for x in s:
            for y in p:
                if y in s or not 1<=(y-x)%q<=r:continue
                t=tuple(sorted((set(s)-{x})|{y}))
                if t in ss:g[s].append(t);h[t].append(s)
    return S,g,h

def formula(B,r,k):
    if k>B.cap+r:return False
    if k<=r+1:return True
    lo=k-r;hi=min(B.cap,k)
    return lo<hi and B.strong(lo,hi)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=200);a=ap.parse_args();rng=random.Random(22205)
    count=0
    for r in range(1,9):
        for m in range(r+1):
            S,g,h=layer(r,m)
            if m<r:assert len(reachable(g,[S[0]]))==len(S)==len(reachable(h,[S[0]])),(r,m)
            else:
                assert len(S)==r+1
                for i in range(r+1):
                    s=tuple(range(-i,0))+tuple(range(1,r-i+1));t=tuple(range(-i-1,0))+tuple(range(1,r-i))
                    assert set(g[s])==({t} if i<r else set()),(r,s,g[s],t)
            count+=len(S)
    ncases=0
    for i in range(a.trials):
        r=rng.randint(1,4);n=rng.randint(2,min(7,14-2*r));B=rng.choice([BAD,random_tree(n,rng)[0],tournament(n,rng.randrange(1<<(n*(n-1)//2)))])
        b=Literal(B);T=Literal(substitute([B]+[transitive(1)]*(2*r),True))
        for k in range(T.cap+2):
            assert formula(b,r,k)==T.strong(k),(r,n,b.cap,k,B,formula(b,r,k),T.strong(k));ncases+=1
    print('PASS',count,'literal singleton-layer states;',ncases,'one-nonsingleton fixed-rank tests')
if __name__=='__main__':main()
