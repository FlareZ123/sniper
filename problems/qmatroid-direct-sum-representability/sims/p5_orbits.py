#!/usr/bin/env python3
"""Exact PGL(2,3) orbits of hyperplanes of degree <=5 polynomials."""
from itertools import product
q=3
n=6
p3=[3**i for i in range(15)]
def digits(x,n=6): return tuple(x//(3**i)%3 for i in range(n))
def enc(v): return sum(x*3**i for i,x in enumerate(v))
def norm(v):
    z=next((x for x in reversed(v) if x),0)
    assert z
    return tuple(x*z%3 for x in v)
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%3
    return c
def powpoly(p,n):
    a=[1]
    for i in range(n):a=mul(a,p)
    return a
G=[]
for a,b,c,d in product(range(3),repeat=4):
    if (a*d-b*c)%3==0:continue
    if next(x for x in (a,b,c,d) if x)!=1:continue
    # T(X^i)=(aX+b)^i(cX+d)^(5-i)
    cols=[mul(powpoly([b,a],i),powpoly([d,c],5-i)) for i in range(6)]
    assert all(len(x)==6 for x in cols)
    G.append(cols)
assert len(G)==24
forms={norm(v) for v in product(range(3),repeat=6) if any(v)}
assert len(forms)==364
out=[]
while forms:
    l=min(forms,key=enc)
    orb={norm(tuple(sum(x*y for x,y in zip(l,col))%3 for col in g)) for g in G}
    assert orb<=forms
    forms-=orb
    # P3 multiple by polynomial of degree <=2: all four products satisfy l.
    progression=any(all(sum(l[j+i]*s[i] for i in range(3))%3==0 for j in range(4)) for s in product(range(3),repeat=3) if any(s))
    out.append((enc(l),len(orb),progression,l))
assert sum(t[1] for t in out)==364
print('orbits',len(out),'excluded by P3',sum(t[2] for t in out))
for t in out:print(*t[:3],''.join(map(str,t[3])))
