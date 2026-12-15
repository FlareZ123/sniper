#!/usr/bin/env python3
"""Finite diagnostics, not proofs of the analytic/compactness theorems."""
from itertools import product, combinations
from fractions import Fraction as F
from math import prod, sqrt, exp
import cmath
import random


def arctan_replay():
    rng=random.Random(1405081); count=0
    for n in range(2,8):
        for trial in range(12):
            raw=[rng.randint(1,10) for _ in range(n)]; p=[a/sum(raw) for a in raw]
            m=min(n, 2/max(p)); t=[m*a for a in p]
            s=[[0]*n for _ in range(n)]
            for i,j in combinations(range(n),2): s[i][j]=rng.choice((-1,1)); s[j][i]=-s[i][j]
            tau=[rng.choice((-1,1)) for _ in range(n)]
            sets=[tuple(i for i in range(n) if mask>>i&1) for mask in range(1<<n)]
            q=[v/(sqrt(1+v*v)+v) for v in t]; M=prod(v+sqrt(1+v*v) for v in t)
            for th in (-.25,-.11,0.,.17,.25):
                phase=cmath.exp(1j*th); z=m*phase
                a=[cmath.atan(v*phase) for v in t]
                A=[cmath.sqrt(1+v*v*phase*phase)/sqrt(1+v*v) for v in t]
                direct=0j; tilted=0j; independent=0j; rows=[]
                for S in sets:
                    weight=prod(z*p[i] for i in S)
                    signs=[prod(s[i][j] for j in S if i!=j) for i in S]
                    direct+=weight*2**(len(S)-1)*(all(v==tau[i] for v,i in zip(signs,S))+all(v==-tau[i] for v,i in zip(signs,S)))
                    pr=prod(q[i] if i in S else 1-q[i] for i in range(n))
                    Z=[prod(s[i][j] for j in S) for i in range(n)]
                    omega=prod(phase if i in S else A[i] for i in range(n))
                    W=sum(a[i]*tau[i]*Z[i] for i in range(n))
                    tilted+=pr*omega*cmath.cos(W)
                    independent+=pr*omega*prod(cmath.cos(a[i]) for i in range(n) if i not in S)
                    rows.append((pr,omega,Z))
                assert abs(direct-M*tilted)<1e-8*max(1,abs(direct))
                assert abs(prod(1+z*pi for pi in p)-M*independent)<1e-8*max(1,M)
                for _ in range(20):
                    tup=[rng.randrange(n) for _ in range(rng.choice((2,4,6)))]
                    U={i for i in tup if tup.count(i)%2}
                    cy=[prod(s[i][j] for i in tup) for j in range(n)]
                    lhs=sum(pr*omega*prod(Z[i] for i in tup) for pr,omega,Z in rows)
                    rhs=prod((1-q[j])*A[j]+q[j]*phase*cy[j] for j in range(n))
                    beta=sum(p[j]*prod(s[i][j] for i in U) for j in range(n))
                    assert abs(lhs-rhs)<1e-10
                    assert abs(rhs)<=exp(-m*(1-beta)/20+len(tup)/10)+1e-10
                    count+=1
    return count


def corner_free(A):
    n=len(A); m=len(A[0])
    return all(not(A[i][j]!=A[i][l]==A[k][j]==A[k][l]) for i,k in combinations(range(n),2) for j,l in combinations(range(m),2))


def corner_replay():
    count=0
    for bits in product((0,1),repeat=16):
        A=[bits[4*i:4*i+4] for i in range(4)]
        if not corner_free(A): continue
        for b in (0,1):
            J=[j for j in range(4) if A[-1][j]==b]
            cuts=[]
            for row in A:
                d=[row[j]^b for j in J]; k=len(d)-sum(d)
                assert d==[0]*k+[1]*(len(d)-k)
                if k<len(d): cuts.append(k)
            assert cuts==sorted(cuts)
        count+=1
    bad=((0,0,0),(0,0,1),(0,1,0)); assert corner_free(bad)
    for r in product((0,1),repeat=3):
        for c in product((0,1),repeat=3):
            B=[[bad[i][j]^r[i]^c[j] for j in range(3)] for i in range(3)]
            for direction in (1,-1):
                C=[row if direction==1 else row[::-1] for row in B]
                assert not(all(row==sorted(row) for row in C) and (list(map(sum,C))==sorted(map(sum,C)) or list(map(sum,C))==sorted(map(sum,C),reverse=True)))
    return count


