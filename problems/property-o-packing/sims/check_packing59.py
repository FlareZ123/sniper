#!/usr/bin/env python3
"""Independent audit of Barbados 2018 Problem 23.
Graph is generated from literal full-order events, not pair-reversal masks.
The search branches on the highest independent color class in a putative clique.
"""
from itertools import permutations, combinations
from math import factorial, comb
from fractions import Fraction

W3 = [(0,1,2),(1,3,0),(2,0,3),(3,2,1)]
W4 = [(0,1,2,3),(5,4,3,2),(5,3,4,1),(5,2,1,3),
      (4,2,3,1),(3,5,4,0),(3,0,5,2),(2,4,5,1),
      (1,4,5,0),(1,2,0,4),(1,0,2,5),(0,3,1,4)]

def literal_witness(n, w):
    assert len({frozenset(e) for e in w}) == len(w)
    covered=0
    for p in permutations(range(n)):
        pos={x:i for i,x in enumerate(p)}
        hits=sum(all(pos[x]<pos[y] for x,y in zip(e,e[1:])) for e in w)
        assert hits<=1
        covered+=hits
    assert covered==len(w)*factorial(n)//factorial(len(w[0]))

def literal_graph(n=8,k=4):
    es=list(permutations(range(n),k))
    index={e:i for i,e in enumerate(es)}
    count=factorial(n)
    buffers=[bytearray((count+7)//8) for _ in es]
    for i,order in enumerate(permutations(range(n))):
        q,r=divmod(i,8)
        # Each subsequence is exactly one edge consistent with this order.
        for e in combinations(order,k):
            buffers[index[e]][q] |= 1<<r
    masks=[int.from_bytes(b,"little") for b in buffers]
    assert all(x.bit_count()==count//factorial(k) for x in masks)
    supports=[frozenset(e) for e in es]
    first=index[tuple(range(k))]
    cand=[i for i in range(len(es))
          if supports[i]!=supports[first] and not (masks[i]&masks[first])]
    g=[sum(1<<j for j,y in enumerate(cand)
           if supports[x]!=supports[y] and not (masks[x]&masks[y]))
       for x in cand]
    assert len(cand)==752 and sum(x.bit_count() for x in g)==249432
    perm=sorted(range(len(cand)),key=lambda i:(-g[i].bit_count(),es[cand[i]]))
    return [sum(1<<j for j,v in enumerate(perm) if g[i]>>v&1) for i in perm]

def no_clique(g,target):
    nodes=0
    def rec(c,k):
        nonlocal nodes
        nodes+=1
        if k<=0:
            return False
        if c.bit_count()<k:
            return True
        classes=[]
        rem=c
        # Construct independent classes by repeated maximal independent sets.
        while rem:
            pool=rem
            cl=0
            while pool:
                b=pool&-pool
                i=b.bit_length()-1
                cl|=b
                rem^=b
                pool&=~(b|g[i])
            classes.append(cl)
        # Any k-clique hits at least k distinct classes. Its highest class
        # has index >= k-1 and it uses exactly one vertex there.
        for color in range(len(classes)-1,k-2,-1):
            cl=classes[color]
            c^=cl
            while cl:
                i=cl.bit_length()-1
                cl^=1<<i
                if not rec(c&g[i],k-1):
                    return False
        return True
    assert rec((1<<len(g))-1,target)
    return nodes

def delta(k):
    return sum((-1)**j*Fraction(2**j*factorial(k),factorial(j)*factorial(k+j))
               *prod(k-j+1+2*i for i in range(j)) for j in range(k+1))

def prod(it):
    v=1
    for x in it:
        v*=x
    return v

def direct_projection(k):
    total=Fraction(0)
    # Retained positions separate two independent chains into gaps.
    for t in range(k+1):
        for kept in combinations(range(k),t):
            bounds=(-1,)+kept+(k,)
            gaps=[b-a-1 for a,b in zip(bounds,bounds[1:])]
            total+=(-1)**(k-t)*Fraction(prod(comb(2*r,r) for r in gaps),
                                        factorial(2*k-t))
    return factorial(k)*total

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def polynomial_factors(cs):
    p=[1]
    for c in cs:
        p=mul(p,[c,1])
    return p

def projection_certificate():
    for k in range(2,15):
        assert direct_projection(k)==delta(k)>=Fraction(2,15)
    for k in range(15,81):
        assert delta(k)>=Fraction(2,15)
    # 15*D*S_9 - 2*D, with D=9!*prod(k+1,...,k+9).
    p=[-2*factorial(9)*x for x in polynomial_factors(range(1,10))]
    for j in range(10):
        c=15*(-2)**j*factorial(9)//factorial(j)
        factors=[1-j+2*i for i in range(j)]+list(range(j+1,10))
        for i,x in enumerate(polynomial_factors(factors)):
            p[i]+=c*x
    assert p==[179005075200,111762927360,40681854720,12386173440,
               3381194880,708301440,102574080,9596160,501120,9600]
    assert all(x>0 for x in p)

def region_certificate(k):
    n=k-1
    used=set()
    M=k-4
    q=n//3
    coeff=[1]
    gain=0
    for t in range(q):
        B=tuple(range(3*t,3*t+3))
        C=tuple(x for x in range(n) if x not in B)
        selected=0
        for rho in permutations(C):
            if any(a//3==b//3<t and a<b for a,b in zip(rho,rho[1:])):
                continue
            selected+=1
            for slot in range(M+1):
                center=rho[:slot]+B+rho[slot:]
                region=set()
                for b in B:
                    rest=tuple(x for x in center if x!=b)
                    region.update(rest[:i]+(b,)+rest[i:] for i in range(n))
                assert len(region)==3*n-4
                assert not used.intersection(region)
                used.update(region)
                gain+=1
        assert selected==sum(c*factorial(M-j) for j,c in enumerate(coeff))
        coeff=mul(coeff,[1,-3,1])
    return gain,len(used)

def main():
    literal_witness(4,W3)
    literal_witness(6,W4)
    g=literal_graph()
    print("literal n=8 k=4 graph",len(g),"vertices",sum(x.bit_count() for x in g)//2,"edges",flush=True)
    nodes=no_clique(g,12)
    print("NO 12-clique in fixed-edge graph; exact m(4)=12; nodes",nodes,flush=True)
    projection_certificate()
    print("projection direct subset counts k=2..14; exact scalar k=2..80; polynomial PASS",flush=True)
    for k in range(5,10):
        print("disjoint deletion regions",k,region_certificate(k),flush=True)
    print("independent audit PASS",flush=True)

if __name__=="__main__":
    main()
