#!/usr/bin/env python3
"""Exact rank-nine paired core with one genuine isolate. Agent 24."""
q=32
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1; a<<=1
        if a&q:a^=37
    return c
M=[[mul(a,b) for b in range(q)] for a in range(q)]
I=[0]+[M[a].index(1) for a in range(1,q)]
T=[]
for a in range(q):
    z=0;x=a
    for _ in range(5):z^=x;x=M[x][x]
    assert z in (0,1);T.append(z)
def ev(c,x):
    z=0
    for j,v in enumerate(c):
        if x>>j&1:z^=v
    return z
def unpack(x):return [(x>>(5*j))&31 for j in range(5)]
def psi(z):return (z<<1)^T[z<<1]
def P(z):x=psi(z);return M[x][x]
pi=[1,31,10,12,2]
assert len({ev(pi,a) for a in range(32)})==32
def J(a,w):return M[ev(pi,a)][w]>>1
raw='24938027:5056733,2776958:17660457,1539300:17660457,10708817:17660457,1778485:5056733,9399378:17660457,16141862:5056733,7047210:17660457,25296622:5056733,4438594:17660457,1703366:5056733,1650568:5056733,1317483:5056733,13806933:17660457,28110281:5056733,5176759:17660457,25782398:5056733,16524331:5056733,13014558:5056733,2987398:5056733,6439338:17660457,3385967:17660457,8174660:17660457,1407770:5056733,14410750:5056733,1514617:17660457,3557247:5056733,21275447:5056733,28309358:5056733,25997552:5056733,16081347:5056733,13524676:5056733'
data=[tuple(map(int,x.split(':'))) for x in raw.split(',')]
F=[];R=[];D=[]
for a,(r,delta) in enumerate(data):
    rc=unpack(r);dc=unpack(delta);R.append(rc);D.append(dc)
    F.append([rc[j]^M[a][P(J(a,1<<j))] for j in range(5)])
    assert len({ev(dc,w) for w in range(32)})==32
    assert len({ev(rc,w) for w in range(32)})==32
    assert len({ev(rc,w)^ev(dc,w) for w in range(32)})==32
for a in range(32):
    for b in range(a+1,32):
        t=a^b;w=I[ev(pi,t)]
        assert T[M[I[t]][ev(R[a],w)^ev(R[b],w)]]==1
        assert T[M[I[t]][ev(D[a],w)]]==T[M[I[t]][ev(D[b],w)]]==0
assert len({P(z) for z in range(16)})==len({P(z)^psi(z) for z in range(16)})==16
def point(w,z,y,x):return w|(z<<5)|(y<<9)|((x>>1)<<14)
spaces=[];names=[]
for a in range(32):
    for e in range(2):
        names.append((a,e))
        spaces.append({point(w,J(a,w),ev(F[a],w)^M[a][psi(x)]^(ev(D[a],w) if e else 0),psi(x)) for w in range(32) for x in range(16)}-{0})
for e in range(2):
    names.append(('high',e))
    spaces.append({point(0,z,y,psi(z) if e else 0) for z in range(16) for y in range(32)}-{0})
names.append(('isolate',0))
spaces.append({point(w,z,0,P(z)) for w in range(32) for z in range(16)}-{0})
assert all(len(s)==511 for s in spaces)
meets={(names[i],names[j]):len(spaces[i]&spaces[j]) for i in range(len(spaces)) for j in range(i+1,len(spaces)) if spaces[i]&spaces[j]}
expected={((a,0),(a,1)):15 for a in range(32)}
expected[(('high',0),('high',1))]=31
assert meets==expected
duplicate=set().union(*(spaces[2*a]&spaces[2*a+1] for a in range(33)))
assert len(duplicate)==511
assert duplicate=={point(0,0,y,psi(x)) for y in range(32) for x in range(16)}-{0}
assert not (spaces[-1]&duplicate)
print('PASS: all 2211 pair intersections checked; 33 paired edges, 1 isolated nine-space; duplicate locus exactly D.')
