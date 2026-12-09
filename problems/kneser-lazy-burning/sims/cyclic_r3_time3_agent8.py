#!/usr/bin/env python3
"""Exact r=3 third layer, fourth-step k=4 orbit certificate."""
from itertools import combinations
import argparse

def gaps(A,m):
    p=sorted(set(A)-{m});return [b-a for a,b in zip(p,p[1:])]+[m+p[0]-p[-1]]
def third(A,k):
    m=3*k-1;G=gaps(A,m);E=[d-3 for d in G if d>3]
    if m not in A:return len(E)<=1 and sum(E)<=2
    if sum((e+1)//2 for e in E)>2:return False
    if E!=[2,2]:return True
    if G.count(2)!=2:return True
    u,v=[i for i,d in enumerate(G) if d==5]
    return G[u+1:v].count(2)!=1
def actual2(A,k):
    m=3*k-1
    return sum(d<3 for d in gaps(A,m))==(m not in A)
def canonical(A,m):
    R=set(A)-{m}
    return tuple(sorted(R))==min(tuple(sorted((s*x+t)%m for x in R)) for s in (1,-1) for t in range(m))
def exact3(A,k):
    n=3*k;m=n-1;C=set(range(n))-set(A)
    a=min(C)
    for X in combinations(sorted(C-{a}),k-1):
        W={a,*X}
        if actual2(W,k) and actual2(C-W,k):return True
    return False
def main():
    p=argparse.ArgumentParser();p.add_argument('--max-k',type=int,default=6);a=p.parse_args()
    count=0
    for k in range(3,a.max_k+1):
        n=3*k;m=n-1;yes=total=0
        for A in combinations(range(n),k):
            if not canonical(A,m):continue
            total+=1;x=third(A,k)
            cap=sum((d-2)//2 for d in gaps(A,m) if d>3)
            if cap<=(2 if m in A else 1):assert exact3(A,k)==x,(k,A,gaps(A,m),x)
            else:assert not x
            yes+=x
            if k==4 and not x:
                C=set(range(n))-set(A);u=min(C)
                W=next(({u,*X} for X in combinations(sorted(C-{u}),k-1) if third({u,*X},k) and third(C-{u,*X},k)),None)
                assert W is not None
                print('k4 certificate',','.join(map(str,A)),':',','.join(map(str,sorted(W))),'+',','.join(map(str,sorted(C-W))))
        count+=total;print(f'k={k}: {yes}/{total} dihedral orbits at time 3')
    print(f'PASS {count} dihedral orbits; literal capacity-candidate partitions and k=4 time-four certificate')
if __name__=='__main__':main()
