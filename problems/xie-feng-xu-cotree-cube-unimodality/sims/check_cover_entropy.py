#!/usr/bin/env python3
"""Exact identities for cover mixtures, deterministic supporting tests."""
from math import comb
from random import Random

def cases(rng):
    # Match each cover vertex to a private distinct independent vertex, ensuring A maximal in size.
    for i in range(60):
        m=rng.randint(0,7)
        b_edges=set()
        for u in range(m):
            for v in range(u):
                if rng.randrange(3)==0:b_edges.add((v,u))
        # Every fifth instance has independent cover, so graph bipartite.
        if i%5==0:b_edges=set()
        masks=[]
        for S in range(1<<m):
            if not any(S>>u&1 and S>>v&1 for u,v in b_edges):masks.append(S)
        beta=max(S.bit_count() for S in masks); b=(len(masks)-1).bit_length(); H=b+beta
        threshold=(H*H+4*H+12*b+20)//4+1
        if not b_edges:threshold=(H*H+4*H+16*b+32)//6+1
        alpha=max(m,threshold+rng.randrange(3))
        # Include subthreshold cases to test the exact identities separately.
        if i%3==0:alpha=max(m,rng.randrange(1,20))
        neigh=[]
        for v in range(m):
            n=1<<v
            for u in range(m,alpha):
                if rng.randrange(6)==0:n|=1<<u
            neigh.append(n)
        terms=[]
        for S in masks:
            covered=0
            for v in range(m):
                if S>>v&1:covered|=neigh[v]
            c=S.bit_count();f=alpha-covered.bit_count();d=alpha-c-f
            assert d>=0
            terms.append((c,f,d))
        yield alpha,b,beta,not b_edges,terms

def check(alpha,b,beta,bip,terms,s):
    p=[0]*(alpha+1);z=[0]*(alpha+1);zz=[0]*(alpha+1);w2=[0]*(alpha+1)
    dd=[0]*(alpha+1);loss=[0]*(alpha+1)
    scale=s*(s+1)
    for c,f,d in terms:
        for u in range(c+1):
            wu=comb(c,u)*s**(c-u)
            for v in range(f+1):
                k=u+v;w=wu*comb(f,v)*(s+1)**(f-v)
                unB=c-u;unA=f-v
                Z=(s+1)*unB+s*unA;W=(s+1)**2*unB+s*s*unA
                p[k]+=w;z[k]+=w*Z;zz[k]+=w*Z*Z;w2[k]+=w*W
                dd[k]+=w*d;loss[k]+=w*max(d-b,0)**2
    for k in range(alpha+1):
        assert dd[k]<=(b+1)*p[k]
        assert loss[k]<=3*p[k]
        if k<alpha:assert (k+1)*p[k+1]*scale==z[k]
        if k+1<alpha:
            assert (k+1)*(k+2)*p[k+2]*scale*scale==zz[k]-w2[k]
            assert (p[k+1]**2>p[k]*p[k+2])==((k+2)*z[k]**2>(k+1)*p[k]*(zz[k]-w2[k]))
    H=b+beta
    applies=4*alpha>H*H+4*H+12*b+20
    k=(alpha+1)//2
    if bip and 6*alpha>H*H+4*H+16*b+32:applies=True;k=(2*alpha+4)//5
    if applies:
        assert all(p[j]**2>p[j-1]*p[j+1] for j in range(1,min(k,alpha-1)+1))
        assert all(p[j]>=p[j+1] for j in range(k,alpha))
    return applies

def main():
    count=good=0
    for alpha,b,beta,bip,terms in cases(Random(2315)):
        for s in [1,2,5]:
            good+=check(alpha,b,beta,bip,terms,s);count+=1
    print(f'PASS: exact two-mark identities and entropy loss on {count} graph/shift pairs; {good} satisfy theorem threshold and prefix/tail inequalities')
if __name__=='__main__':main()
