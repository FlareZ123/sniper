#!/usr/bin/env python3
"""Rank-nine exact dyadic profile at the prescribed denominator 2^10."""
from pathlib import Path
from collections import Counter
from binary_odd_rank9_agent30 import (Q, L, A, T_BASIS, T, X_SQ, D_SQ,
                                      mul, lin, trace, quotient, profile)


def stabilizer(row):
    code,c2,c4,c8,*_ = row
    gc = [(code >> (5*i)) & (Q-1) for i in range(A)]
    cc = (0,c2,c4,c8)
    def G(b):
        return sum(trace(mul(g,b)) << i for i,g in enumerate(gc))
    # Normalized slope one: a stabilizing shear must have s=t.
    return {t for t in range(Q) if all(
        G(mul(t,x)) == quotient(mul(t,cc[i]) ^ mul(mul(t,t),x))
        for i,x in enumerate(T_BASIS))}


def main():
    data = Path(__file__).with_suffix('.txt').read_text().splitlines()
    den = int(data[0]); assert den == 64
    rows = [tuple(map(int,line.split())) for line in data[1:] if line.strip()]
    assert all(len(row)==9 and row[-1]>0 for row in rows)
    assert sum(row[-1] for row in rows)==6*den
    tally=[[0]*L for _ in range(L)]
    for row in rows:
        H=stabilizer(row[:8]); assert len(H)==4 and 0 in H
        assert all(t^u in H for t in H for u in H)
        n=profile(row[:8]); w=row[-1]
        for _ in range(5):
            for i in range(1,L):
                for z in range(1,L): tally[i][z]+=w*n[i][z]
            new=[[0]*L for _ in range(L)]
            for i in range(1,L):
                for z in range(1,L): new[X_SQ[i]][D_SQ[z]]=n[i][z]
            n=new
        assert n==profile(row[:8])
    assert all(tally[i][z]==2*Q*den for i in range(1,L) for z in range(1,L))
    # Frobenius and slope-scaling normalize the full shear group, so
    # each orbit occurrence has multiplicity four. Integer splitting
    # between unit-mass slope classes keeps every numerator integral.
    slope=2; room=den; assigned=Counter(); parts=0
    for row in rows:
        for _ in range(5):
            w=row[-1]
            while w:
                assert slope<Q
                a=min(w,room); w-=a; room-=a; assigned[slope]+=a; parts+=1
                if not room: slope+=1; room=den
    assert slope==Q and assigned=={s:den for s in range(2,Q)}
    assert 2*Q*den//4==1024
    print(f'PASS: {len(rows)} five-seed rows, 225 exact nonzero defect bins, '
          f'{parts} slope parts, all stabilizers order 4; denominator divides 1024')


if __name__=='__main__':
    main()
