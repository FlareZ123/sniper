#!/usr/bin/env python3
"""Exhaustive exact checks for universal-root complement-path petals."""
from itertools import combinations
from math import comb

def graph(a,b,c):
    n=1+5*a+6*b+2*c
    A=[0]*n
    def edge(u,v):
        A[u] |= 1<<v; A[v] |= 1<<u
    i=1
    for m in [5]*a+[6]*b:
        missing={(0,1),(1,2),(3,4)} | ({(4,5)} if m==6 else set())
        for u,v in combinations(range(m),2):
            if (u,v) not in missing:edge(i+u,i+v)
        for u in range(m):edge(0,i+u)
        i+=m
    for _ in range(c):
        edge(0,i);edge(i,i+1);i+=2
    return A

def forts(A):
    n=len(A);out=[]
    for F in range(1,1<<n):
        if any(f&F==f for f in out):continue
        if all((F>>v&1) or (A[v]&F).bit_count()!=1 for v in range(n)):
            out.append(F)
    return out

def main():
    cases=0
    for a in range(4):
        for b in range(3):
            for c in range(9):
                n=1+5*a+6*b+2*c
                if n>17:continue
                A=graph(a,b,c); F=forts(A)
                root=sum(f&1!=0 for f in F)
                rest=len(F)-root
                assert root==8**a*13**b,(a,b,c,root)
                assert rest==6*a+14*b+comb(c,2),(a,b,c,rest)
                cases+=1
    print('Exact wedge enumeration:',cases,'parameter triples, n<=17; all PASS')
    assert 8**3>3**5 and 13**3>3**6
    assert 3**6 < 13*2**6
    print('Integer rate comparisons PASS')

if __name__=='__main__':main()
