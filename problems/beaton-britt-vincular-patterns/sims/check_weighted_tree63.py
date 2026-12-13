#!/usr/bin/env python3
"""Independent exact enumeration of new weighted Callan-tree identities.

Uses direct permutations and increasing parent arrays, not the recurrences
under test. A parent array has a unique allowed sibling order iff its child
subtree leaf-label intervals are disjoint at every vertex.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
import argparse


def avoids(p):
    n = len(p)
    return not any(p[j] < p[i] < p[i+1] < p[k]
                   for i in range(n-3) for j in range(i+2,n-1)
                   for k in range(j+1,n))


def permutation_data(n):
    for p in permutations(range(1,n+1)):
        if not avoids(p):
            continue
        asc = [y for x,y in zip(p,p[1:]) if x<y]
        u = min(asc)-1 if asc else n
        m=0
        maxima=[]
        for x in reversed(p):
            if x>m:
                maxima.append(x)
                m=x
        yield u,p[0],len(asc),maxima


def tree_data(n):
    for par in product(*(range(i) for i in range(1,n+1))):
        children=[[] for _ in range(n+1)]
        for i,v in enumerate(par,1):
            children[v].append(i)
        masks=[0]*(n+1)
        for v in range(n,-1,-1):
            if not children[v]:
                masks[v]=1<<v
            else:
                for w in children[v]:
                    masks[v]|=masks[w]
        # Child order is forced by the increasing leaf condition. Verify
        # disjoint intervals of leaf labels directly, independent of growth.
        valid=True
        for cs in children:
            cs.sort(key=lambda w: masks[w]&-masks[w])
            if any(masks[x].bit_length() > (masks[y]&-masks[y]).bit_length()-1
                   for x,y in zip(cs,cs[1:])):
                # Largest label of x >= smallest label of y is forbidden.
                valid=False
                break
        if not valid:
            continue
        leafmask=masks[0]
        leaves=[i for i in range(1,n+1) if leafmask>>i&1]
        eligible=[]
        branches=0
        for v,cs in enumerate(children):
            if len(cs)>=2:
                branches+=1
            elif len(cs)==1:
                first=next(i for i in leaves if i>v)
                if masks[v]>>first&1:
                    eligible.append(v)
        yield leaves[0],par[-1]+1,len(leaves)-1,len(children[0]),branches,eligible


def shift(c, k):
    return Counter({(a+k,e):v for (a,e),v in c.items()})


def sub(x,y):
    z=x.copy(); z.subtract(y)
    return {k:v for k,v in z.items() if v}


def plus(*xs):
    z=Counter()
    for x in xs:
        z.update(x)
    return z


def check(max_n):
    Ms={}
    for n in range(1,max_n+1):
        pc=defaultdict(Counter)
        tc=defaultdict(Counter)
        M=defaultdict(Counter)
        J=defaultdict(Counter)
        np=nt=0
        for u,p,asc,rm in permutation_data(n):
            np+=1
            for t in range(u+1):
                h=sum(v>t for v in rm)
                for q in range(p):
                    pc[t,q][h,asc]+=1
        for f,p,ell,d,branch,eligible in tree_data(n):
            nt+=1
            Q=[branch+sum(v>=t for v in eligible) for t in range(n+1)]
            for t in range(f+1):
                for q in range(p):
                    tc[t,q][Q[t],ell]+=1
                if t>=1:
                    M[t,d][Q[t]+(d==1),ell]+=1
                    if p>t:
                        J[t,d][Q[t],ell]+=1
        assert np==nt,(n,np,nt)
        assert pc==tc, (n,"C")
        for t in range(1,n):
            j=plus(*(J[t,d] for d in range(1,n+1)))
            m=plus(*(M[t+1,d] for d in range(1,n+1)))
            assert j==m,(n,t,"T")
            for d in range(2,n+1):
                w=Ms[n-1][t,d]
                assert sub(J[t,d],M[t+1,d])==sub(shift(w,1),w),(n,t,d,"discrepancy")
            w=plus(*(Ms[n-1][t,d] for d in range(2,n+1)))
            assert sub(J[t,1],M[t+1,1])==sub(w,shift(w,1)),(n,t,1,"discrepancy")
        Ms[n]=M
        print(f"n={n}: {np} avoiders, {nt} trees, {len(pc)} nonempty cutoff cells; all exact identities passed",flush=True)

if __name__ == "__main__":
    p=argparse.ArgumentParser();p.add_argument("--max-n",type=int,default=8)
    check(p.parse_args().max_n)
