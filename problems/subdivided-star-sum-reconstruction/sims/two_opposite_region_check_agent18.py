#!/usr/bin/env python3
"""Independent exact coefficient diagnostic for the opposite-two-swap kernel."""
from itertools import combinations
from math import gcd

def rank_mod(columns,p=65521):
    piv={}
    for c in columns:
        v=[x%p for x in c]
        for h in sorted(piv):
            if v[h]:
                f=v[h];v=[(x-f*y)%p for x,y in zip(v,piv[h])]
        h=next((i for i,x in enumerate(v) if x),None)
        if h is None:continue
        f=pow(v[h],-1,p);piv[h]=[(x*f)%p for x in v]
    return len(piv)

def w(M,i,j):
    if i>j:i,j=j,i
    c=[0]*(2*M+2)
    for a,b in [(j-i,1),(j+1,1),(i+j,-1),(i+j+1,-1),(M-i,-1),(M+1,-1),(M+i,1),(M+i+1,1)]:c[a]+=b
    return c

def check(max_M=34):
    cases=bases=exceptions=0
    for M in range(3,max_M+1):
        W={(i,j):w(M,i,j) for i in range(1,M) for j in range(1,M) if i!=j}
        for i,j in combinations(range(1,M),2):
            if i+j<M-2:continue
            h=M-j;g=gcd(gcd(i,j),M);inds=[r for r in range(1,M) if r not in (i,j)]
            cols=[[a-b for a,b in zip(W[i,r],W[j,r])] for r in inds]
            B=[]
            if h==i:
                for a in range(1,g-1):
                    e=[int(r==a) for r in range(g)]
                    B.append([e[r%g]-e[(r-1)%g] for r in inds])
            else:
                for a in range(1,(g-1)//2+1):
                    e=[int(r==a or r==g-1-a) for r in range(g)]
                    B.append([e[r%g]-e[(r-1)%g] for r in inds])
            exceptional=h==i+2 and i%6==4 and j%6==4 and M%6==4
            if exceptional:
                v=(0,2,-3,2,0,-1)
                B.append([v[r%6] for r in inds]);exceptions+=1
            assert rank_mod(cols)==len(inds)-len(B),(M,i,j,len(B))
            assert rank_mod(B)==len(B),(M,i,j,'basis dep')
            for b in B:
                assert all(sum(x*y for x,y in zip(row,b))==0 for row in zip(*cols)),(M,i,j,'basis fails')
            cases+=1;bases+=len(B)
    print(f'PASS {cases} region cases, {bases} independent exact basis vectors, {exceptions} exceptional rational lines')
if __name__=='__main__':check()
