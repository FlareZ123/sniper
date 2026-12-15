#!/usr/bin/env python3
"""Exact Schur/Laurent classifier for the seven order-13 supports, no CAS.

Each spanning-tree edge is normalized to 1 by diagonal conjugation.
For each acyclic principal seven-set B, rank <= 7 iff its Schur
complement vanishes. Enumerate these path polynomials exactly. A binomial
with coefficients +/-1 gives a Laurent monomial equation. A unit
exponent pivot eliminates one variable, preserving all solutions in K*.
Apply every elimination to every Schur polynomial. No floating point,
root-finding or polynomial-ideal heuristic is used.
"""
from itertools import combinations
from collections import Counter
from sys import argv

N = 13
CODES = (
    '0000001110000000100000110000001001001001000010000001010100000000110100010000000110100000000000010001001101000010010100010010000110100100010001000011110000000000010011000',
    '0000010000011001000100001010001000000100000010001100000000101010000001001010000001000110000001000000010110000000010010110000100000110000001000000011110000000101000000010',
    '0001000010000000001000101000001100001000110000001000100000100000110001001000000000000010111000110000100100110001001000010101000010010001010000110100100100001101000000010',
    '0001000010000000001100010000001100010000110001000000100000000001110001001000000010100000101000110100001000110001010000100010100010101001001000011010000001001000000011110',
    '0011000000000000010000011000000010100010100000110000100000000100111000000001000001100011000001001001010001001100000011001010100000101010100000010000011011000000010001010',
    '0011000000000000010100001000000001010010100000011000100000000010111000000000100000000110110000110000110000100100010100100110000001100101001000010101001000000000011000100',
    '0100000001010000000001010110000000100100010001000010010000010010010000000010010000110000001100101000000000000111000000001100000110001100011000001001010100000010000001100',
)


def classify(code, char2):
    vertices = tuple(range(N))
    assert len(code) == N*N and set(code) <= {'0','1'}
    edges = [(i,j) for i in vertices for j in vertices if code[i*N+j]=='1']
    O = {i: [j for a,j in edges if a==i] for i in vertices}
    assert all(i not in O[i] for i in vertices)
    assert not any(i in O[j] for i,j in edges)
    assert not any(i in O[k] for i,j in edges for k in O[j])
    # Deterministic lexicographic spanning tree.
    parent = list(vertices)
    def find(i):
        while i != parent[i]: i = parent[i]
        return i
    tree, variables = [], []
    for i,j in edges:
        a,b = find(i),find(j)
        if a != b:
            parent[a] = b
            tree.append((i,j))
        else: variables.append((i,j))
    assert len(tree)==N-1
    idx = {e:k for k,e in enumerate(variables)}
    d = len(variables)

    def acyclic(B):
        S=set(B)
        while S:
            v=next((v for v in S if not any(w in S for w in O[v])),None)
            if v is None: return False
            S.remove(v)
        return True

    def reduce(c): return c % 2 if char2 else c
    def schur(B,x,y):
        terms=Counter({0:1} if x==y else {})
        def dfs(v,n,mask):
            for w in O[v]:
                k=idx.get((v,w))
                m=mask if k is None else mask | (1 << k)
                if w==y: terms[m] += (-1)**n
                elif w in B: dfs(w,n+1,m)
        dfs(x,0,0)
        return tuple(sorted((m,reduce(c)) for m,c in terms.items() if reduce(c)))

    # Keep one origin for each distinct equation; all Schur polynomials
    # are retained, so the final reduced equations are sufficient as well.
    eqs0={}; polys={}; count=0
    for BB in combinations(vertices,7):
        if not acyclic(BB): continue
        count += 1
        B=set(BB); C=[v for v in vertices if v not in B]
        for x in C:
            for y in C:
                terms=schur(B,x,y)
                if not terms: continue
                if len(terms)==1 and abs(terms[0][1])==1:
                    return ('unit',BB,x,y)
                if len(terms)==2 and all(abs(c)==1 for _,c in terms):
                    (a,p),(b,q)=terms
                    e=tuple((a>>k&1)-(b>>k&1) for k in range(d))
                    sg=0 if char2 else int(p==q)
                    eqs0[e,sg]=(BB,x,y)
                polys[terms]=(BB,x,y)
    assert count>0
    eqs=[(list(e),s) for e,s in eqs0]
    alive=set(range(d)); definitions=[]
    while True:
        # Sparsest unit pivot, with deterministic tie breaking.
        found=None
        for i,(e,s) in enumerate(eqs):
            for j in sorted(alive):
                if abs(e[j])==1:
                    key=(sum(x!=0 for x in e),i,j)
                    if found is None or key<found: found=key
        if found is None: break
        _,i,j=found
        e,s=eqs.pop(i); f=e[j]; e=[x*f for x in e]
        assert e[j]==1
        definitions.append((j,e,s)); alive.remove(j)
        new=[]
        for u,t in eqs:
            a=u[j]; v=[x-a*y for x,y in zip(u,e)]; t ^= s*(a%2)
            assert not v[j]
            if any(v): new.append((v,t))
            elif t:
                assert not char2
                return ('characteristic-two',)
        eqs=new
    assert not eqs, 'non-unit Laurent relations require further analysis'
    free=sorted(alive)
    def transform(m,c):
        v=[m>>k&1 for k in range(d)]
        for j,e,s in definitions:
            a=v[j]; v=[x-a*y for x,y in zip(v,e)]; c*=(-1)**(s*(a%2))
        return tuple(v[k] for k in free), reduce(c)
    result=set()
    for terms in polys:
        R=Counter()
        for m,c in terms:
            v,s=transform(m,c); R[v]+=s
        R={v:reduce(c) for v,c in R.items() if reduce(c)}
        if not R: continue
        minima=tuple(min(v[k] for v in R) for k in range(len(free)))
        R=tuple(sorted((tuple(a-b for a,b in zip(v,minima)),s) for v,s in R.items()))
        if R[0][1]<0: R=tuple((v,-s) for v,s in R)
        result.add(R)
    return ('normal',tuple(variables[k] for k in free),tuple(sorted(result)))


