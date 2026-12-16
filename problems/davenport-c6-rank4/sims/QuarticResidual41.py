#!/usr/bin/env python3
"""Exact postprocessing; run on the two QuarticTransport41 output files."""
from collections import Counter
from itertools import combinations, permutations, product
import json,sys

def read(path):
    F=[]
    for l in open(path):
        if l.startswith('T '):
            v=l.split();t=list(map(int,v[1].strip(',').split(',')))
            F.append((t,v[3],{}))
        else:
            h,p=l.strip().split(':')
            F[-1][2][int(h)]=[tuple(map(int,a.split(','))) for a in p.strip(';').split(';')]
    return F

def check_cubic_orbits():
    # Coefficients in order x^3,x^2*y,x*y^2,y^3; exact GL2 x scalar action.
    forms=((0,0,1,0),(0,1,0,1),(0,1,0,2),(1,0,1,1))
    def poly(a,b,n):
        r=[1]
        for _ in range(n):
            v=[0]*(len(r)+1)
            for i,c in enumerate(r):v[i]=(v[i]+a*c)%5;v[i+1]=(v[i+1]+b*c)%5
            r=v
        return r
    orbits=[]
    for f in forms:
        orb=set()
        for a,b,c,d in product(range(5),repeat=4):
            if (a*d-b*c)%5==0:continue
            v=[0]*4
            for i,k in enumerate(f):
                for j,u in enumerate(poly(a,b,3-i)):
                    for l,w in enumerate(poly(c,d,i)):v[j+l]=(v[j+l]+k*u*w)%5
            for z in range(1,5):orb.add(tuple(z*k%5 for k in v))
        orbits.append(orb)
    rank1={tuple(z*k%5 for k in poly(a,b,3)) for a,b in product(range(5),repeat=2) if a or b for z in range(1,5)}
    assert [len(o) for o in orbits]==[120,80,240,160]
    assert len(rank1)==24 and len(set.union(rank1,*orbits))==624
    print('cubic orbit sizes:',[len(o) for o in orbits])

def check_rank2(path):
    F=read(path);assert len(F)==448
    hist=Counter()
    for t,f,ps in F:
        assert f=='010100000' and t[0]==1
        nx=ny=0
        for h,pp in ps.items():
            assert len(pp)==1
            u,v=pp[0];x=(u%5+v%5)%5;y=(u//5+v//5)%5
            assert not x or not y
            nx+=bool(x);ny+=bool(y)
        if not ny:hist['no-y']+=1;continue
        if not nx:hist['only-marked-x']+=1;continue
        assert ny==1
        Z=[i for i in range(12) if t[i]//5==0]
        good=any((i//4==j//4==k//4 or ((i+4)^(j+4)^(k+4))==0)
                 for i,j,k in combinations(Z,3))
        assert good
        hist['affine-capacity']+=1
    assert hist=={'no-y':128,'only-marked-x':192,'affine-capacity':128}
    print('rank-two exclusions:',dict(hist))

C=[]
for m in range(0,4096,2):
    a=0
    for j in range(1,12):
        if m>>j&1:a^=j+4
    if not a:C.append(m)
assert len(C)==128

def neg(a):return (-a%5)%5+5*((-(a//5))%5)

def check_rank1(path):
    F=read(path);assert len(F)==11856
    N=Counter();out=set()
    for t,f,ps in F:
        assert f=='100040000' and t[0]==1
        for h,pp in ps.items():
            for u,v in pp:
                assert u==v and u%5==t[h]%5
                assert (u==t[h]==0) or (u%5==1 and u//5)
        nz=[h for h,pp in ps.items() if pp[0][0]]
        z=[h for h,pp in ps.items() if not pp[0][0]]
        if len(nz)<4:continue
        assert len(nz)==4
        N['base']+=1
        for ms in product(range(1,4),repeat=4):
            if sum(ms)!=10:continue
            for us in product(*(tuple(u for u,v in ps[h]) for h in nz)):
                if sum(m*(u//5)**2 for m,u in zip(ms,us))%5:continue
                d=Counter()
                for m,u in zip(ms,us):d[u//5*pow(u%5,-1,5)%5]+=m
                if max(d.values())>7:continue
                N['alloc']+=1
                for zh in z:
                    m=[0]*12;u=t[:];m[0]=2;m[zh]=1
                    for h,k,v in zip(nz,ms,us):m[h]=k;u[h]=v
                    for c in C:
                        x=y=0
                        for i in range(12):
                            sign=1 if not c>>i&1 else -1
                            x+=sign*(t[i]%5+2*m[i]*(u[i]%5))
                            y+=sign*(t[i]//5+2*m[i]*(u[i]//5))
                        if x%5 or y%5:continue
                        tt=tuple(neg(a) if c>>i&1 else a for i,a in enumerate(t))
                        uu=tuple(neg(a) if c>>i&1 else a for i,a in enumerate(u))
                        out.add((tt,tuple(m),uu));N['total']+=1
    assert N=={'base':1512,'alloc':1296,'total':24768} and len(out)==24768
    print('rank-one filters:',dict(N),'unique',len(out))
    P=[]
    for p in permutations([1,2,3]):
        f=(0,)+p
        for s in range(2):
            for shift in range(4):
                q=[]
                for i in range(12):
                    row=i//4;b=f[i%4]
                    if row>0:b^=shift
                    if s and row>0:row=3-row
                    q.append(4*row+b)
                assert q[0]==0
                P.append(q)
    assert len({tuple(p) for p in P})==48
    R=set()
    for t,m,u in out:
        assert all(t[i]==u[i] or m[i]==0 for i in range(12))
        best=None
        for p in P:
            for r in range(1,5):
                y=tuple((t[i]%5+5*((t[i]//5*r)%5),m[i]) for i in p)
                if best is None or y<best:best=y
        R.add(best)
    assert len(R)==129
    print('rank-one normalized projected multiplicity cases:',len(R))
    return sorted(R)

if __name__=='__main__':
    check_cubic_orbits();check_rank2(sys.argv[1]);R=check_rank1(sys.argv[2])
    with open(sys.argv[3],'w') as f:json.dump(R,f)
