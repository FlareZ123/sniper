#!/usr/bin/env python3
"""Exact endpoint separation for nonoverlapping consecutive patterns.
No external libraries. Default checks all lengths 3..400, including unrealizable
endpoint types (a stronger arithmetic separation statement).
"""
from collections import defaultdict
from math import comb, factorial
import argparse


def c2(A,D,C,B=comb):
    return B(2*A+D,A)*B(2*C+D,C)


def c3(A,D,C,B=comb):
    # The two shared labels are in ascending order. Split the private chain
    # of the first occurrence above the first shared label at the second;
    # split that of the third below the second at the first.
    left=[B(2*A+D+t,A)*B(A+D+t,t) for t in range(A+1)]
    right=[B(3*C+D-r,C)*B(2*C+D-r,C-r) for r in range(C+1)]
    return sum(left[t]*right[r]*B(r+D-1+A-t,r)*B(D-1+A-t,A-t)
               for t in range(A+1) for r in range(C+1))


def main(K):
    # Pascal rows only up to the largest two-cluster argument. c3 uses comb.
    pascal=[[1]]
    for _ in range(2*K):
        p=pascal[-1];pascal.append([1]+[p[i]+p[i+1] for i in range(len(p)-1)]+[1])
    def B(n,j):return pascal[n][j]
    total=collisions=across=0
    for k in range(3,K+1):
        m=k-1;f=factorial(m)
        seen={};ties=defaultdict(list)
        for D in range(1,m+1):
            for A in range((m-D)//2+1):
                C=m-D-A;v=c2(A,D,C,B);p=(A,D,C);total+=1
                if v in seen:
                    if not ties[v]:ties[v].append(seen[v])
                    ties[v].append(p)
                else:seen[v]=p
        # Different c2: if the pair gap exceeds the entire possible
        # alternating tail of the larger term, the waiting times differ.
        keys=sorted(seen)
        for x,y in zip(keys,keys[1:]):
            if (y-x)*f>y:continue
            # Small exceptional boundaries: use the actual third cluster.
            Y=max(c3(*p) for p in ties.get(y,[seen[y]]))
            assert (y-x)*factorial(3*m+1)>Y*factorial(2*m+1), (k,x,y)
        for v,ps in ties.items():
            collisions+=len(ps)-1;across+=int(len({p[1] for p in ps})>1)
            vals=sorted((c3(*p),p) for p in ps)
            for (x,p),(y,q) in zip(vals,vals[1:]):
                assert (y-x)*f>y, (k,v,x,y,p,q)
        if k%25==0 or k==K:
            print('k=',k,'endpoint types=',total,'c2 collisions=',collisions,'different-gap groups=',across,flush=True)
    print('PASS: all nonoverlap endpoint classes separated through k=',K)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('K',nargs='?',type=int,default=400);main(p.parse_args().K)
