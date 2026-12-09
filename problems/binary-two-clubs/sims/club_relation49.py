#!/usr/bin/env python3
"""Exact local decomposition capacities for binary quadratic relations."""
from collections import defaultdict, Counter
from itertools import combinations


def data(m):
    mons = [(i,j) for i in range(m) for j in range(i,m)]
    def prod(x,y):
        return sum((((x>>i&1)*(y>>j&1) ^ ((x>>j&1)*(y>>i&1) if i<j else 0))<<k)
                   for k,(i,j) in enumerate(mons))
    P = {prod(x,y):(x,y) for x in range(1,1<<m) for y in range(x,1<<m)}
    assert len(P) == (2**m-1)*2**(m-1)
    D = defaultdict(list)
    for u,v in combinations(P,2):
        q = u^v
        if q not in P:
            D[q].append((u,v))
    return mons,P,D


def rank(rows):
    basis={}
    for x in rows:
        while x:
            k=x.bit_length()-1
            if k in basis: x ^= basis[k]
            else: basis[k]=x; break
    return len(basis)


def polar_rank(q,mons,m):
    rows=[0]*m
    for k,(i,j) in enumerate(mons):
        if i!=j and (q>>k)&1:
            rows[i] ^= 1<<j
            rows[j] ^= 1<<i
    return rank(rows)


def independent_mod_radical(pair):
    a,b=(x>>2 for x in pair)
    return bool(a and b and a!=b)


def main():
    for m in range(1,5):
        mons,P,D=data(m)
        histogram=Counter(len(ds) for ds in D.values())
        assert all(len(ds)<= (9 if m==4 else 6) for ds in D.values())
        print(m,len(P),len(D),sorted(histogram.items()))
    mons,P,D=data(4)
    offs=[k for k,(i,j) in enumerate(mons) if i!=j]
    nonzero_A=[sum(((a>>j)&1)<<k for j,k in enumerate(offs)) for a in range(1,1<<len(offs))]
    c=Counter(); checks=0; maxima=[0,0]
    for q,ds in D.items():
        if polar_rank(q,mons,4)!=4:
            assert len(ds)<=6
            continue
        assert len(ds)==9
        c['rank4']+=1
        # All decomposition endpoints are distinct (the partner is q^u).
        endpoints=[u for d in ds for u in d]
        assert len(set(endpoints))==18
        ii=sum(independent_mod_radical(P[u]) for u in endpoints)
        assert ii<=9
        maxima[1]=max(maxima[1],ii)
        c['ii_'+str(ii)]+=1
        for a in nonzero_A:
            eligible=sum((a&u).bit_count()%2==0 and (a&v).bit_count()%2==0 for u,v in ds)
            assert eligible<=6
            maxima[0]=max(maxima[0],eligible)
            checks+=1
    assert c['rank4']==280 and maxima==[6,9]
    print(dict(c),'nonzero alternating checks',checks,'maxima',maxima)
    for r in (0,2,4,6):
        rad=(1<<(6-r))-1
        C=(rad*62+(63-rad)*30)//2
        print('rank',r,'active unordered products',C)
        if r in (0,2): assert C>18*63
        elif r==6: assert C>12*63
        else:
            II=15*3*16
            assert C+2*II>36*63
            print('rank4 independent quotient products',II)
    print('PASS')

if __name__=='__main__':main()
