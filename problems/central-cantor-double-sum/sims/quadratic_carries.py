#!/usr/bin/env python3
"""Exact canonical-word automata and certificates for all 28 quadratic Pisot parameters."""
from math import isqrt
from fractions import Fraction
D=(0,2,3,4,5,6,7,8,10)
ZERO=(0,0)

class Field:
    def __init__(self,a,c):
        self.a=a; self.c=c; self.disc=a*a+4*c
        assert self.disc>0 and isqrt(self.disc)**2!=self.disc
    def add(self,u,v): return (u[0]+v[0],u[1]+v[1])
    def neg(self,u): return (-u[0],-u[1])
    def sub(self,u,v): return self.add(u,self.neg(v))
    def mul(self,u,v):
        x,y=u; z,w=v
        return (x*z+self.c*y*w,x*w+y*z+self.a*y*w)
    def sign(self,u):
        # Sign of 2u = p + y sqrt(discriminant).
        x,y=u; p=2*x+self.a*y
        if y==0:return (p>0)-(p<0)
        if p>=0 and y>0:return 1
        if p<=0 and y<0:return -1
        k=p*p-y*y*self.disc
        assert k!=0
        return ((k>0)-(k<0))*((p>0)-(p<0))
    def conj(self,u): return (u[0]+self.a*u[1],-u[1])
    def abs(self,u):return self.neg(u) if self.sign(u)<0 else u
    def le(self,u,v):return self.sign(self.sub(v,u))>=0
    def carry_ok(self,u):
        return self.le(self.mul(self.abs(u),(-1,1)),(10,0)) and self.le(self.mul(self.abs(self.conj(u)),self.sub((1,0),self.abs((self.a,-1)))),(10,0))
    def step(self,u,d):
        x,y=u; return (self.c*y+d,x+self.a*y)

def automaton(a,c):
    f=Field(a,c)
    assert f.sign((-7,1))>0 and f.sign((9,-1))>0
    assert f.sign(f.sub((1,0),f.abs((a,-1))))>0
    Q=[frozenset()]; ids={Q[0]:0}; rows=[]
    memo={}
    def ok(t):
        if t not in memo:memo[t]=f.carry_ok(t)
        return memo[t]
    for s in Q:
        row=[]
        for d in D:
            new={f.step(t,d-e) for t in s for e in D}|{(d-e,0) for e in D if e<d}
            new=frozenset(t for t in new if ok(t))
            if ZERO in new:row.append(-1);continue
            if new not in ids:ids[new]=len(Q);Q.append(new)
            row.append(ids[new])
        rows.append(row)
        if len(Q)>50000:raise RuntimeError(('large automaton',a,c,len(Q)))
    return Q, rows

def parameters():
    for a in range(7,10):
        for c in range(-8,9):
            disc=a*a+4*c
            if disc<=0 or isqrt(disc)**2==disc:continue
            f=Field(a,c)
            if f.sign((-7,1))>0 and f.sign((9,-1))>0 and f.sign(f.sub((1,0),f.abs((a,-1))))>0:
                yield a,c

CRITICAL=[(0,3),(1,2),(0,0),(2,1),(-3,1),(1,2),(0,0),(0,0),(-2,3),(-1,2),(0,0),(2,1),(0,0),(0,0),(2,1),(0,0),(0,0),(2,1),(-3,1),(5,0),(0,0),(-1,2)]

def matvec(rows,w):
    return [sum(w[j] for j in row if j>=0) for row in rows]

def certify(a,c,rows):
    f=Field(a,c)
    if (a,c)==(7,2):
        w=CRITICAL
        assert len(w)==len(rows)
        assert all(f.sign(t)>=0 for t in w) and f.sign(w[0])>0
        for i,row in enumerate(rows):
            v=(sum(w[j][0] for j in row if j>=0),sum(w[j][1] for j in row if j>=0))
            assert v==f.mul((0,1),w[i])
        return 'critical'
    w=[1]*len(rows)
    for k in range(101):
        u=matvec(rows,w)
        if all(y>0 and f.sign((-x,y))>0 for x,y in zip(u,w)):
            return k,max(Fraction(x,y) for x,y in zip(u,w))
        w=u
    raise AssertionError(('not certified',a,c))

def brute_check(a,c,rows,nmax=5):
    f=Field(a,c);pref={(0,0)};v=[1]*len(rows)
    for n in range(nmax+1):
        assert v[0]==len(pref),(a,c,n,v[0],len(pref))
        if n==nmax:break
        pref={f.step(t,d) for t in pref for d in D}
        v=matvec(rows,v)

if __name__=='__main__':
    expected={(7,c) for c in range(1,8)}|{(8,c) for c in range(-6,0)}|{(8,c) for c in range(1,9)}|{(9,c) for c in range(-7,0)}
    assert set(parameters())==expected
    for a,c in parameters():
        q,m=automaton(a,c)
        brute_check(a,c,m)
        cert=certify(a,c,m)
        if cert=='critical': print(a,c,len(q),'CRITICAL exact eigenvector PASS',flush=True)
        else: print(a,c,len(q),f'k={cert[0]}, upper={float(cert[1]):.12f}, PASS',flush=True)
