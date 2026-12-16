"""Exact multi-cut arithmetic and literal AG(2,3) construction."""
from fractions import Fraction as F
from math import ceil
from itertools import product,combinations

def bound(v,k,t,lam=1):
    r=ceil(F(lam*(v-1),k-1)); d=r*(k-1)-lam*(v-1); n=r-lam
    assert 0<=d<n and t>=2
    assert max(F(1,t),F(d,n))*(d+k-1)<n+1
    return ceil(F(v*((r+1)*t-r),(k+1)*t-k))

def affine3(k):
    a,s=divmod(k,3); P=list(product(range(3),repeat=2)); w={p:a for p in P}
    if s==0:
        for p in P[:2]:w[p]-=1
    elif s==1:w[P[0]]+=1
    else:
        for p in product(range(2),repeat=2):w[p]+=1
    V=[(p,i) for p in P for i in range(w[p])]
    lines=[{(x,(m*x+b)%3) for x in range(3)} for m,b in P]
    lines += [{(b,y) for y in range(3)} for b in range(3)]
    blocks=[]
    for l in lines:
        B={i for i,(p,c) in enumerate(V) if p in l}
        assert len(B)<=k
        B.update([i for i in range(len(V)) if i not in B][:k-len(B)])
        blocks.append(B)
    assert len(V)==3*k-2 and len(blocks)==12
    assert all(len(B)==k for B in blocks)
    assert len({p for B in blocks for p in combinations(sorted(B),2)})==len(V)*(len(V)-1)//2
    return blocks

if __name__=='__main__':
    for v,k,t,expected in [(34,12,4,12),(41,11,3,19),(65,12,3,37),
        (65,14,3,28),(84,15,3,39),(90,19,4,29),(97,17,3,40),(77,20,5,20)]:
        assert bound(v,k,t)==expected
        print(v,k,expected)
    for k in range(12,101):
        t=ceil(F(k,3))
        assert (k-19)*t+2*k+6>0
        assert bound(3*k-2,k,t)==12
        affine3(k)
    for q,expected in [(2,6),(3,12),(4,22),(5,32),(7,60),(8,76),(9,95)]:
        bad=[k for k in range(q+1,2*q*q+q-1)
             if (k-2*q*q-q+2)*max(2,ceil(F(k,q)))+(q-1)*(k+q)<=0]
        assert max(bad,default=q)+1==expected
    print('PASS 89 literal constructions')
