#!/usr/bin/env python3
"""Exact diagnostics of commuting Ferrers boundary operators and joint spectrum."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from math import prod
import argparse

def shapes_up(s):
    for i in range(len(s)+1):
        if i==0 or i==len(s) or s[i]<s[i-1]:
            if i==len(s):
                yield s+(1,), -i
            else:
                yield s[:i]+(s[i]+1,)+s[i+1:],s[i]-i

def shapes_down(s):
    for i,a in enumerate(s):
        if i==len(s)-1 or a>s[i+1]:
            t=s[:i]+(a-1,)+s[i+1:]
            yield tuple(x for x in t if x),a-1-i

def paths(h):
    steps=[];j=0
    for i,a in enumerate(h):
        while j<a:
            steps.append(('B',j));j+=1
        steps.append(('A',i))
    return steps

def spectra(h,weights):
    d=len(h);cur=[((),0)]
    for kind,k in paths(h):
        f=shapes_up if kind=='B' else shapes_down
        w=weights[(kind,k)]
        cur=[(t,v+w*c) for s,v in cur for t,c in f(s)]
    assert all(not s for s,v in cur)
    return Counter(v for s,v in cur)

def check(h,exact_charpoly=False):
    d=len(h); pp=[s for s in permutations(range(1,d+1)) if all(x<=a for x,a in zip(s,h))]
    ids={s:k for k,s in enumerate(pp)};n=len(pp)
    assert n==prod(a-i for i,a in enumerate(h))
    K=[];A={}; B={}
    i=j=0
    def swap(s,u,v):
        q=list(s);q[u],q[v]=q[v],q[u];return ids[tuple(q)]
    def boundary(i,j):
        return [set(swap(s,u,v) for u,v in combinations([k for k in range(i,d) if s[k]<=j],2)) for s in pp]
    K.append(boundary(i,j))
    for kind,k in paths(h):
        if kind=='B':
            j+=1;t=boundary(i,j);B[k]=[u-v for u,v in zip(t,K[-1])]
            assert all(v<=u for u,v in zip(t,K[-1]))
        else:
            i+=1;t=boundary(i,j);A[k]=[u-v for u,v in zip(K[-1],t)]
            assert all(v<=u for u,v in zip(K[-1],t))
        K.append(t)
    assert i==j==d
    for z,s in enumerate(pp):
        ar=[set() for _ in h];br=[set() for _ in h]
        for u,v in combinations(range(d),2):
            if s[v]<=h[u]:
                w=swap(s,u,v);ar[u].add(w);br[max(s[u],s[v])-1].add(w)
        assert all(ar[k]==A[k][z] and br[k]==B[k][z] for k in range(d))
    for X,Y in combinations(K,2):
        for z in range(n):
            assert Counter(w for u in X[z] for w in Y[u])==Counter(w for u in Y[z] for w in X[u]),(h,z)
    # Distinct bounded joint tuples map injectively to a balanced-radix sum.
    base=2*d+1
    weights={(k,i):base**(i+(d if k=='B' else 0)) for k in ('A','B') for i in range(d)}
    sp=spectra(h,weights)
    assert sum(sp.values())==n
    if n>1:
        steps=paths(h);r=[0]
        for k,i in steps:r.append(r[-1]+(1 if k=='B' else -1))
        for seed in range(4):
            ww={(k,i):((seed+1)*(i+1)+(0 if k=='A' else 3*seed))%7 for k,i in steps}
            degree=sum(ww[e]*(max(r[t],r[t+1])-1) for t,e in enumerate(steps))
            ev=spectra(h,ww)
            truegap=degree-sorted(ev.elements(),reverse=True)[1]
            costs=[r[s+1]*ww[steps[s]]+sum(ww[e] for e in steps[s+1:t])+r[t]*ww[steps[t]]
                   for s,e in enumerate(steps) if e[0]=='B'
                   for t in range(s+1,len(steps)) if steps[t][0]=='A' and min(r[s+1:t+1])>=2]
            assert truegap==min(costs),(h,seed,truegap,costs)
    if exact_charpoly:
        import sympy as spm
        M=spm.zeros(n)
        for k,ops in [('A',A),('B',B)]:
            for i,X in ops.items():
                for z,ns in enumerate(X):
                    for w in ns:M[z,w]+=weights[(k,i)]
        # Construct the exact polynomial from predicted joint spectrum.
        z=spm.Symbol('z'); p=spm.Poly(1,z)
        for a,b in sp.items():p*=spm.Poly(z-a,z)**b
        assert p.all_coeffs()==M.charpoly(z).all_coeffs(),h
    return n,len(K)*(len(K)-1)//2*n

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--d',type=int,default=6);ap.add_argument('--charpoly-d',type=int,default=4);a=ap.parse_args()
    for d in range(1,a.d+1):
        boards=placements=checks=0
        for h in combinations_with_replacement(range(1,d+1),d):
            if any(v<i+1 for i,v in enumerate(h)):continue
            p,c=check(h,d<=a.charpoly_d);boards+=1;placements+=p;checks+=c
        print(f'd={d} boards={boards} placements={placements} commutation_rows={checks} exact_charpoly={d<=a.charpoly_d}',flush=True)
