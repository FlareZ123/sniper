#!/usr/bin/env python3
"""Literal diagnostics of prefix-balanced complement partitions."""
from itertools import combinations
from random import Random
from math import comb
from collections import Counter


def witnesses(r,k,A,has_z):
    q,m=r-1,r*k-1
    S=sorted(set(range(m))-set(A))
    F=len(S)//q
    E={i for i in S if all((i+j)%m not in A for j in range(r))}
    blocks=[S[i*q:(i+1)*q] for i in range(F)]
    tail=S[F*q:]
    marks=sum(x in E for b in blocks for x in b)
    goal=[marks//q+int(i<marks%q) for i in range(q)]
    counts=[sum(b[i] in E for b in blocks) for i in range(q)]
    swaps=0
    while counts!=goal:
        x=next(i for i in range(q) if counts[i]>goal[i])
        y=next(i for i in range(q) if counts[i]<goal[i])
        d=min(counts[x]-goal[x],goal[y]-counts[y])
        z=0
        for h,b in enumerate(blocks,1):
            z+=int(b[x] in E)-int(b[y] in E)
            if z==d:break
        else: raise AssertionError('missing cut')
        for b in blocks[:h]:b[x],b[y]=b[y],b[x]
        counts[x]-=d;counts[y]+=d;swaps+=1
        assert counts==[sum(b[i] in E for b in blocks) for i in range(q)]
    assert swaps<=q-1
    perms=[tuple(sorted(range(q),key=lambda j:b[j])) for b in blocks]
    assert sum(a!=b for a,b in zip(perms,perms[1:]))<=q-1
    W=[{b[i] for b in blocks}|({tail[i]} if i<len(tail) else set()) for i in range(q)]
    assert sum(map(len,W))==len(S) and set.union(*W)==set(S)
    assert list(map(len,W))==([k]*q if has_z else [k]*(q-1)+[k-1])
    D=[len(B&E) for B in W]
    assert max(D)<=(len(E)+q-1)//q+int(not has_z)
    def measure(B):
        c=[sum((t+j)%m in B for j in range(r))-1 for t in range(m)]
        P=sum(max(0,x) for x in c);N=c.count(-1)
        V=sorted(B)
        # Arc identity independent of window coefficient count.
        arc=sum(max(0,r-(b-a)%m) for a,b in zip(V,V[1:]+V[:1])) if len(V)>1 else 0
        assert P==arc
        return N,P
    n,p=measure(A)
    assert len(E)==n and (p==n-q if has_z else p==n+1)
    bound=q*q if has_z else q*(q+1)
    NP=[measure(B) for B in W]
    assert all(pp<=dd+bound for (_,pp),dd in zip(NP,D))
    h=p if has_z else n
    C=q*(q+1)+1
    for i,(nn,pp) in enumerate(NP):
        assert (pp if not has_z and i==q-1 else nn)<=(h+q-1)//q+C
    return swaps,max(D)-min(D)


def main():
    rng=Random(882043)
    cases=[(r,k,None) for r in range(3,8) for k in range(2,5) if comb(r*k,k)<10000]
    cases += [(3,5,None),(3,6,None),(4,5,1000),(7,8,1000),(12,7,500),(20,30,200),(3,200,100),(15,80,100)]
    total=Counter()
    for r,k,s in cases:
        c=Counter();m=r*k-1
        for z in (False,True):
            sets=combinations(range(m),k-int(z)) if s is None else (rng.sample(range(m),k-int(z)) for _ in range(s))
            for T in sets:
                h,d=witnesses(r,k,set(T),z)
                c['z' if z else 'rim']+=1;c['prefix_swaps']+=h;c['max_swaps']=max(c['max_swaps'],h)
                c['max_spread']=max(c['max_spread'],d)
        total.update({x:v for x,v in c.items() if not x.startswith('max')})
        print(r,k,dict(c),flush=True)
    print('TOTAL',dict(total),flush=True)

if __name__=='__main__':main()
