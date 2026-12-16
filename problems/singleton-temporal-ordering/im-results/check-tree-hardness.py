#!/usr/bin/env python3
"""Independent finite checks for the radius-three tree hardness construction.
The proof does not depend on these tests. The local enumerator considers all
orders of the two distinguished edges and the indistinguishable forced edges,
without assuming the forcing lemma.
"""
from itertools import permutations
from random import Random
from functools import lru_cache


def params(jobs, B):
    n = len(jobs); M = n+1
    a = tuple(M*p for p,d,D in jobs)
    t = tuple(max(0,1+M*(d-p)+B) for p,d,D in jobs)
    h = tuple(1+M*(D-p)+B for p,d,D in jobs)
    L = sum(a)+B
    K = 2+max(L, max((aa+hh for aa,hh in zip(a,h)),default=0))
    return a,t,h,L,K


def source(jobs,B):
    for order in permutations(range(len(jobs))):
        c=late=0
        for i in order:
            p,d,D=jobs[i]; c+=p; late+=c>d
            if c>D or late>B:break
        else:return order
    return None


@lru_cache(None)
def local(a,T,H,x):
    """All feasible outgoing loads by enumerating the full local order types."""
    f=a-1
    if x+a>H+a:return frozenset()
    result=set()
    for parpos,optpos in permutations(range(f+2),2):
        # Positions refer to decreasing temporal edge order.
        s=1; outgoing=None; valid=True
        for i in range(f+2):
            if i==parpos:outgoing=s;s+=x
            elif i==optpos:
                if s>a+T:valid=False;break
                s+=1
            else:
                if s>f:valid=False;break
                s+=1
        if valid:result.add(outgoing)
    return frozenset(result)


def exhaustive_target(jobs,B):
    a,t,h,L,K=params(jobs,B)
    for order in permutations(range(len(jobs))):
        states={1}
        for i in order:
            states={s+p for s in states for p in local(a[i],t[i],h[i],s) if s+p<=1+L}
            if not states:break
        else:return order
    return None


def explicit_witness(jobs,B,order):
    """Build every padding vertex and compute actual temporal reachability.
    No weighted reach formula is used for checking the output order.
    """
    a,t,h,L,K=params(jobs,B)
    weights=[K-L]
    pad_edges=[];core_edges=[];groups={};jobv={};root_order=[]
    c=late=0
    for i in order:
        p,d,D=jobs[i]; c+=p; islate=c>d;late+=islate
        v=len(weights);jobv[i]=v;weights.append(K-a[i]-h[i]);root_order.append((0,v))
        forced=[]
        for _ in range(a[i]-1):
            u=len(weights);weights.append(K-(a[i]-1));forced.append((v,u))
        u=len(weights);weights.append(K-a[i]-t[i]);opt=(v,u)
        # Decreasing order at v: forced, then optional if late, then parent;
        # otherwise parent before optional. We need increasing global order.
        groups[v]=(forced,opt,islate)
    # Process root edges in increasing order; each group's pre/post edges
    # can be concatenated with its root edge independently.
    for e in reversed(root_order):
        v=e[1];forced,opt,islate=groups[v]
        if not islate:core_edges.append(opt)
        core_edges.append(e)
        if islate:core_edges.append(opt)
        core_edges.extend(forced)
    n=len(weights)
    assert all(w>=2 for w in weights)
    for v,w in enumerate(weights):
        for _ in range(w-1):pad_edges.append((v,n));n+=1
    assert len(pad_edges)+len(core_edges)==n-1
    origins=[1<<i for i in range(n)]
    for x,y in pad_edges+core_edges:
        origins[x]=origins[y]=origins[x]|origins[y]
    counts=[0]*n
    for bits in origins:
        while bits:
            b=bits&-bits;counts[b.bit_length()-1]+=1;bits-=b
    assert max(counts)<=K,(jobs,B,order,K,max(counts))
    return n,max(counts),K


def main():
    cases=0
    for a in range(1,9):
        for T in range(0,9):
            for H in range(T,12):
                for x in range(1,14):
                    want=set() if x>H else ({a,a+1} if x<=T else {a+1})
                    assert local(a,T,H,x)==want,(a,T,H,x,local(a,T,H,x),want)
                    cases+=1
    print('local exhaustive:',cases,flush=True)
    r=Random(302026);cases=yes=no=0; witness=[]
    for n in range(1,6):
        nw=0
        for rep in range(100):
            jobs=[]
            for i in range(n):
                p=r.randrange(1,4);D=r.randrange(p,3*n+1);d=r.randrange(D+1)
                jobs.append((p,d,D))
            B=r.randrange(n+1);s=source(jobs,B);tgt=exhaustive_target(jobs,B)
            assert (s is None)==(tgt is None),(jobs,B,s,tgt)
            cases+=1
            if s is None:no+=1
            else:
                yes+=1
                if nw<8:
                    witness.append(explicit_witness(jobs,B,s));nw+=1
    print('random exact scheduling equivalence:',cases,'yes:',yes,'no:',no,flush=True)
    print('explicit fully padded witness graphs:',len(witness),'max vertices:',max(n for n,_,_ in witness),'all within bound',flush=True)

if __name__=='__main__':main()
