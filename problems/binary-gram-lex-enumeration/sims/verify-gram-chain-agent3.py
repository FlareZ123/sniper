#!/usr/bin/env python3
"""Verify exact source formula by direct rational numerator, plus brute row subsets."""
from fractions import Fraction
from itertools import combinations
from sys import argv
from subprocess import check_output
def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    return p
def div(p,v):
    q=[p[0]]
    for x in p[1:]:q.append(x+v*q[-1])
    assert q[-1]==0
    return q[:-1]
def add(p,q,c=1):
    if len(p)<len(q):p.extend([0]*(len(q)-len(p)))
    for i,x in enumerate(q):p[i]+=c*x
def brute(m,n):
    count=0
    for M in combinations(range(1<<n),m):
        rows=[sum(((a&b).bit_count()%2)<<(m-1-i) for i,b in enumerate(M)) for a in M]
        count+=all(a>b for a,b in zip(rows,rows[1:]))
    return count
def check(exe):
    for m in range(2,7):
        lines=check_output([exe,str(m)],text=True).splitlines()
        data={s.split(':')[0]:s.split(':')[1].strip().split() for s in lines if ':' in s}
        D=list(map(int,data['D'])); P=list(map(int,data['P'])); a=list(map(int,data['a']))
        for n in range(6):assert a[n]==brute(m,n),(m,n,a[n])
        Q=list(map(int,data['reduced P'])); R=list(map(int,data['reduced D']))
        assert mul(P,R)==mul(Q,D)
        if m==4:
            terms=[(4,[Fraction(820,6144),Fraction(-219,6144),Fraction(6,6144)]),
              (2,[Fraction(-32,288),Fraction(-3,288)]),
              (-8,[Fraction(-113,49152)]),(16,[Fraction(1,512)]),
              (-4,[Fraction(164,6144),Fraction(-13,6144)]),
              (8,[Fraction(-3473,147456),Fraction(288,147456)])]
            N=[]
            for v,co in terms:
                for j,c in enumerate(co):
                    S=[[1],[0,v],[0,v,v*v]][j]; E=D
                    for _ in range(j+1):E=div(E,v)
                    add(N,mul(E,S),c)
            small=[sum(v**n*sum(c*n**j for j,c in enumerate(co)) for v,co in terms) for n in range(4)]
            add(N,mul(D,small),-1)
            while len(N)>1 and N[-1]==0:N.pop()
            assert N==P,(N,P)
            print('Conjecture 20: direct cleared rational numerator equals published formula, n>=4')
        print('m',m,'small widths 0..5 brute-checked, recurrence order',len(R)-1,'numerator degree',len(Q)-1)
if __name__=='__main__':check(argv[1])
