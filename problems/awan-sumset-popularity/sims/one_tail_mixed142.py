#!/usr/bin/env python3
"""Exact frozen-chart diagnostics for A142's one-tail irreducibility theorem."""
from collections import Counter
from fractions import Fraction
from math import comb
from random import Random

rng = Random(1421215)
P0, Q0 = (1, 0), (0, 1)
FULL = (1, 1, 1)

def add(*xs):
    return tuple(map(sum, zip(*xs)))

def neg(x):
    return tuple(-a for a in x)

def scale(x, a):
    return tuple(a*b for b in x)

def dot(x, y):
    return sum(a*b for a,b in zip(x,y))

def L(x, i):
    return (0,)*(2*i) + x + (0,)*(4-2*i)

def forms(word, masks, e2):
    p,q = P0,Q0
    f = [(1,L(add(p,neg(q)),2)),(1,L(p,0)),(1,L(q,1)),
         (-1,add(L(q,1),L(p,2)))]
    if e2:
        f.append((-1,add(L(p,0),neg(L(q,2)))))
    for s,(d,jD,jR) in zip(word,masks):
        r=add(p,q)
        D=add(L(p,0),L(q,1))
        if s=="a":
            R=L(r,0)
            JD=add(D,L(q,2))
            JR=add(R,neg(L(q,2)))
            p=r
        else:
            assert s=="b"
            R=L(r,1)
            JD=add(D,neg(L(p,2)))
            JR=add(R,L(p,2))
            q=r
        f.append((1,R))
        if d: f.append((1,D))
        if jD: f.append((-1,JD))
        if jR: f.append((-1,JR))
    return f,(p,q)

def perp(q):
    return (-q[1],q[0])

def const_line(f,v):
    c=Counter()
    for e,l in f:
        x=dot(l,v)
        if x: c[x]+=e
    assert not any(c.values()), c

def grad(f,v,n):
    return tuple(sum(e*dot(l,v)**(n-1)*l[j] for e,l in f)
                 for j in range(6))

def hess(f,v,n,idx):
    return [[sum(e*dot(l,v)**(n-2)*l[i]*l[j] for e,l in f)
             for j in idx] for i in idx]

def rank(A):
    A=[list(map(Fraction,row)) for row in A]
    r=0
    for j in range(len(A[0])):
        pivot=next((i for i in range(r,len(A)) if A[i][j]),None)
        if pivot is None: continue
        A[r],A[pivot]=A[pivot],A[r]
        t=A[r][j]
        A[r]=[x/t for x in A[r]]
        for i in range(r+1,len(A)):
            t=A[i][j]
            if t: A[i]=[x-t*y for x,y in zip(A[i],A[r])]
        r+=1
        if r==len(A): break
    return r

def random_mask():
    return tuple(rng.randrange(2) for _ in range(3))

def compose(g,a,b):
    # g(a+b*t), ascending coefficients; completely exact.
    return [sum(g[j]*comb(j,i)*a**(j-i)*b**i
                for j in range(i,len(g))) for i in range(len(g))]

def poly(f,g,z,v):
    out=[0]*len(g)
    for e,l in f:
        for i,x in enumerate(compose(g,dot(l,z),dot(l,v))):
            out[i]+=e*x
    return out

cases=[0]*5
for it in range(1000):
    # Arbitrary complete switched prefix ending b, with an earlier a.
    prefix="a"+"".join(rng.choice("ab") for _ in range(rng.randrange(12)))+"b"
    tail="a"*rng.randrange(13)
    masks=[FULL]*len(prefix)+[random_mask() for _ in tail]
    _,(P,Q)=forms(prefix,[FULL]*len(prefix),1)
    f,_=forms(prefix+tail,masks,rng.randrange(2))
    b=perp(Q)
    v=(0,0,*b,0,0)
    const_line(f,v)
    for n in (3,4,5,6,7,8,11,12):
        assert grad(f,v,n)==(0,)*6
        H=hess(f,v,n,(0,1,4,5))
        assert H[0][:2]==[0,0] and H[1][:2]==[0,0]
        M=[row[:2] for row in H[2:]]
        assert M[0][1]!=M[1][0]
        C=[row[2:] for row in H[2:]]
        assert C[0][0]<0 and C[0][0]*C[1][1]>C[0][1]*C[1][0]
        assert rank(H)>=3
        cases[0]+=1

for it in range(1000):
    # Pure-b complete prefix, arbitrary a tail; arbitrary complex
    # polynomial G is represented here by random integer coefficients.
    r=rng.randrange(1,13)
    s=rng.randrange(13)
    f,_=forms("b"*r+"a"*s,[FULL]*r+[random_mask() for _ in range(s)],rng.randrange(2))
    A,B,C,Z,E=[rng.randrange(-7,8) for _ in range(5)]
    v=(0,0,1,-r,0,0)
    for n in (3,4,5,6,9,12):
        g=[rng.randrange(-5,6) for _ in range(n)]+[rng.choice((-3,-1,1,2))]
        z=(A,B-r*A,0,C,Z,E-r*Z)
        out=poly(f,g,z,v)
        expected=n*(n-1)*g[-1]*Z*(A-Z)*sum((-i)**(n-2) for i in range(1,r+1))
        assert out[n-2]==expected and out[n-1:]==[0,0]
        for Z0 in (0,A):
            z0=(A,B-r*A,0,C,Z0,E-r*Z0)
            assert not any(poly(f,g,z0,v)[1:])
        cases[1]+=1

for it in range(1000):
    s=rng.randrange(13)
    f,_=forms("a"*s,[random_mask() for _ in range(s)],rng.randrange(2))
    A,B,C,D,E=[rng.randrange(-7,8) for _ in range(5)]
    v=(0,0,0,0,1,0)
    for n in (3,4,5,6,9,12):
        g=[rng.randrange(-5,6) for _ in range(n)]+[rng.choice((-3,-1,1,2))]
        z=(A,B,D,C,0,E)
        out=poly(f,g,z,v)
        assert out[n]==0 and out[n-1]==-n*g[-1]*(E+C)
        assert not any(poly(f,g,(A,B,D,C,0,-C),v)[1:])
        cases[2]+=1

for it in range(1000):
    prefix="".join(rng.choice("ab") for _ in range(rng.randrange(12)))
    tail="a"*rng.randrange(1,13)
    _,(P,Q)=forms(prefix,[FULL]*len(prefix),1)
    final_p=add(P,scale(Q,len(tail)))
    r=add(final_p,Q)
    for variant in (0,1):
        if variant==0:
            masks=[FULL]*len(prefix)+[random_mask() for _ in tail]
            masks.append((rng.randrange(2),rng.randrange(2),1))
            b=perp(Q)
            expected_p=final_p
            weight=dot(r,b)
        else:
            masks=[FULL]*len(prefix)+[(0,0,rng.randrange(2)) for _ in tail]+[(0,0,0)]
            b=perp(r)
            expected_p=P
            weight=dot(Q,b)
        f,_=forms(prefix+tail+"b",masks,rng.randrange(2))
        v=(0,0,*b,0,0)
        const_line(f,v)
        assert weight
        for n in (3,4,5,6,7,8,11,12):
            assert grad(f,v,n)==(0,0,0,0,*scale(expected_p,-weight**(n-1)))
            cases[3+variant]+=1

assert cases==[8000,6000,6000,8000,8000]
print("ONE_TAIL_MIXED_142_PASS cases="+str(sum(cases))+" by_case="+",".join(map(str,cases)))
