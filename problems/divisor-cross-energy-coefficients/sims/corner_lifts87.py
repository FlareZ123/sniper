#!/usr/bin/env python3
"""Exact rational continuous-torus certificates for residual degrees (7,4) and (9,4).
No external dependencies. All arithmetic uses Fraction and integer binomials.
"""
from fractions import Fraction as Q
from math import comb
from collections import defaultdict

def add(*ps):
    r=defaultdict(Q)
    for p in ps:
        for k,c in p.items():r[k]+=c
    return {k:c for k,c in r.items() if c}

def mul(p,q):
    r=defaultdict(Q)
    for i,a in p.items():
        for j,b in q.items():r[i+j]+=a*b
    return {k:c for k,c in r.items() if c}

def scale(p,c):return {i:c*a for i,a in p.items() if c*a}

def power(p,n):
    q={0:Q(1)}
    for _ in range(n):q=mul(q,p)
    return q

def star(p):return {-i:a for i,a in p.items()}

def cheb(n):
    a,b={0:Q(1)},{1:Q(1)}
    for _ in range(n):a,b=b,add(mul({1:Q(2)},b),scale(a,-1))
    return a

def to_cheb(p):
    assert p==star(p)
    return add(*(scale(cheb(abs(i)),c) for i,c in p.items()))

def bernstein(p,a,b):
    n=max(p)
    q=[sum(p.get(j,Q(0))*comb(j,i)*a**(j-i)*(b-a)**i for j in range(i,n+1)) for i in range(n+1)]
    return [sum(q[i]*Q(comb(k,i),comb(n,i)) for i in range(k+1)) for k in range(n+1)]

def make_D(A,B,L):
    AA=mul(A,star(A));BB=mul(B,star(B))
    Z=mul({-L:Q(1)},mul(power(B,4),power(star(A),2)))
    D=add(scale(power(add(BB,scale(AA,-4)),3),2),scale(mul(AA,power(BB,2)),27),scale(add(Z,star(Z)),Q(27,2)))
    return to_cheb(D)

def check(A,B,L,maxdepth=16):
    p=make_D(A,B,L)
    todo=[(Q(-1),Q(1),0)];leaves=[]
    while todo:
        a,b,d=todo.pop()
        m=max(bernstein(p,a,b))
        if m<0:
            leaves.append((a,b,m,d));continue
        assert d<maxdepth,(a,b,m)
        mid=(a+b)/2
        todo.extend([(mid,b,d+1),(a,mid,d+1)])
    leaves.sort()
    assert leaves[0][0]==-1 and leaves[-1][1]==1
    assert all(x[1]==y[0] for x,y in zip(leaves,leaves[1:]))
    print('degree',max(p),'leaves',len(leaves),'max depth',max(x[3] for x in leaves))
    print('max Bernstein coefficient',max(x[2] for x in leaves))
    for a,b,m,d in leaves:print(str(a),str(b),str(m))
    return p,leaves

if __name__=='__main__':
    A={0:Q(1),1:Q(1,3),2:Q(2,15)}
    B={0:Q(11,40),2:Q(119,100)}
    assert A[1]+A[2]<1
    p,leaves=check(A,B,7)
    assert max(p)==11 and len(leaves)==7
    assert max(x[2] for x in leaves)==Q(-50072565872425734538513429,26450951229407232000000000000)
    A={0:Q(1),1:Q(37,100),2:Q(7,10),3:Q(33,100)}
    B={0:Q(13,100),1:Q(24,25),2:Q(3,40),3:Q(123,100)}
    a,b,c=A[1],A[2],A[3]
    C,D=(a-c*b)/(1-c*c),(b-c*a)/(1-c*c)
    assert 0<c<1 and 0<D<1 and 0<C<1+D
    assert C==Q(1390,8911) and D==Q(5779,8911)
    p,leaves=check(A,B,9)
    assert max(p)==15 and len(leaves)==7
    assert max(x[2] for x in leaves)==Q(-13669062471,32000000000000)
    print('Both continuous certificates PASS')
