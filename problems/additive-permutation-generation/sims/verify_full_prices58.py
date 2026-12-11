#!/usr/bin/env python3
"""Exact verifier for signed piecewise-linear full-matching orbit prices.

Usage: python verify_full_prices58.py [full_prices58.bin.gz]
Only Python standard library is needed; run with assertions enabled.
"""
from itertools import permutations, combinations, product
from functools import lru_cache
from pathlib import Path
from bisect import bisect_right
from math import lcm
import gzip, struct, hashlib, sys
Q=10**6
NUM,DEN=2343,2000

@lru_cache(None)
def templates(rep):
    base=(1,1,-2) if rep else (1,2,-3)
    orb=sorted({tuple(s*x for x in t) for t in permutations(base) for s in (-1,1)})
    out=[]
    for mask in range(1,1<<len(orb)):
        S=[v for i,v in enumerate(orb) if mask>>i&1]
        if any(len({v[g] for v in S})!=len(S) for g in range(3)):continue
        es=[]
        for (i,(x,y,z)),(j,(X,Y,Z)) in combinations(enumerate(S),2):
            if (x==-Z or y==-Z) and (X==-z or Y==-z):es.append((i,j))
        # Every disconnected subset decomposes additively into its
        # connected components, including singleton zero-score rows.
        reach={0}
        while True:
            new=reach|{i for i,j in es if j in reach}|{j for i,j in es if i in reach}
            if new==reach:break
            reach=new
        if len(reach)!=len(S):continue
        score=sum(x==y for x,y,z in S)+len(es)
        out.append(([(2*g+int(x>0),abs(x)) for v in S for g,x in enumerate(v)],score))
    return out

def read_certificate(path):
    data=gzip.decompress(Path(path).read_bytes());i=0;rows=[]
    def varint():
        nonlocal i
        z=0;shift=0
        while True:
            b=data[i];i+=1;z|=(b&127)<<shift
            if b<128:break
            shift+=7;assert shift<64
        return z//2 if z%2==0 else -(z//2)-1
    while i<len(data):
        kind,K,A,AA,B,BB,m=struct.unpack_from('<B6H',data,i);i+=13
        assert kind in (0,1) and 0<=A<AA<=K and 0<=B<BB<=K and m>=2
        knots=[];z=0
        for _ in range(m):z+=varint();knots.append(z)
        assert knots[0]==0 and knots[-1]==2*K and all(a<b for a,b in zip(knots,knots[1:]))
        w=[]
        for g in range(6):
            z=0
            for _ in range(m):z+=varint();w.append(z)
        assert all(abs(z)<=10*Q+1 for z in w)
        rows.append((kind,K,A,AA,B,BB,knots,w))
    assert i==len(data)
    return rows

def limits(kind,K,A,AA,B,BB):
    if kind==0:return (2*K-A,AA,BB,2*K-B,K+AA-B,K-A+BB)
    return (K+AA,K-A,K+BB,K-B,K-A-B,min(2*K,K+AA+BB))

def cap4(kind,K,a,b):
    if kind==0:return (8*K-a,a,b,8*K-b,4*K+a-b,4*K-a+b)
    return (4*K+a,4*K-a,4*K+b,4*K-b,4*K-a-b,4*K+a+b)

@lru_cache(None)
def vertices(rep,lim,knots):
    # Coordinates are doubled. For distinct d,e, intersections of
    # d=k, e=k, d+e=k, and d=e are all enumerated. Bounds are included.
    if rep:
        m=min(2*lim[1],lim[2]);return tuple(sorted({0,m}|{2*k for k in knots if 2*k<=m}|{k for k in knots if k<=m}))
    D={0,lim[1]}|{k for k in knots if k<=lim[1]}
    E={0,lim[2]}|{k for k in knots if k<=lim[2]}
    S={0,lim[3]}|{k for k in knots if k<=lim[3]}
    out={(2*d,2*e) for d,e in product(D,E)}
    out|={(2*d,2*(s-d)) for d,s in product(D,S)}
    out|={(2*(s-e),2*e) for e,s in product(E,S)}
    out|={(k,k) for k in {2*d for d in D}|{2*e for e in E}|S}
    return tuple(sorted((d,e) for d,e in out if 0<=d<=e and d<=2*lim[1] and e<=2*lim[2] and d+e<=2*lim[3]))

