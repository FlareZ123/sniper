#!/usr/bin/env python3
"""Exact regression for the first unbalanced signed slices, d=2k+2.
No floating point or external solver; finite regression is not the infinite proof.
"""
from itertools import combinations, product
from math import comb

def rectangle_regression():
    types=0
    for k in range(2,65):
        q=k+2; d=k+q
        P=comb(d-1,k-1); Q=comb(d-1,k)
        den=P*Q
        for a in range(k+1):
            for b in range(q+1):
                if a+b==0: continue
                cap=comb(d-a-b,k-a)
                num=cap*(a*Q+b*P)
                assert (d-1)*num <= d*den, (k,a,b,"heavy cap")
                if a>=2:
                    assert (d-1)*num <= (d-a)*den, (k,a,b,"deficit")
                    if k>=3:
                        assert (d-1)*num < (d-a)*den
                if k>=4 and a+b>=3:
                    assert num<den, (k,a,b,"wide")
                if num>den and a==0:
                    assert b==2 and (d-1)*num==d*den
                if num>den and a==1:
                    assert b==1 or (k<=3 and b==2)
                if k>=3 and a==1 and (d-1)*num==d*den:
                    assert b==1
                types+=1
    return types

def exact_six_equality():
    # The proof's equality reduction permits f full-row pairs,
    # t triple-positive vertices, s pure-negative pairs among the f pairs.
    # By symmetry fix their labels and test every two-exclusion set A_i.
    # Each row must partition its four true negative literals exactly.
    V=set(range(6)); rows=list(combinations(range(6),2))
    examined=0; strata=0
    for f in range(4):
        for t in range(7-2*f):
            s=5-f-t
            if not 0<=s<=f: continue
            strata+=1
            mate={i:i^1 for i in range(2*f)}
            triples=list(range(2*f,2*f+t))
            choices=[list(combinations(sorted(V-{i}),2)) for i in triples]
            for selection in product(*choices):
                examined+=1
                A={i:set(X) for i,X in zip(triples,selection)}
                ok=True
                for i,j in rows:
                    if i in mate and mate[i]==j: # full row
                        continue
                    pieces=[]
                    for x,y in ((i,j),(j,i)):
                        if x in mate:
                            pieces.append({mate[x]})
                        elif x in A:
                            pieces.append(V-{x}-A[x] if y in A[x] else A[x])
                    for u in range(s):
                        pair={2*u,2*u+1}
                        if not pair.intersection({i,j}): pieces.append(pair)
                    target=V-{i,j}
                    covered=set()
                    for S in pieces:
                        if not S<=target or S&covered:
                            ok=False; break
                        covered|=S
                    if not ok or covered!=target:
                        ok=False; break
                assert not ok, (f,t,s,A)
    return strata,examined

if __name__=="__main__":
    types=rectangle_regression()
    strata,patterns=exact_six_equality()
    print(f"PASS rectangle_types={types} six_equality_strata={strata} six_patterns={patterns}")