def polynomial(terms): return tuple(sorted(terms))


def main():
    if len(argv)>1:
        with open(argv[1]) as f:
            computed=tuple(sorted({l.split()[1] for l in f if l.startswith('TYPE ')}))
        assert computed==CODES, 'support census differs from literal order-13 classification'
    one = ('unit',)
    char = ('characteristic-two',)
    def normal(free,*polys): return ('normal',free,tuple(sorted(polys)))
    expected_odd=(
        normal((),polynomial([((),4)]),polynomial([((),8)])),
        one,
        char,
        char,
        normal(((11,0),(11,10)),
               polynomial([((0,0),1),((0,1),-2),((0,2),1),((1,1),1)]),
               polynomial([((0,0),1),((0,1),-3),((0,2),3),((0,3),-1),((1,1),1),((1,2),-1)])),
        normal(((11,7),),polynomial([((0,),1),((1,),2),((2,),1)]),
               polynomial([((0,),1),((1,),3),((2,),3),((3,),1)])),
        one,
    )
    expected_two=(
        normal(()),
        one,
        normal(((12,11),)),
        normal(((11,0),(11,10),(12,0)),polynomial([((0,0,0),1),((0,0,1),1),((1,0,0),1)])),
        normal(((11,0),(11,10)),
               polynomial([((0,0),1),((0,2),1),((1,1),1)]),
               polynomial([((0,0),1),((0,1),1),((0,2),1),((0,3),1),((1,1),1),((1,2),1)])),
        normal(((11,7),),polynomial([((0,),1),((2,),1)]),
               polynomial([((0,),1),((1,),1),((2,),1),((3,),1)])),
        one,
    )
    for char2,expected in [(False,expected_odd),(True,expected_two)]:
        for i,code in enumerate(CODES):
            got=classify(code,char2)
            print('char2',char2,'type',i,'->',got)
            want=expected[i]
            assert (got[:1] if want==one else got)==want, (i,char2,got,want)
    print('PASS: all seven order-13 support and weighted normal-form cases')

if __name__=='__main__': main()
