#!/usr/bin/env python3
"""Exact rank-four binary check of the aligned low-fibre complement lemma."""
from collections import Counter
from itertools import product

def rank(cols):
    piv = {}
    for v in cols:
        while v:
            p = v.bit_length()-1
            if p in piv:
                v ^= piv[p]
            else:
                piv[p] = v
                break
    return len(piv)

def value(cols,x):
    out=0
    for i,c in enumerate(cols):
        if x>>i&1: out ^= c
    return out

def beta(x,y):
    return ((x & (((y & 5)<<1)|((y & 10)>>1))).bit_count() & 1)

def main():
    d=4; A=1<<d; H=A//2
    I=tuple(1<<j for j in range(d)); zero=(0,)*d
    near0=set(); near1=set(); hist=Counter(); admitted=set()
    for R in product(range(A),repeat=d):
        vals=[value(R,x) for x in range(A)]
        if any((beta(x,vals[x])==0)!=(vals[x] in (0,x)) for x in range(1,A)):
            continue
        S=tuple(a^b for a,b in zip(R,I)); r0=rank(R); r1=rank(S)
        admitted.add(R); hist[r0,r1]+=1
        assert min(r0,r1)<=2 and max(r0,r1)==d
        if r0==1: near0.add(R)
        if r1==1: near1.add(R)
    expected={tuple(u*beta(1<<j,u) for j in range(d)) for u in range(1,A)}
    assert near0==expected and near1=={tuple(a^b for a,b in zip(R,I)) for R in expected}
    complement={zero,I}|near0|near1
    assert len(complement)==2*A
    for x in range(1,A):
        c=Counter(value(R,x) for R in complement)
        assert all(c[y]==(H if y in (0,x) else 2 if beta(x,y) else 0) for y in range(A))
    def pack(R):return sum(c<<(d*j) for j,c in enumerate(R))
    assert rank(map(pack,near0))==d*(d+1)//2
    assert sum(hist.values())==len(admitted)
    print('all matrices:',A**d,'admitted:',len(admitted),'rank-pair histogram:',sorted(hist.items()))
    print('forced complement:',len(complement),'rank-one span:',rank(map(pack,near0)),'PASS')
if __name__=='__main__':main()
