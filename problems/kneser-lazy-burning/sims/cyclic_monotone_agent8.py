#!/usr/bin/env python3
"""Monotone adjacent-path balancing with literal witness diagnostic."""
from itertools import combinations
from random import Random
from math import comb
import argparse

def gaps(B,m):
    p=sorted(B)
    if len(p)<2:return [m] if p else []
    return [b-a for a,b in zip(p,p[1:])]+[m+p[0]-p[-1]]

def pos(B,r,m):return sum(max(0,r-d) for d in gaps(B,m))
def defect(B,r,m):
    P=pos(set(B)-{m},r,m)
    return P if m in B else P-1

def balance(marks,q):
    k=len(marks)//q
    track=[[i]*k for i in range(q)]
    D=[sum(marks[j*q+i] for j in range(k)) for i in range(q)]
    h=(sum(D)+q-1)//q
    active=[i for i in range(q) if D[i]!=h]
    swaps=0
    while max(D)>h:
        l,r=next((l,r) for l,r in zip(active,active[1:]) if (D[l]-h)*(D[r]-h)<0)
        high,low=(l,r) if D[l]>h else (r,l)
        d=min(D[high]-h,h-D[low])
        E=[marks[j*q+track[high][j]]-marks[j*q+track[low][j]] for j in range(k)]
        survive=high if D[high]-d!=h else low if D[low]+d!=h else l
        suffix=(survive==l)
        delta=0
        for j in (range(k-1,-1,-1) if suffix else range(k)):
            delta+=E[j]
            if delta==d:
                for t in (range(j,k) if suffix else range(j+1)):
                    track[l][t],track[r][t]=track[r][t],track[l][t]
                break
        else: raise AssertionError('no discrete crossing')
        D[high]-=d;D[low]+=d
        active=[c for c in active if D[c]!=h]
        for c in active:assert all(a<=b for a,b in zip(track[c],track[c][1:]))
        for a,b in zip(active,active[1:]):assert max(track[a])<min(track[b])
        swaps+=1
    assert swaps<=q-1
    assert max(D)<=h
    assert all(sum(a>b for a,b in zip(t,t[1:]+t[:1]))<=1 for t in track)
    assert all(sum(marks[j*q+t[j]] for j in range(k))==D[i] for i,t in enumerate(track))
    assert all(len({t[j] for t in track})==q for j in range(k))
    return track,D,swaps

def witness(A,r,k):
    m=r*k-1;q=r-1;A=set(A)
    C=[x for x in range(m) if x not in A]
    if m not in A:C.append(m)
    N=[int(x!=m and all((x+i)%m not in A for i in range(r))) for x in C]
    track,D,swaps=balance(N,q)
    H=defect(A,r,m)
    W=[{C[j*q+t[j]] for j in range(k)} for t in track]
    assert all(len(B)==k for B in W)
    assert set.union(*W)==set(range(m+1))-A
    for i,B in enumerate(W):
        G=gaps(B-{m},m)
        assert sum(d<q for d in G)<=1,(A,r,k,B,G,track,D)
        assert sum(d<r for d in G)<=D[i]+1
        assert pos(B-{m},r,m)<=D[i]+q
        assert defect(B,r,m)<=(H+q-1)//q+q
    return swaps

def main():
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=801604);p.add_argument('--samples',type=int,default=400);a=p.parse_args(); rng=Random(a.seed)
    total=swaps=full=0
    for r in range(3,18):
        for k in range(2,18):
            n=r*k
            if comb(n,k)<=2500:tests=combinations(range(n),k);full+=1
            else:tests=(rng.sample(range(n),k) for _ in range(a.samples))
            for A in tests:swaps+=witness(A,r,k);total+=1
    arrays=0
    for q in range(2,30):
        for k in range(2,40):
            for _ in range(15):
                balance([rng.randrange(2) for _ in range(q*k)],q);arrays+=1
    print(f'PASS {total} target partitions, {full} exhaustive parameter cases, {swaps} swaps, {arrays} arbitrary binary arrays; seed={a.seed}')
if __name__=='__main__':main()
