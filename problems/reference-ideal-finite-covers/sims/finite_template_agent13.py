"""Exact diagnostics for homogeneous chain templates, rank preservation, and pumping."""
from random import Random
from itertools import combinations
from collections import Counter
from residue_growth_agent13 import random_poset, thick_rank, ideals


def relation(le,a,b):return -1 if le[a][b] else 1 if le[b][a] else 0


def thin_pair(le,A,B,s):
    assert len(A)>=3*s and len(B)>=3*s
    Am=A[s:2*s];Bm=B[s:2*s]
    for a in Am:
        for b in Bm:
            r=relation(le,a,b)
            if r==-1:return A[:s],B[2*s:3*s],r
            if r==1:return A[2*s:3*s],B[:s],r
    return Am,Bm,0


def expand(le,chains,lengths):
    starts=[];blocks=[];owner=[]
    for i,n in enumerate(lengths):
        starts.append(len(owner));blocks.append(list(range(len(owner),len(owner)+n)));owner += [i]*n
    m=len(owner)
    rel=[[i<=j if owner[i]==owner[j] else le[owner[i]][owner[j]] for j in range(m)] for i in range(m)]
    chainpart=[[u for i in c for u in blocks[i]] for c in chains]
    return rel,chainpart,blocks


def mask_expansion(mask,blocks):
    return sum(1<<j for i,b in enumerate(blocks) if mask>>i&1 for j in b)


def pump(weights,center,points,light,N,target):
    w=weights[:]
    plus=[i for i,p in enumerate(points) if p>center]
    minus=[i for i,p in enumerate(points) if p<center]
    assert len(plus)+len(minus)==len(points)
    groups=[]
    if plus:groups.append((plus,list(range(center,min(points[i] for i in plus)))))
    if minus:groups.append((minus,list(range(max(points[i] for i in minus),center))))
    def d(i):return light[i]+sum(w[min(center,points[i]):max(center,points[i])])
    for _,common in groups:
        for j in common:w[j]=N
    base=[]
    for indices,_ in groups:
        ds={d(i) for i in indices};assert len(ds)==1;base.append(ds.pop())
    r=max(base)
    assert r<=max(light)+len(w)*N
    for (indices,common),q in zip(groups,base):w[common[0]]+=r-q
    assert {d(i) for i in range(len(points))}=={r}
    assert target>=r
    for _,common in groups:w[common[0]]+=target-r
    assert {d(i) for i in range(len(points))}=={target}
    return w


def main():
    rng=Random(131303); pairs=templates=pumped=matrices=0
    for _ in range(250):
        s=rng.randrange(1,5)
        le,chains=random_poset(rng,2,rng.randrange(6*s+8,6*s+25))
        if min(map(len,chains))<3*s:continue
        A,B,r=thin_pair(le,*chains,s)
        assert len(A)==len(B)==s
        assert all(relation(le,a,b)==r for a in A for b in B)
        pairs+=1
    for _ in range(200):
        w=rng.randrange(1,4);n=rng.randrange(w,7);N=rng.choice([2,3])
        le,chains=random_poset(rng,w,n)
        marks={i for i in range(n) if rng.random()<.35}
        small=[N if i in marks else 1 for i in range(n)]
        big=[a+rng.randrange(3) if i in marks else a for i,a in enumerate(small)]
        lo,lc,lb=expand(le,chains,small);hi,hc,hb=expand(le,chains,big)
        assert thick_rank(lo,N,w)==thick_rank(hi,N,w),(n,N,marks)
        L=ideals(le,chains)
        S=[mask for _,mask in rng.sample(L,min(5,len(L)))]
        for I in S:
            for J in S:
                a=mask_expansion(I,hb);b=mask_expansion(J,hb)
                assert (a&~b).bit_count()==sum(big[i] for i in range(n) if I>>i&1 and not(J>>i&1))
                assert all(not(a>>j&1) or all(not hi[i][j] or a>>i&1 for i in range(len(hi))) for j in range(len(hi)))
                matrices+=1
        templates+=1
    for _ in range(1200):
        N=rng.randrange(1,6);m=rng.randrange(1,10);center=rng.randrange(m+1)
        weights=[rng.randrange(N,N+8) for _ in range(m)]
        ps=[rng.choice([i for i in range(m+1) if i!=center]) for _ in range(rng.randrange(1,12))]
        marked=[sum(weights[min(center,p):max(center,p)]) for p in ps]
        R=max(marked)+rng.randrange(10);light=[R-a for a in marked]
        target=max(light)+m*N+rng.randrange(20)
        pump(weights,center,ps,light,N,target);pumped+=1
    print(f'PASS {pairs} pair-thinnings, {templates} expanded templates, {matrices} directed matrix entries, {pumped} pumping systems.')


if __name__=='__main__':main()
