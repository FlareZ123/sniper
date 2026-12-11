# Verify the outstanding concurrent types and compress row moments to six
# affine-orbit representatives. This is a separate exact certificate check.
from math import comb
from collections import Counter
P=17
inv=lambda a:pow(a%P,-1,P)
def canon(E,z):
    a=(z[1]-z[0])*inv(E[1]-E[0])%P;b=(z[0]-a*E[0])%P
    d=[(s-a*x-b)%P for x,s in zip(E,z)]
    assert any(d)
    u=inv(next(x for x in d if x));v=[-1]*P
    for x,s in zip(E,d):v[x]=u*s%P
    return tuple(v)
f=open('allow.txt');N=int(f.readline());profiles={}
for _ in range(N):
    A,M=map(int,f.readline().split());d={}
    for i in range(M):
        *roots,n=map(int,f.readline().split());d[tuple(roots)]=[tuple(map(int,f.readline().split())) for _ in range(n)]
    profiles[A]=d
ct=Counter()
for l in open('mom1.txt'):
    if not l.strip():continue
    A,*l=map(int,l.split());lines=l[:6];p=l[6:12];dim=l[-1]
    if dim==1:continue
    t=(-(lines[1]%17)*inv(lines[1]//17))%17
    E=[x for x in range(17) if not(A>>x&1) and x!=t]
    h=canon(E,[inv(x-t) for x in E]);ps=profiles[A][(t,)*5]
    assert all(ps[i]==h for i in p), (A,lines,p,dim)
    ct[dim]+=1
assert ct=={4:26411,5:14406},ct
print('concurrent higher-nullity survivors are all pure hyperbola:',dict(ct))
rows=[tuple(map(int,l.split())) for l in open('failmom.txt')]
def trans(m,a,b):return tuple(sum(comb(j,k)*a**k*b**(j-k)*m[k] for k in range(j+1))%17 for j in range(11))
can={min(trans(m,a,b) for a in range(1,17) for b in range(17)) for m in set(rows)}
expected={(6,0,1,0,13,0,3,0,1,0,15),(6,0,1,0,13,0,6,0,3,0,0),
 (6,0,1,0,13,0,10,0,0,0,14),(6,0,3,0,15,0,10,0,7,0,6),
 (6,0,3,0,15,0,12,0,11,0,1),(6,0,3,0,15,0,16,0,2,0,8)}
assert len(rows)==360 and len(set(rows))==129 and can==expected
print('row vectors',len(rows),'distinct',len(set(rows)),'affine orbits',len(can))
for m in sorted(can):print(*m)
