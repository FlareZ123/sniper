#!/usr/bin/env python3
"""Integer diagnostics for the aligned-sector phase-transfer proof.
The checks are diagnostic, not hypotheses of the theorem.
"""
from itertools import combinations_with_replacement, product
from math import comb


def profile(N, A, u):
    A = tuple(sorted(A))
    p = len(A)
    if u <= 0:
        return sum(N-b for b in A)-N*u
    if u >= p:
        return sum(A)+N*(u-p)
    return sum(A[:u])+sum(N-b for b in A[u:])


def charged_insertion(N, A, b, included, u):
    c = b if included else N-b
    return profile(N,A,u)+c-profile(N,A+(b,),u+int(included))


def check():
    insertions = tails = alignments = slices = 0
    for N in range(2, 11):
        for p in range(4):
            for A in combinations_with_replacement(range(1,N),p):
                for b in range(1,N):
                    for included in (False,True):
                        for u in range(-4,p+5):
                            delta = charged_insertion(N,A,b,included,u)
                            assert delta >= 0
                            insertions += 1
                            if u >= p+2:
                                assert delta == (0 if included else 2*(N-b))
                                tails += 1
                            elif u <= -2:
                                assert delta == (2*b if included else 0)
                                tails += 1
        # All full phase vectors for widths through 5, use representative
        # constant-anchor partitions, all sector signs and radius residues.
        for w in range(2, 6):
            for k in range(2,w+1):
                groups = tuple(range(k))+tuple(j%k for j in range(w-k))
                # Anchor groups are fixed; use a deterministic sample of
                # phase vectors when the full product is large.
                for index,a in enumerate(product(range(N), repeat=w)):
                    if index % max(1,N**w//32):
                        continue
                    for signs in product((-1,1), repeat=k):
                        signed = sum(signs[g]*b for g,b in zip(groups,a))
                        for j in range(k):
                            other = signed-signs[j]*a[j]
                            for r in range(N):
                                h = ((r-other)*signs[j])%N
                                new = a[:j]+(h,)+a[j+1:]
                                A = [tuple(b for g,b in zip(groups,new) if g==i and b)
                                     for i in range(k)]
                                d = sum(sum(B) if signs[i]>0 else sum(N-b for b in B)
                                        for i,B in enumerate(A))
                                assert d%N == r
                                v = tuple(i+2 for i in range(k))
                                u = tuple(len(A[i])+v[i] if signs[i]>0 else -v[i]
                                          for i in range(k))
                                assert sum(profile(N,A[i],u[i]) for i in range(k)) == d+N*sum(v)
                                alignments += 1
    # Verify the exact fixed-depth slice combinatorics in small simplices.
    for k in range(2,6):
        for V in range(1,4):
            for S in range(k*V, k*V+8):
                def comps(n,m):
                    if m==1:
                        yield (n,);return
                    for x in range(n+1):
                        for y in comps(n-x,m-1):yield (x,)+y
                tuples = [tuple(x+V for x in v) for v in comps(S-k*V,k)]
                assert len(tuples)==comb(S-k*V+k-1,k-1)
                for v in range(V,min(2*V,S-(k-1)*V)+1):
                    assert sum(t[0]==v for t in tuples)==comb(S-v-(k-1)*V+k-2,k-2)
                    slices+=1
    print(f'PASS: {insertions} insertion inequalities, {tails} signed-tail identities, '
          f'{alignments} anchor-phase alignments, {slices} boundary slices')

if __name__ == '__main__':
    check()
