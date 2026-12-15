#!/usr/bin/env python3
"""Exact localized-lattice realizability oracle for sum/difference covers.

A JSON pattern has m,n,c,s and grid, an m-by-n array of labels "C0",
..., "C{c-1}", "S0", ..., "S{s-1}". The threshold defaults to max(c,s).
The oracle decides whether that incidence pattern is realizable by four
sets with the stated sizes in some finite abelian group all of whose
prime divisors exceed the threshold. It does NOT enumerate every pattern.
"""
import argparse
import json
from math import isqrt
from sympy import Matrix, zeros
from sympy.matrices.normalforms import hermite_normal_form

def primes_through(n):
    ps=[]
    for q in range(2,n+1):
        if all(q%p for p in ps if p*p<=q):
            ps.append(q)
    return ps

def column_basis(rows,N):
    return hermite_normal_form(Matrix(rows).T if rows else zeros(N,0))

def lattice_order(rows, diff, N, basis=None, independent=None, det=None):
    """Order of diff in Z^N / row_lattice(rows), or None for infinity."""
    H=column_basis(rows,N) if basis is None else basis
    r=H.cols
    HH=column_basis(rows+[diff],N)
    if HH.cols!=r:
        return None
    if r==0:
        return 1
    if independent is None:
        independent=list(H.T.rref()[1])
    if det is None:
        det=abs(int(H.extract(independent,list(range(r))).det()))
    den=abs(int(HH.extract(independent,list(range(r))).det()))
    assert den and det%den==0
    return det//den

def remove_low_prime_part(order, primes):
    if order is None:
        return None
    for p in primes:
        while order%p==0:
            order//=p
    return order

def pattern_rows(m,n,c,s,grid):
    N=m+n+c+s
    assert min(m,n)>0 and min(c,s)>=0 and len(grid)==m
    rows=[]
    for i, labels in enumerate(grid):
        assert len(labels)==n
        for j,label in enumerate(labels):
            kind=label[0]
            h=int(label[1:])
            assert kind in ("C","S") and h>=0
            row=[0]*N
            row[i]=1
            if kind=="C":
                assert h<c
                row[m+j]=1
                row[m+n+h]=-1
            else:
                assert h<s
                row[m+j]=-1
                row[m+n+c+h]=-1
            rows.append(row)
    groups=[]
    off=0
    for name,size in zip(("A","B","C","S"),(m,n,c,s)):
        for i in range(size):
            for j in range(i+1,size):
                diff=[0]*N
                diff[off+i]=1
                diff[off+j]=-1
                groups.append((f"{name}{i}-{name}{j}",diff))
        off+=size
    return rows,groups,N

def feasible(m,n,c,s,grid,threshold=None):
    M=max(c,s) if threshold is None else threshold
    rows,diffs,N=pattern_rows(m,n,c,s,grid)
    H=column_basis(rows,N)
    r=H.cols
    independent=list(H.T.rref()[1]) if r else []
    det=abs(int(H.extract(independent,list(range(r))).det())) if r else 1
    ps=primes_through(M)
    report={}
    for name,diff in diffs:
        order=lattice_order(rows,diff,N,H,independent,det)
        high=remove_low_prime_part(order,ps)
        report[name]={"order":order,"high_part":high}
        if high==1:
            return False,{"collapsed":name,"order":order,"checked":report}
    return True,{"checked":report}

def cyclic_pattern(A,B,C,S,q):
    grid=[]
    for a in A:
        row=[]
        for b in B:
            z=(a+b)%q
            if z in C:
                row.append("C"+str(C.index(z)))
            else:
                w=(a-b)%q
                assert w in S
                row.append("S"+str(S.index(w)))
        grid.append(row)
    return dict(m=len(A),n=len(B),c=len(C),s=len(S),grid=grid)

def self_test():
    assert lattice_order([[2,0],[0,7]],[1,0],2)==2
    assert lattice_order([[2,0],[0,7]],[0,1],2)==7
    assert lattice_order([[2,0],[0,7]],[1,1],2)==14
    assert lattice_order([[2,0]],[0,1],2) is None
    assert lattice_order([[2,4]],[1,2],2)==2
    assert lattice_order([[2,4]],[2,4],2)==1
    assert remove_low_prime_part(14,[2,3,5])==7
    assert remove_low_prime_part(14,[2,3,5,7])==1
    assert not feasible(1,2,1,0,[["C0","C0"]])[0]
    assert feasible(2,2,3,0,[["C0","C1"],["C1","C2"]])[0]
    # The cyclic full row forces a nonzero step of order exactly seven.
    cyc=cyclic_pattern([0,1],list(range(7)),list(range(7)),[],7)
    assert feasible(**cyc,threshold=6)[0]
    assert not feasible(**cyc,threshold=7)[0]
    # Explicit modular-only critical cover previously used in cap13.
    mod11=cyclic_pattern([0,1,4,5],[0,1,2,3,6,7,8,9,10],
                         [0,1,2,3],[1,2,3,4,5,6,9],11)
    assert feasible(**mod11)[0]
    # Basic determinant bounds and Hall inequality, including saturation
    # alternative for all scalar values in a wide finite regression range.
    from math import comb
    assert [comb(4*s-4,2*s-2) for s in range(1,6)]==[1,6,70,924,12870]
    for h in range(2,50):
        for a in range(3,100):
            assert (2*h+2)*(a-1)>=(h+2)*a+h-2
    print("PASS exact HNF order, localized-collapse, torsion/free and incidence regressions; no full fixed-s pattern enumeration")

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--self-test",action="store_true")
    parser.add_argument("--pattern")
    args=parser.parse_args()
    if args.self_test:
        self_test()
    elif args.pattern:
        with open(args.pattern,encoding="utf-8") as f:
            spec=json.load(f)
        ok,report=feasible(**spec)
        print(json.dumps({"feasible":ok,**report},indent=2))
    else:
        parser.error("specify --self-test or --pattern FILE")

if __name__=="__main__":
    main()
