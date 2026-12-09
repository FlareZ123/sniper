#!/usr/bin/env python3
"""Exact replay of two-batch full original-edge rounds on X(k).
The analytic matching-monotonicity lemma reduces all integers to the boundary.
Only Python standard library. Dual weights are recovered by exact elimination.
"""
from fractions import Fraction
from pathlib import Path
from itertools import combinations
import json
from verify_interacting import E,F,CURE,eye,ordermat,pd,principal,sub,verify_geometry

def name(e):return ''.join(map(str,e))
def matching_covers():
    return [es for es in combinations(E,6) if all(sum(set(e)<=set(f) for e in es)==1 for f in F)]

def solve_exact(A,b):
    n=len(b);assert len(A)==n and all(len(row)==n for row in A)
    Q=[[Fraction(x) for x in row]+[Fraction(y)] for row,y in zip(A,b)]
    for i in range(n):
        p=next(j for j in range(i,n) if Q[j][i]);Q[i],Q[p]=Q[p],Q[i]
        v=Q[i][i];Q[i]=[x/v for x in Q[i]]
        for j in range(n):
            if i!=j and Q[j][i]:
                v=Q[j][i];Q[j]=[x-v*y for x,y in zip(Q[j],Q[i])]
    return [row[-1] for row in Q]

def quad(v,A):return sum(x*y*a for x,row in zip(v,A) for y,a in zip(v,row))
def trace(A):return sum(row[i] for i,row in enumerate(A))

def main():
    data=json.loads(Path(__file__).with_name('matching_round_certificates23.json').read_text())
    covers=matching_covers();assert len(covers)==12
    good=[es for es in covers if all(name(e) not in CURE for e in es)]
    assert len(good)==9 and set(data)=={','.join(map(name,es)) for es in good}
    for es in good:
        row=data[','.join(map(name,es))];k=row['k'];p=row['p'];vs=row['v'];order=list(es)+[e for e in E if e not in es]
        assert len(order)==18 and len(p)==23 and p[0]>0
        A=ordermat(k,order,p);M=sub(ordermat(1,order,p),ordermat(0,order,p));act=[j for j in range(23) if any(M[j])]
        assert pd(A) and pd(principal(M,act));assert sub(ordermat(k+1,order,p),A)==M
        verify_geometry(order,k,p)
        assert len(vs)==23 and all(len(v)==23 for v in vs)
        A=[ordermat(k-1,order,p0) for p0 in eye(23)]
        T=[trace(a) for a in A];Q=[[quad(v,a) for v in vs] for a in A]
        w=solve_exact(Q,[-t for t in T]);assert all(x>0 for x in w)
        assert all(sum(x*y for x,y in zip(q,w))==-t for q,t in zip(Q,T))
        print(','.join(map(name,es)),k,'PASS',flush=True)
    print('PASS: all 12 perfect matchings, nine primal/slope and exact trace-negative dual boundary certificates')
if __name__=='__main__':main()
