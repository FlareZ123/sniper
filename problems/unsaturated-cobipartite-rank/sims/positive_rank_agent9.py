#!/usr/bin/env python3
"""Exact diagnostic for the Agent9 positive rank-two theorem; no proof premise."""
from itertools import combinations, combinations_with_replacement
from fractions import Fraction as F

RAYS = ((1,0),(2,0),(0,1),(0,2),(1,1),(1,2),(2,1),(2,2))

def pair(x,y,Q):
    a,b,c = Q
    return a*x[0]*y[0]+b*(x[0]*y[1]+x[1]*y[0])+c*x[1]*y[1]

def gram_ok(rows,Q):
    return all(pair(x,y,Q)>0 for x,y in combinations(rows,2))

def pure_count(rows,i):
    return sum(x[i]>0 and x[1-i]==0 for x in rows)

def matching(C):
    return any(C[i][j]>0 and C[k][l]>0 and C[i][l]==C[k][j]==0 or
               C[i][l]>0 and C[k][j]>0 and C[i][j]==C[k][l]==0
               for i,k in combinations(range(len(C)),2)
               for j,l in combinations(range(len(C[0])),2))

def stars(C):
    # Induced K_{2,1} + K_{1,2}: row degrees 1,1,2, column degrees 1,1,2,
    # and the degree-2 row and degree-2 column are not adjacent.
    for rs in combinations(range(len(C)),3):
        for cs in combinations(range(len(C[0])),3):
            B=[[int(C[i][j]>0) for j in cs] for i in rs]
            rd=list(map(sum,B)); cd=list(map(sum,zip(*B)))
            if sorted(rd)==sorted(cd)==[1,1,2] and B[rd.index(2)][cd.index(2)]==0:
                return True
    return False

def main():
    cases=psd_obstructions=sym_obstructions=0
    # U contains its two extreme unit rays. V has independent rows, hence C has rank 2.
    lefts=[((1,0),(0,1))+x for k in range(3) for x in combinations_with_replacement(RAYS,k)]
    rights=[x for k in range(2,5) for x in combinations_with_replacement(RAYS,k)
            if any(a*d!=b*c for (a,b),(c,d) in combinations(x,2))]
    for U in lefts:
        for V in rights:
            C=[[sum(a*b for a,b in zip(u,v)) for v in V] for u in U]
            u0,u1=(pure_count(U,i) for i in range(2))
            v0,v1=(pure_count(V,i) for i in range(2))
            both=v0>0 and v1>0
            bad=both and ((u0>=2 and v1>=2) or (u1>=2 and v0>=2))
            assert matching(C)==both
            assert stars(C)==bad
            cases+=1; psd_obstructions+=both; sym_obstructions+=bad
            # Explicit rational Q, with no numerical search or floating point.
            M=max(max(x) for x in U+V); eps=F(1,4*M*M+1)
            if not both:
                Q=(F(1),eps,F(1))
            elif not bad:
                a=eps if u0>=2 else (-eps if v1>=2 else F(0))
                c=eps if u1>=2 else (-eps if v0>=2 else F(0))
                Q=(a,F(1),c)
            else:
                continue
            a,b,c=Q; det=a*c-b*b
            assert det!=0 and (det>0)==(not both)
            assert gram_ok(U,Q)
            assert gram_ok(V,(c/det,-b/det,a/det))
    print(f'PASS {cases} exact rank-two cases; {psd_obstructions} PSD obstructions; {sym_obstructions} ordinary symmetric obstructions')

if __name__=='__main__': main()
