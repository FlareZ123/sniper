"""Exact directed and rank-one full ball diagnostics; no computational premise."""
from collections import Counter
from itertools import product
from math import comb
from random import Random
from residue_growth_agent13 import random_poset, ideals, thick_rank


def poly_power(N,m):
    p=[1]
    for _ in range(m):
        q=[0]*(len(p)+N-1)
        for i,a in enumerate(p):
            for j in range(N):q[i+j]+=a
        p=q
    return p


def directed(w,N,k,R):
    p=poly_power(N,w-k)
    if k==0:return p+[0]*max(0,R+1-len(p))
    return [sum(a*comb(r-i+k-1,k-1) for i,a in enumerate(p) if i<=r) for r in range(R+1)]


def schedule(w,N,R,p):
    # Weighted interval-order blocks, length t=N-1. Finish sufficiently far
    # outside the largest requested radius R; all relevant disappearance counts
    # then occur at width w. p central blocks are in the reference ideal.
    t=N-1
    old=set(range(p)); fresh=set(range(p,w)); nxt=w
    spans={i:[None,None] for i in range(w)}; O=set(old)
    def half(old,fresh,side):
        nonlocal nxt
        old=list(sorted(old)); fresh=list(sorted(fresh)); clock=0
        def endpoint(i,end):
            nonlocal clock
            clock+=1
            spans[i][(1 if end else 0) if side==1 else (0 if end else 1)]=side*clock
        def start():
            nonlocal nxt
            i=nxt;nxt+=1;spans[i]=[None,None]
            if side==-1:O.add(i)
            endpoint(i,False);fresh.append(i)
        for i in old:endpoint(i,True);start()
        for _ in range(R//t+1):
            endpoint(fresh.pop(0),True);start()
        for i in fresh:endpoint(i,True)
    half(old,fresh,1);half(fresh,old,-1)
    assert all(l<r for l,r in spans.values())
    return [tuple(spans[i]) for i in range(nxt)], O


def radial_sweep(spans,O,N,w,R):
    # Enumerate each ideal exactly at its first appearance. Active macro
    # intervals are mutually incomparable; their prefixes vary independently.
    t=N-1; counts=Counter({t*len(O):1});active=[];ended=set();maxwidth=0
    for _,i,kind in sorted((v,i,j) for i,sp in enumerate(spans) for j,v in enumerate(sp)):
        if kind==0:
            active.append(i);maxwidth=max(maxwidth,len(active))
            forced=t*(len(ended-O)+len(O-set(active)-ended))
            for a in product(range(N),repeat=len(active)):
                if a[-1]==0:continue
                d=forced+sum((t-x if j in O else x) for j,x in zip(active,a))
                counts[d]+=1
        else:
            active.remove(i);ended.add(i)
    assert maxwidth==w
    return counts


def main():
    rng=Random(131305); nc=checks=0
    for w in range(1,6):
        for _ in range(55):
            le,chains=random_poset(rng,w,rng.randrange(w,13))
            L=ideals(le,chains);n=len(le)
            for N in range(1,5):
                k=thick_rank(le,N,w); bound=directed(w,N,k,n)
                for _,O in L:
                    up=Counter((I^O).bit_count() for _,I in L if not(O&~I))
                    down=Counter((I^O).bit_count() for _,I in L if not(I&~O))
                    assert all(v<=bound[r] for r,v in up.items())
                    assert all(v<=bound[r] for r,v in down.items())
                    checks+=2
                nc+=1
    sc=balls=icount=0
    for w in range(2,7):
        for N in range(2,6):
            if N**w>7000:continue
            R=w*(N-1)+12
            for p in (1,w-1):
                spans,O=schedule(w,N,R,p)
                cnt=radial_sweep(spans,O,N,w,R)
                for r in range(w*(N-1),R+1):
                    assert sum(cnt[j] for j in range(r+1))==(2*r+1)*N**(w-1),(w,N,p,r,cnt)
                    balls+=1
                sc+=1;icount+=sum(cnt.values())
    print(f'PASS {nc:,} directed poset/modulus cases, {checks:,} directional profiles; {sc} block schedules, {balls} sharp ball counts, {icount:,} distinct ideal appearances')


if __name__=='__main__':main()
