#!/usr/bin/env python3
"""Exact sparse integer convolution for the two-axis Frobenius gadget.
Run with Python 3; no dependencies. Finite tests, not the general proof."""
from collections import defaultdict

def mul(a, b, caps):
    out = defaultdict(int)
    for x, u in a.items():
        for y, v in b.items():
            z = tuple(i+j for i,j in zip(x,y))
            if all(i<c for i,c in zip(z,caps)):
                out[z] += u*v
    return {e:c for e,c in out.items() if c}

def power(f, q, caps):
    a = {(0,)*len(caps):1}
    for _ in range(q):
        a = mul(a,f,caps)
    return a

def gadget(p,h):
    q = p**h
    a = q*(q-1)+1
    b = a-1
    caps = (q*a,q*a)
    g = {(b-q,b+q):1, (b,b):p,
         (b+(q-1)*q,b-(q-1)*q):-(p**(q-h))}
    assert all(min(e)>=0 for e in g)
    assert power(g,q,caps)=={}
    root = {(a*(q-1),a*(q-1)):1}
    assert mul(root,g,caps)=={(q*a-1,q*a-1):p}
    return q,a,g

def multi(p,h,E,ell,u,c=0):
    q,a,g = gadget(p,h)
    B = (E+q-1)//q
    assert 2*u<=ell and 0<=c<q and u+c*B<E
    # In disjoint blocks first multiply q-1 root factors in every variable.
    # Their product with each selected g is a single surviving monomial.
    caps = (q*a,)*ell
    x = {(a*(q-1),)*ell:p**(c*B)}
    for j in range(u):
        expanded = {}
        for (r,s),v in g.items():
            e = [0]*ell
            e[2*j],e[2*j+1] = r,s
            expanded[tuple(e)] = v
        x = mul(x,expanded,caps)
    target = (q*a-1,)*(2*u)+(a*(q-1),)*(ell-2*u)
    assert x=={target:p**(u+c*B)}
    assert next(iter(x.values()))%(p**E)
    return ell*(q-1)+u+c

if __name__ == "__main__":
    params = [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2),
              (11,1),(2,4),(5,2),(3,3),(2,5),(2,6)]
    for p,h in params:
        q,a,_=gadget(p,h)
        print(f"PASS integral gadget q={q}, a={a}")
    for p,h,E,ell,u,c in [(2,1,3,4,2,0),(2,1,4,6,3,0),
                          (2,2,5,8,4,0),(2,3,9,16,8,0),
                          (3,1,4,6,3,0),(2,1,7,4,2,1)]:
        n=multi(p,h,E,ell,u,c)
        print(f"PASS multi p={p}, q={p**h}, E={E}, ell={ell}: {n} factors")
