#!/usr/bin/env python3
"""Independent exact replay of the displayed binary rank-five twisted core."""
d=5;q=1<<d;poly=37
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&q:a^=poly
    return c
def inv(a):
    return next(b for b in range(1,q) if mul(a,b)==1)
def tr(a):
    z=0
    for _ in range(d):z^=a;a=mul(a,a)
    assert z in (0,1)
    return z
def ev(c,x):
    z=0
    for j in range(len(c)):
        if x>>j&1:z^=c[j]
    return z
pi=[1,2,4,14,23]
delta=[9,3,7,19,15]
T=[[8,0,0,0,0],[0,0,0,0,16],[0,0,0,22,1],[0,0,26,16,8],[0,4,16,31,12]]
def F(a,w):return ev([ev(row,w) for row in T],a)
assert all(mul(a,inv(a))==1 for a in range(1,q))
assert len({ev(pi,x) for x in range(q)})==q
assert len({ev(delta,x) for x in range(q)})==q
assert all(tr(mul(inv(t),ev(delta,inv(ev(pi,t)))))==0 for t in range(1,q))
assert all(tr(mul(inv(t),F(t,inv(ev(pi,t)))))==1 for t in range(1,q))
X=[x for x in range(q) if tr(x)==0];Z=list(range(0,q,2))
assert len(X)==len(Z)==16
psi=lambda z:z^tr(z)
assert set(map(psi,Z))==set(X)
spaces=[]
for e in (0,1):
    spaces.append({(0,z,y,e*psi(z)) for z in Z for y in range(q)})
for a in range(q):
    for e in (0,1):
        spaces.append({(w,mul(ev(pi,a),w)&~1,F(a,w)^mul(a,x)^(ev(delta,w) if e else 0),x) for w in range(q) for x in X})
assert all(len(S)==512 for S in spaces)
for i in range(len(spaces)):
    for j in range(i):
        expected=32 if i==1 and j==0 else 16 if i//2==j//2 else 1
        assert len(spaces[i]&spaces[j])==expected,(i,j)
print('PASS 31 field equations of each kind; 66 endpoint spaces; 2145 pair checks; high intersection 5, low intersections 4')
