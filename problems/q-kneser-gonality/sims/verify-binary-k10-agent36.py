#!/usr/bin/env python3
"""Independent exact certificate for the binary ten-space domination plateau.

Use F_2[z]/(1+z+...+z^10), not the discovery field basis.
The generator is evaluation at the eleven roots z^i, and coefficient of X.
The proof only requires nonsingularity of every 6-column minor and every
three-colour matrix with all class sizes <=5.
"""
from itertools import combinations

K = 1 << 10
MOD = (1 << 11) - 1

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&K: a ^= MOD
    return z

def power(a,n):
    v=1
    while n:
        if n&1: v=mul(v,a)
        n >>= 1
        a=mul(a,a)
    return v

def main():
    # ord_11(2)=10 proves irreducibility of Phi_11 over F_2.
    assert pow(2,10,11)==1 and all(pow(2,d,11)!=1 for d in (1,2,5))
    assert power(2,11)==1 and 2!=1
    inv=[0]+[power(a,K-2) for a in range(1,K)]
    assert all(mul(a,inv[a])==1 for a in range(1,K))
    table=[tuple(mul(a,b) for b in range(K)) for a in range(K)]
    # A row below denotes one generator column, transposed.
    G=[tuple(power(2,i*j) for j in range(6)) for i in range(11)]
    G.append((0,1,0,0,0,0))
    def nonsingular(rows):
        a=[list(r) for r in rows]
        d=len(a)
        for j in range(d):
            v=next((i for i in range(j,d) if a[i][j]),None)
            if v is None: return False
            a[v],a[j]=a[j],a[v]
            pivot=a[j]
            u=inv[pivot[j]]
            for i in range(j+1,d):
                if a[i][j]:
                    T=table[table[a[i][j]][u]]
                    for h in range(j+1,d): a[i][h] ^= T[pivot[h]]
        return True
    minors=0
    for I in combinations(range(12),6):
        assert nonsingular([G[i] for i in I]),I
        minors+=1
    # Distinct projective colours 0, infinity, 1: force the first appearances
    # in that order. This independently enumerates every unordered partition.
    z=(0,)*6
    rows=[(g+z,z+g,g+g) for g in G]
    counts=[0,0,0]
    c=[]; tests=0
    def visit(seen):
        nonlocal tests
        i=len(c)
        if i==12:
            assert seen==3
            assert nonsingular([rows[j][c[j]] for j in range(12)]),tuple(c)
            tests+=1
            return
        for x in range(min(3,seen+1)):
            if counts[x]==5: continue
            c.append(x); counts[x]+=1
            visit(max(seen,x+1))
            counts[x]-=1; c.pop()
    visit(0)
    assert minors==924 and tests==41811
    print(f"binary k=10; Phi_11 field; minors={minors}; partitions={tests}; PASS")
if __name__=='__main__': main()
