#!/usr/bin/env python3
"""Exhaustive small-field certificate for prescribed-sign boost width.
Only prime fields 3 and 5 are exceptional in the universal proof.
Coordinates (x,t,r,s), determinant x^2+D*t^2-r^2-D*s^2.
"""
from itertools import product

I = (1, 0, 0, 0)

def normalize(q, a):
    a = tuple(x % q for x in a)
    u = pow(next(x for x in a if x), -1, q)
    return tuple(x*u % q for x in a)

def det(q, d, a):
    x,t,r,s = a
    return (x*x+d*t*t-r*r-d*s*s) % q

def sign(q, n):
    return 0 if n % q == 0 else (1 if pow(n % q, (q-1)//2, q)==1 else -1)

def mul(q, d, a, b):
    x,t,r,s = a; y,u,v,w = b
    return normalize(q,(x*y-d*t*u+r*v+d*s*w,
                        x*u+t*y+r*w-s*v,
                        x*v+r*y+d*(t*w-s*u),
                        x*w+s*y-t*v+r*u))

def setup(q,d):
    rays={normalize(q,a) for a in product(range(q),repeat=4) if det(q,d,a)}
    assert len(rays)==q*(q*q-1)
    G={e:{a for a in rays if sign(q,det(q,d,a))==e} for e in (-1,1)}
    B={e:{(1,0,r,s) for r,s in product(range(q),repeat=2)
          if sign(q,det(q,d,(1,0,r,s)))==e} for e in (-1,1)}
    def prod(A,B): return {mul(q,d,a,b) for a in A for b in B}
    def word(es):
        P={I}
        for e in es:P=prod(P,B[e])
        return P
    def missing(es):
        return G[(-1)**es.count(-1)]-word(es)
    return G,B,prod,word,missing

def q3():
    G,B,prod,word,missing=setup(3,1)
    assert B[1]=={I}
    assert len(B[-1])==4
    assert missing([-1,-1])=={(0,1,0,0)}
    assert not missing([-1,-1,-1]) and not missing([-1]*4)
    G,B,prod,word,missing=setup(3,2)
    assert B[-1]=={(1,0,0,1),(1,0,0,2)}
    f=(0,0,0,1)
    assert word([-1,-1])=={I,f} and word([-1]*3)==B[-1]
    assert prod(B[-1],B[1])==prod(B[1],B[-1])
    assert len(B[1])==5
    assert missing([1,1])=={f}
    assert not missing([1,1,1])
    assert missing([1,-1])=={(0,0,1,0),(0,1,0,0)}
    assert missing([1,-1,-1])=={(0,1,1,0),(0,1,2,0)}
    assert not missing([1,1,-1]) and not missing([1,1,-1,-1])
    print('F3 both observer classes: exact all-sign-word classification PASS')

def q5():
    for d in (1,2):
        G,B,prod,word,missing=setup(5,d)
        for es in product((-1,1),repeat=3):
            expected=set()
            if d==1 and es==(-1,-1,-1):
                expected={(0,1,r,s) for r,s in product(range(5),repeat=2) if (r*r+s*s)%5==3}
            if d==2 and es==(1,1,1):
                expected={(0,1,r,s) for r,s in product(range(5),repeat=2) if (r*r+2*s*s)%5==1}|{(1,2,0,0),(1,3,0,0)}
            assert missing(list(es))==expected
        for es in product((-1,1),repeat=4): assert not missing(list(es))
        print('F5 observer D=',d,': all 8 triples and 16 quadruples PASS')

if __name__=='__main__':q3();q5()