# A pair order is a rational monotone polyline from (0,0) to (1,1).
# Horizontal/vertical segments deliberately include flats and jumps.
class Net:
    def __init__(self,rng,B):
        self.B=B; self.paths={}; self.q={}; self.selfq=[rng.randrange(2) for _ in range(B)]; self.const={}
        for i,j in combinations(range(B),2):
            self.q[i,j]=rng.randrange(2)
            if rng.random()<.76:
                pts=[(0,0)]; x=y=0
                while x<8 or y<8:
                    dx=rng.randint(0,min(3,8-x)); dy=rng.randint(0,min(3,8-y))
                    if not(dx or dy): continue
                    x+=dx; y+=dy; pts.append((x,y))
                self.paths[i,j]=[(F(x,8),F(y,8)) for x,y in pts]
            else:self.const[i,j]=rng.randrange(2)
    def cut(self,i,j,x):
        if i==j:return x,True
        p=self.paths.get(tuple(sorted((i,j))))
        if p is None:return None,False
        if i>j:p=[(y,x) for x,y in p]
        if any(x==a for a,b in p):return None,False
        for (a,b),(c,d) in zip(p,p[1:]):
            if a<x<c:return b+(x-a)*(d-b)/(c-a),b!=d
        raise AssertionError((i,j,x,p))
    def incoming(self,a,b):
        i,x=a; j,y=b
        if i==j:
            if x==y:raise ValueError('tie')
            return self.selfq[i]^(x>y)
        if i>j:return 1-self.incoming(b,a)
        if (i,j) in self.const:return self.const[i,j]
        t,_=self.cut(i,j,x)
        if t is None or t==y:raise ValueError('tie or breakpoint')
        return self.q[i,j]^(y<t)
    def actual_bits(self,S):
        return [sum(self.incoming(a,b) for k,b in enumerate(S) if k!=h)%2 for h,a in enumerate(S)]
    def available(self,S,eta,i,x):
        n=sum(j==i for j,y in S)
        b=(self.selfq[i]*(n-1)+sum(j==i and y<x for j,y in S))%2
        for j,y in S:
            if j==i:continue
            pair=tuple(sorted((i,j)))
            if pair in self.const:b^=(self.const[pair]^(i>j))
            else:
                t,_=self.cut(i,j,x)
                if t is None or t==y:raise ValueError('tie or breakpoint')
                b^=self.q[pair]^(y<t)
        return int(b==eta[i])
    def point_witness(self,i,x):
        for j in range(self.B):
            if j==i:continue
            y,active=self.cut(i,j,x)
            if not active:continue
            for k in range(self.B):
                if k in (i,j):continue
                z,active2=self.cut(j,k,y)
                if not active2:continue
                direct,active3=self.cut(i,k,x)
                if any(self.cut(a,b,u)[0] is None for a,u in ((i,x),(j,y),(k,z)) for b in range(self.B) if tuple(sorted((a,b))) in self.paths):continue
                if direct!=z:return (i,j,k),(x,y,z)
        return None


def order_replay():
    rng=random.Random(140123); valid=0; witnesses=0
    for _ in range(800):
        net=Net(rng,5); S=[(rng.randrange(5),F(rng.randrange(1,1009),1009)) for _ in range(rng.randrange(2,8))]
        try:bits=net.actual_bits(S)
        except ValueError:continue
        eta=[rng.randrange(2) for _ in range(5)]; known={}; ok=True
        for (i,x),b in zip(S,bits):
            if i in known and known[i]!=b:ok=False;break
            known[i]=b;eta[i]=b
        if not ok:continue
        for i,x in S:assert net.available(S,eta,i,x)==1
        valid+=1
        for i,x in S:
            witness=net.point_witness(i,x)
            if not witness:continue
            path,pts=witness; found=False
            def mapped(t):
                y,a=net.cut(path[0],path[1],t)
                if not a:raise ValueError('inactive')
                z,a=net.cut(path[1],path[2],y)
                if not a:raise ValueError('inactive')
                return (t,y,z)
            for power in range(5,45):
                h=F(1,2**power)
                if x-h<=0 or x+h>=1:continue
                try:
                    for sign in (-1,1):
                        vv=mapped(x+sign*h)
                        v=[net.available(S,eta,a,t) for a,t in zip(path,vv)]
                        for r in (0,1):
                            if v[r]==v[r+1]:continue
                            first=r if v[r] else r+1; second=r+1 if v[r] else r
                            T=[]
                            base=x+(-h if sign<0 else h/5)
                            for u,idx in enumerate((first,second,first,second),1):
                                t=base+h*F(u,10); ranks=mapped(t);T.append((path[idx],ranks[idx]))
                            if net.actual_bits(S+T)==[eta[a] for a,t in S+T]:found=True;break
                        if found:break
                except (ValueError,TypeError):continue
                if found:break
            assert found,(path,pts,S,eta,net.paths)
            witnesses+=1
    assert witnesses>20
    return valid,witnesses


if __name__=='__main__':
    print('arctan weighted-moment diagnostics:',arctan_replay())
    print('all 4x4 corner-free matrices reconstructed:',corner_replay())
    print('exact rational successful samples / point-witness augmentations:',order_replay())
