#!/usr/bin/env python3
"""Exact finite checks of Lucas congruence, laminar counts, order exclusion."""
from math import comb
from random import Random

def prime(p):
    return p>=2 and all(p%d for d in range(2,int(p**.5)+1))

def cuts(par):
    n=len(par); a=[1]*n
    for v in range(n-1,0,-1): a[par[v]]+=a[v]
    return a[1:]

def check_tree(par,p,a,exact=False):
    q=p**a; k=q-1; n=len(par); h=n%q
    sizes=cuts(par)
    for r in range(1,q):
        c=sum(x%q==r for x in sizes)
        assert c*r<=2*n
    if exact:
        v=(n-1)*comb(n,k)-sum(comb(x,k)+comb(n-x,k) for x in sizes)
        c=sum(x%q==q-1 for x in sizes)+sum((n-x)%q==q-1 for x in sizes)
        assert v%p==((n-1)*int(h==q-1)-c)%p
    if 3*h>=q and 3*h<=2*q and h<q-1:
        c=sum(x%q==q-1 for x in sizes)+sum((n-x)%q==q-1 for x in sizes)
        assert c*q<=10*n
        if n*100<=q*p: assert (-c)%p not in range(1,p//2+1)

def order_gate(p):
    q=p; k=q-1; h=q//2; b=q//10; L=p.bit_length()
    cap=q*p//(100*L)
    n=cap-(cap-h)%q
    assert n>=k and n-b>=k
    G=(n-1)*comb(n-1,k-1)
    U=(n-b-1)*comb(n-b,k)
    assert U<G,(p,n)
    delta=n*comb(n,k-1)-G
    assert delta>=comb(n-1,k-1) and delta>=4*p
    assert (delta//p)*(p//2)*4>=delta
    assert all(3*(x%q)>=q and 3*(x%q)<=2*q for x in (n-b+1,n))
    assert n*100<=q*p
    return n

def main():
    rng=Random(127151215)
    lucas=trees=orders=0
    for p,a in ((3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(7,2),(11,1),(13,1)):
        q=p**a; k=q-1
        for x in range(4*q+1):
            assert comb(x,k)%p==int(x%q==q-1),(p,a,x)
            lucas+=1
        for _ in range(100):
            n=rng.randrange(2,180)
            par=[-1]+[rng.randrange(v) for v in range(1,n)]
            check_tree(par,p,a,True); trees+=1
        for n in (q,2*q,q+q//2,4*q+q//2):
            for par in ([-1]+[0]*(n-1),[-1]+list(range(n-1))):
                check_tree(par,p,a,True); trees+=1
    for p in (10007,12007,20011,30011):
        assert prime(p)
        n=order_gate(p); orders+=1
        # The two extremal trees need only the special-class checks:
        # avoid an unnecessary scan over all p residue classes.
        for sizes in ([1]*(n-1),range(1,n)):
            h=n%p
            c=sum(x%p==p-1 for x in sizes)+sum((n-x)%p==p-1 for x in sizes)
            assert c*p<=10*n and c*10<=p
            assert (-c)%p not in range(1,p//2+1)
    print(f"PASS: {lucas} Lucas values, {trees} rooted-tree checks, {orders} exact order boundaries")
    assert lucas>0 and trees>900 and orders==4

if __name__=="__main__":
    main()
