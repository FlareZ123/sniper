#!/usr/bin/env python3
"""Exact finite certificate for the all-degree mod-5 eigenmodule theorem.

The fixed rank minor and six projective systems are the finite parts of
the proof. Direct symmetric-power checks below are redundant regressions.
Only the standard library is needed.
"""
from itertools import product
from math import comb
import argparse

P = 5
GEN = {
    1: (1, [1,1]),
    5: (1, [1,0,0,0,0,1]),
    9: (1, [1,4,4,1,1,1,1,4,4,1]),
    13: (1, [1,3,4,1,0,2,0,0,2,0,1,4,3,1]),
    15: (-1, [0,0,0,4,3,1,0,3,2,0,4,2,1,0,0,0]),
    17: (1, [1,2,1,0,0,3,0,4,0,0,4,0,3,0,0,1,2,1]),
}

def rank_det(a, p=5):
    """Return rank and determinant (det only for square matrices)."""
    a = [[x % p for x in row] for row in a]
    n, m = len(a), len(a[0])
    i, det = 0, 1
    for j in range(m):
        k = next((k for k in range(i,n) if a[k][j]), None)
        if k is None:
            continue
        if k != i:
            a[i], a[k] = a[k], a[i]
            det = -det
        v = a[i][j]
        det = det * v % p
        inv = pow(v,-1,p)
        for k in range(i+1,n):
            c = a[k][j]*inv % p
            if c:
                a[k][j:] = [(x-c*y)%p for x,y in zip(a[k][j:],a[i][j:])]
        i += 1
        if i == n:
            break
    return i, (det % p if i == n == m else 0)

def regular():
    g = [h for h in product(range(5), repeat=4)
         if (h[0]*h[3]-h[1]*h[2])%5 == 1]
    assert len(g)==120
    idx = {h:i for i,h in enumerate(g)}
    a = [[0]*120 for _ in g]
    for i,(w,x,y,z) in enumerate(g):
        for h in [(w,(w+x)%5,y,(y+z)%5),((w+x)%5,x,(y+z)%5,z)]:
            a[i][idx[h]]+=1
        a[i][i]-=3
    rows = [i for i in range(120) if i not in {104,109,116,117,118,119}]
    cols = list(range(114))
    assert rank_det([[a[i][j] for j in cols] for i in rows])==(114,4)
    assert rank_det(a)[0]==114
    print("SL2(F5) regular action: order=120, rank=114, certified minor determinant=4 mod 5")

PTS = [(1,t) for t in range(5)]+[(0,1)]
VP = [1,2,3,4,0,1]
VM = [0,0,1,3,0,0]

def evalv(c):
    return [sum(a*pow(x,len(c)-1-i,5)*pow(y,i,5) for i,a in enumerate(c))%5
            for x,y in PTS]

def projective(m, sign):
    def term(x,y):
        x,y=x%5,y%5
        if x:
            return y*pow(x,-1,5)%5,pow(x,m,5)
        assert y
        return 5,pow(y,m,5)
    a,jmat=[],[]
    for i,(x,y) in enumerate(PTS):
        row,jrow=[0]*6,[0]*6
        for X,Y in [(x,x+y),(x+y,y)]:
            k,v=term(X,Y)
            row[k]+=v
        row[i]-=3
        k,v=term(y,x)
        jrow[k]+=v
        jrow[i]-=sign
        a.append(row)
        jmat.append(jrow)
    return a+jmat

def h(m,i,j):
    return ((comb(j,i) if i<=j else 0)
          + (comb(m-j,m-i) if i>=j else 0))

def direct_matrix(m, sign):
    # Positive reversal has the middle monomial when m is even.
    d=(m+1)//2+(m%2==0 and sign==1)
    return [[h(m,i,j)+(sign*h(m,i,m-j) if j!=m-j else 0)-3*(i==j)
             for j in range(d)] for i in range(d)]

def expected(m,sign):
    return sum(1 for s,(eps,_) in GEN.items()
               for a in range((m-s)//6+1)
               if (m-s-6*a)%20==0 and eps*(-1)**a==sign)

def run(max_degree):
    regular()
    for residue in range(4):
        for sign in (-1,1):
            a=projective(residue,sign)
            v={(1,1):VP,(3,-1):VM}.get((residue,sign))
            assert rank_det(a)[0]==6-(v is not None)
            if v is not None:
                assert all(sum(x*y for x,y in zip(row,v))%5==0 for row in a)
    print("All 8 projective character systems: exactly the two stated 1-dimensional kernels")
    for s,(sign,c) in GEN.items():
        assert len(c)==s+1
        assert all((c[s-i]-sign*c[i])%5==0 for i in range(s+1))
        assert all((sum(h(s,i,j)*c[j] for j in range(s+1))-3*c[i])%5==0
                   for i in range(s+1))
        assert evalv(c)==(VP if sign==1 else VM)
    assert len({s%20 for s in GEN})==6
    E=[1 if i%4==0 else 0 for i in range(21)]
    assert evalv(E)==[1]*6
    print("Six homogeneous generators: coefficient, parity, evaluation certificates passed")
    checked=0
    for m in range(max_degree+1):
        for sign in (-1,1):
            a=direct_matrix(m,sign)
            got=len(a)-rank_det(a)[0] if a else 0
            assert got==expected(m,sign),(m,sign,got,expected(m,sign))
            checked+=1
    print(f"Independent direct symmetric-power nullity regressions: {checked} degree/sign pairs, m<= {max_degree}")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-degree",type=int,default=80)
    run(p.parse_args().max_degree)
