"""Exact coefficient tests for critical square-root expansions (fixed q)."""
from itertools import combinations, product
from math import comb
from random import Random
from bounded_hub18 import forced_vec, add

def forest_R(k, c, K):
    z=[0]*(K+1)
    for ell in range(c+1):
        z[k+ell]=(-1)**ell*comb(c,ell)*2**c
    return z

def exact_expansion(S, i, y):
    q=len(S); K=2*q; ids=[j for j in range(q) if j!=i]
    t=len(S[i]); s=list(map(len,S)); P=[comb(x,2) for x in s]
    c=[[len(A&B) for B in S] for A in S]
    B=[0]*(K+1); H=[0]*(K+1); E=[0]*(K+1); total=[0]*(K+1)
    checked=0
    for k in range(q):
        W=forest_R(k,k,K)
        V=forest_R(k,k-1,K) if k else W
        gamma=[a-b for a,b in zip(W,V)]
        for I in combinations(ids,k):
            prod=lambda T: __import__('math').prod(P[j] for j in T)
            n=0
            for j in I:
                n+=(s[j]-1)*(c[i][j]+(t-2)*int(y in S[j]))*prod(l for l in I if l!=j)
            for j,l in combinations(I,2):
                n+=(t-1)*c[j][l]*(s[j]-1)*(s[l]-1)*prod(v for v in I if v not in (j,l))
            add(B,W,(t-1)*prod(I)); add(H,gamma,n)
            actual_n=0
            for z in S[i]-{y}:
                for pairs in product(*(list(combinations(sorted(S[j]),2)) for j in I)):
                    r=sum((y in e)+(z in e) for e in pairs)+sum(len(set(e)&set(f)) for e,f in combinations(pairs,2))
                    actual_n+=r
                    A=forced_vec(y,z,pairs,K); add(total,A)
                    if r<=1:
                        assert A==(W if not r else V),(S,i,y,z,pairs,r,A,W,V)
                    else:
                        add(E,A);add(E,W,-1);add(E,gamma,r)
                    checked+=1
            assert actual_n==n,(S,i,y,I,actual_n,n)
    assert total==[b-h+e for b,h,e in zip(B,H,E)]
    return checked

def tests():
    rng=Random(180041)
    checked=0
    for q in range(2,5):
        for _ in range(60):
            S=[set(rng.sample(range(9),rng.randrange(2,6))) for _ in range(q)]
            i=rng.randrange(q);y=min(S[i]);checked+=exact_expansion(S,i,y)
    transfers=0
    for s in range(4,20):
        for u in range(2,s-1):
            D=s-u-1
            assert comb(s,2)+comb(u,2)-comb(s-1,2)-comb(u+1,2)==D
            assert 2*(comb(s,2)*comb(u,2)-comb(s-1,2)*comb(u+1,2))==-D*(s-1)*u
            for v in range(25):
                assert min(s-1,v)+min(u+1,v)>=min(s,v)+min(u,v)
                transfers+=1
    print('signed forest tuple comparisons:',checked,'; random anchors: 180; transfer checks:',transfers)

if __name__=='__main__': tests()