def check_region(row):
    kind,K,A,AA,B,BB,knots,w=row;m=len(knots)
    gaps=[b-a for a,b in zip(knots,knots[1:])];L=lcm(*gaps)
    caps=limits(kind,K,A,AA,B,BB);assert all(0<=c<=2*K for c in caps)
    # Price at magnitude x/2 (grid units), in units 1/(2LQ).
    vals=[]
    # Integrated price to x/4, in units 1/(32LQ).
    integrals=[]
    for g in range(6):
        p=w[g*m:(g+1)*m]
        pref=[0]
        for j,h in enumerate(gaps):pref.append(pref[-1]+16*L*h*(p[j]+p[j+1]))
        v=[];it=[]
        j=0
        for x in range(4*K+1):
            while j+1<m-1 and x>2*knots[j+1]:j+=1
            h=gaps[j];d=x-2*knots[j]
            v.append(((2*h-d)*p[j]+d*p[j+1])*(L//h))
        j=0
        for x in range(8*K+1):
            while j+1<m-1 and x>4*knots[j+1]:j+=1
            h=gaps[j];d=x-4*knots[j]
            it.append(pref[j]+8*L*d*p[j]+(L//h)*d*d*(p[j+1]-p[j]))
        vals.append(v);integrals.append(it)
    n=0;mins=None
    for rep in (False,True):
        for coords,score in templates(rep):
            lim=[2*K]*4
            for g,d in coords:lim[d]=min(lim[d],caps[g])
            if any(lim[d]==0 for g,d in coords):continue
            for vertex in vertices(rep,tuple(lim),tuple(knots)):
                if rep:bs=(0,vertex,2*vertex)
                else:d,e=vertex;bs=(0,d,e,d+e)
                value=sum(vals[g][bs[d]] for g,d in coords)-score*2*L*Q
                assert value>=0,(row[:6],rep,coords,vertex,value)
                n+=1;mins=value if mins is None else min(mins,value)
    # Full parameter triangles; vertices are represented in quarter units.
    # The same-sign region is the single anti-diagonal half-square at a+b=K.
    def triangles():
        for a in range(A,AA):
            for b in range(B,BB):
                if kind==0:
                    ts=[((a,b),(a+1,b),(a+1,b+1)),((a,b),(a,b+1),(a+1,b+1))]
                    for vs in ts:
                        if all(x>=y for x,y in vs):yield tuple((4*x,4*y) for x,y in vs)
                else:
                    assert A>=BB # no a=b line intersects the interior
                    ts=[((a,b),(a+1,b),(a,b+1)),((a+1,b+1),(a+1,b),(a,b+1))]
                    for vs in ts:
                        if all(x+y<=K for x,y in vs):yield tuple((4*x,4*y) for x,y in vs)
    @lru_cache(None)
    def F(v):
        a,b=v;t4=(8*K+a+b if kind==0 else 16*K-a-b)
        cap=cap4(kind,K,a,b);assert all(0<=c<=8*K for c in cap)
        return DEN*(8*L*Q*t4-sum(integrals[g][c] for g,c in enumerate(cap)))-NUM*K*32*L*Q
    margins=[];tcount=0
    for ts in triangles():
        for v in ts:margins.append(F(v))
        for v,u in combinations(ts,2):
            mid=((v[0]+u[0])//2,(v[1]+u[1])//2)
            margins.append(4*F(mid)-F(v)-F(u))
        tcount+=1
    assert margins and min(margins)>=0,(row[:6],min(margins) if margins else None)
    tv=sum(abs(w[g*m+j+1]-w[g*m+j]) for g in range(6) for j in range(m-1))
    assert tv<=200*Q
    return n,tcount,tv,min(margins),mins

def verify(path):
    rows=read_certificate(path)
    opp=[r for r in rows if r[0]==0];same=[r for r in rows if r[0]==1]
    assert len(same)==1 and same[0][:6]==(1,20,19,20,0,1)
    K0=lcm(*(r[1] for r in opp))
    rect=[(A*(K0//K),AA*(K0//K),B*(K0//K),BB*(K0//K)) for _,K,A,AA,B,BB,_,_ in opp]
    xs=sorted({0,K0}|{x for a,aa,b,bb in rect for x in (a,aa)})
    ys=sorted({0,K0}|{y for a,aa,b,bb in rect for y in (b,bb)})
    for a,aa in zip(xs,xs[1:]):
        for b,bb in zip(ys,ys[1:]):
            if aa<=b or 20*(a+b)>=21*K0:continue
            assert any(A<=a and aa<=AA and B<=b and bb<=BB for A,AA,B,BB in rect),(a,aa,b,bb)
    stats=[check_region(r) for r in rows]
    print('PASS',len(rows),'regions',sum(s[0] for s in stats),'exact template vertices',sum(s[1] for s in stats),'parameter triangles','max variation numerator',max(s[2] for s in stats),'min integral Bernstein margin',min(s[3] for s in stats))
    print('sha256',hashlib.sha256(Path(path).read_bytes()).hexdigest())
if __name__=='__main__':verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('full_prices58.bin.gz'))
