#!/usr/bin/env python3
"""Exact length-weighted renewal chains and adaptive endpoint-rank orbits."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product, permutations
from math import isqrt
from random import Random
from renewal_nonuniform51 import mul, add_scaled, trimmed, walk, row, ZERO, ONE
from simultaneous_renewal51 import get_marks, exchange, parking, stirling, types_of
from color_rank_renewal51 import bad_pure


def horizons(es,thetas):
    Ls=[]
    for e,theta in zip(es,thetas):
        L=1
        while (8*e)**L>theta:L+=1
        assert (8*e)**(L-1)>theta
        Ls.append(L)
    return Ls


def polys(es,thetas,Ls):
    B,prod=[],[ONE]
    for e,theta,L in reversed(list(zip(es,thetas,Ls))):
        H=2*L-1;s,r=walk(e,H);S=s[:H];D=[ZERO]*(H+1)
        for b in range(1,L+1):
            weight=theta/(8*e)**(b-1)
            assert theta<=weight<1 and r[2*b-1]<=(4*e)**(b-1)
            D[2*b-1]=r[2*b-1]*weight
        D[H]+=s[H]
        assert sum(D)<=3*theta
        add_scaled(B,mul(prod,[ZERO]+[e*x for x in D]))
        prod=mul(prod,[ONE]+[e*x for x in S])
    prod[0]-=1
    return trimmed(B),trimmed(prod)


def literal_chain(es,thetas,Ls):
    states={(j,1,0):e for j,e in enumerate(es)}
    B,C=[ZERO,ZERO],[ZERO]
    while states:
        C.append(sum(states.values()));nxt=defaultdict(F);done=ZERO
        for (j,h,t),w in states.items():
            for k in range(j):nxt[k,1,0]+=w*es[k]
            e=es[j]
            for hh,p in ((h+1,e),(h-1,1-e)):
                if hh==0:
                    assert t%2==0
                    done+=w*p*thetas[j]/(8*e)**(t//2)
                elif t==2*Ls[j]-2:done+=w*p
                else:nxt[j,hh,t+1]+=w*p
        B.append(done);states=nxt
    return trimmed(B),trimmed(C)


def adaptive_bands(types,d,thetas):
    labels=[[] for _ in range(d+1)]
    for k,(l,r) in enumerate(types,1):
        for j in {l,r}:labels[j].append(k)
    ranks=[{} for _ in labels];info=[{} for _ in labels];bands=[]
    for j,L in enumerate(labels):
        theta=thetas[j];a=1;b=0;N=len(L)
        while a<=N:
            w=min(N-a+1,max(1,isqrt((theta*a).numerator//(theta*a).denominator)))
            for r in range(a,a+w):
                k=L[r-1];ranks[j][k]=b;info[j][k]=(r,a,w)
            if w>=2:assert w*w<=theta*a
            a+=w;b+=1
        bands.append(b)
    return ranks,info,bands,labels


def get_groups(word,types,marks,ranks,bands):
    bad,H=bad_pure(word,types,ranks);G=defaultdict(list);lost=[0]*len(bands)
    for j,a,t,pat in marks:
        ls=[a+i+1 for i in pat];bs={ranks[j][k] for k in ls}
        if len(bs)>1 or any(k in bad for k in ls):lost[j]+=1;continue
        G[j,next(iter(bs)),t-a+1,pat].append(a)
    for j,k in enumerate(lost):
        assert k<=max(0,bands[j]-1)+sum(types[x-1]==(j,j) for x in bad)
    return [(g,starts) for g,starts in G.items() if len(starts)>1],bad


def gap_checks(word,cuts,types,ranks,info,thetas):
    colors=[sum(t>=cut for cut in cuts) for t in range(len(word))]
    checks=bg=0
    for k,(l,r) in enumerate(types,1):
        if l!=r:continue
        j=l;rank,a,w=info[j][k];small=[(x,c) for x,c in zip(word,colors) if x<k]
        start=sum(c<j for x,c in small);end=sum(c<=j for x,c in small)
        assert end-start+1>=rank
        pos=defaultdict(list)
        for i,(x,c) in enumerate(small):pos[x].append(i)
        same=[x for x in ranks[j] if x<k and ranks[j][x]==ranks[j][k]]
        count=sum(any(pos[x][0]<p<=pos[x][1] for x in same) for p in range(start,end+1))
        assert count<=2*w+2
        if w==1:assert count==0
        else:assert count*count<=16*thetas[j]*rank
        checks+=1;bg+=count
    return checks,bg


def check(word,cuts,Hs,thetas,rng,exhaustive=False,gaps=False):
    d=len(cuts);types=types_of(word,cuts);marks=get_marks(types,d,Hs)
    ranks,info,bands,labels=adaptive_bands(types,d,thetas)
    for j,L in enumerate(labels):
        assert len(L)<=sum(2*(l==r==j)+(l==j<r)+(l<r==j) for l,r in types)
    G,bad=get_groups(word,types,marks,ranks,bands)
    gc,bc=gap_checks(word,cuts,types,ranks,info,thetas) if gaps else (0,0)
    if not G:return len(marks),0,0,0,gc,bc
    disp=parking(word);out=set();trials=0
    if exhaustive:options=product(*(permutations(starts) for _,starts in G))
    else:options=(tuple(rng.sample(starts,len(starts)) for _,starts in G) for _ in range(5))
    for opt in options:
        v=exchange(word,G,opt);assert types_of(v,cuts)==types
        assert get_marks(types,d,Hs)==marks and bad_pure(v,types,ranks)[0]==bad
        assert parking(v)==disp
        if exhaustive:assert v not in out
        out.add(v);trials+=1
    return len(marks),len(G),len({g[0][0] for g in G}),trials,gc,bc


def main():
    rng=Random(20261210);chains=0
    for d in range(1,10):
        for b in (64,128,256):
            P=[F(i+b+1,d+b+1) for i in range(d+1)];es=[1-P[j]/P[j+1] for j in range(d)]
            ts=[F(j+b+1,(d+b+1)**2) for j in range(d)];Ls=horizons(es,ts)
            assert polys(es,ts,Ls)==literal_chain(es,ts,Ls)
            for e,theta,L in zip(es,ts,Ls):
                from math import comb
                assert sum(F(comb(2*k,k))*(8*e)**(k-1)/theta for k in range(1,L+1))<=8/theta
            chains+=1
    cases=marked=nontrivial=multicut=swaps=gapchecks=badgaps=0
    # Small orders check every word/cut; larger orders test actual nontrivial
    # adaptive bands, including many adjacent-root words.
    for n in range(2,6):
        for w in stirling(n):
            for d in range(1,min(n-1,3)+1):
                for cuts in combinations(range(2,2*n,2),d):
                    m,g,k,t,gc,bc=check(w,cuts,[5]*d,[F(9,10)]*(d+1),rng,True,True)
                    cases+=1;marked+=m;nontrivial+=g>0;multicut+=k>1;swaps+=t;gapchecks+=gc;badgaps+=bc
    for i in range(5000):
        n=rng.randrange(20,121);d=rng.randrange(1,min(n,7));w=[]
        if rng.randrange(3)==0:
            labels=rng.sample(range(1,n+1),n);w=[k for j in labels for k in (j,j)]
        else:
            for k in range(1,n+1):
                p=rng.randrange(len(w)+1);w[p:p]=[k,k]
        cuts=sorted(rng.sample(range(2,2*n,2),d));ts=[rng.choice((F(1,8),F(1,3),F(2,3),F(9,10))) for _ in range(d+1)]
        Hs=[1+2*rng.randrange(1,6) for _ in range(d)]
        m,g,k,t,gc,bc=check(tuple(w),cuts,Hs,ts,rng,False,i<1500)
        marked+=m;nontrivial+=g>0;multicut+=k>1;swaps+=t;gapchecks+=gc;badgaps+=bc
    print(f'PASS length_weighted_chains={chains} exhaustive_word_cuts={cases} random_words=5000 marks={marked} nontrivial_cases={nontrivial} multicuts={multicut} orbit_checks={swaps} insertion_gap_checks={gapchecks} bad_gaps={badgaps}')

if __name__=='__main__':main()
