#!/usr/bin/env python3
"""Exact finite certificates accompanying the analytic P4 reduction."""
from itertools import product,combinations
from math import comb,factorial

def psd(a,b,c,A,B,C):
    U=-A*b+B*a+C;V=-B*c+C*b;W=A*c-C*a
    if A==0:return B==C==0
    return A>0 and A*U-B*B>=0 and A*V-C*C>=0 and V*(A*U-B*B)-A*W*W-2*W*B*C-U*C*C>=0

def p4_finite():
    n=0
    for di in range(2,8):
      for dk in range(2,8):
       for dj in range(1,30):
        for t in range(1,min(di,dk)+1):
         a=di+dj+dk+2;b=di*dj+di*dk+dj*dk+di+dk-t;c=di*dj*dk-t*dj
         for mb in range(t+1):
          for ma in range(min(di,dj)+1):
           for M in range(min(ma,mb)+1):
            if ma-M>di-t or ma+mb-M>di:continue
            A=di+1+ma+mb;B=b-dj*dk+ma*(di+dk)+mb*(di+dj+1)-mb-M;C=c+ma*(di*dk-t)+mb*di*dj-mb*dj+M*(1-di)
            n+=1;assert psd(a,b,c,A,B,C),(di,dj,dk,t,ma,mb,M)
    assert n==87328
    print('P4 finite PSD tests:',n)

class Poly:
    def __init__(self,x=0):self.a=tuple(x) if isinstance(x,(tuple,list)) else (x,)
    def __add__(self,o):
        if not isinstance(o,Poly):o=Poly(o)
        n=max(len(self.a),len(o.a));return Poly([(self.a[i] if i<len(self.a) else 0)+(o.a[i] if i<len(o.a) else 0) for i in range(n)])
    __radd__=__add__
    def __neg__(self):return Poly([-x for x in self.a])
    def __sub__(self,o):return self+-o
    def __rsub__(self,o):return o+-self
    def __mul__(self,o):
        if not isinstance(o,Poly):o=Poly(o)
        a=[0]*(len(self.a)+len(o.a)-1)
        for i,x in enumerate(self.a):
            for j,y in enumerate(o.a):a[i+j]+=x*y
        return Poly(a)
    __rmul__=__mul__
    def __pow__(self,k):
        a=Poly(1)
        for _ in range(k):a=a*self
        return a
    def at(self,x):return sum(c*x**i for i,c in enumerate(self.a))
    def shift(self,k):return [sum(c*comb(i,j)*k**(i-j) for i,c in enumerate(self.a) if i>=j) for j in range(len(self.a))]

def disc(a,b,c,d):
    return (256*d**3-192*a*c*d*d-128*b*b*d*d+144*b*c*c*d-27*c**4+144*a*a*b*d*d-6*a*a*c*c*d-80*a*b*b*c*d+18*a*b*c**3+16*b**4*d-4*b**3*c*c-27*a**4*d*d+18*a**3*b*c*d-4*a**3*c**3-4*a*a*b**3*d+a*a*b*b*c*c)

def sign_cert(f):
    for k in range(21):
        assert f.at(k)>=0,(f.a,k)
        if min(f.shift(k))>=0:return k
    raise AssertionError(('unclosed sign polynomial',f.a))

def parts(s):
    if not s:yield ();return
    x,*r=s
    for p in parts(r):
        yield ((x,),)+p
        for i in range(len(p)):yield p[:i]+((x,)+p[i],)+p[i+1:]

def coeff(edges,n):
    B={}
    for mask in range(1,16):
        vs=[i for i in range(4) if mask>>i&1]
        ok=lambda block:all(tuple(sorted(e)) in edges for e in combinations(block,2))
        c=sum((-1)**(len(p)-1)*factorial(len(p)-1) for p in parts(vs) if all(ok(b) for b in p))
        t=sum(n[s] for s in range(1,16) if s&mask==mask)
        B[mask]=[c*t,int(ok(vs))]
    q=[0]*5
    for p in parts(list(range(4))):
        z=[1]
        for block in p:
            a,b=B[sum(1<<i for i in block)];w=[0]*(len(z)+1)
            for j,v in enumerate(z):w[j]+=a*v;w[j+1]+=b*v
            z=w
        for j,v in enumerate(z):q[j]+=v
    assert q[-1]==1
    return q[::-1]

def exceptional(edges,data):
    ncases=mx=0
    for T in data:
        for sub in product(*(range(v+1) for v in T)):
            n=[0]*16
            for s in range(1,8):n[s<<1]=T[s-1]-sub[s-1];n[s<<1|1]=sub[s-1]
            q0=coeff(edges,n);n[1]=1;q1=coeff(edges,n)
            a,b,c,d=[Poly((x,y-x)) for x,y in zip(q0[1:],q1[1:])]
            F=3*a*a-8*b;G=3*a**4+16*b*b-16*a*a*b+16*a*c-64*d;D=disc(a,b,c,d)
            for f in (F,G,D):mx=max(mx,sign_cert(f))
            ncases+=1
    print('Exceptional families:',ncases,'max shift',mx)

def p4_exception():
    data=[]
    for T in product(range(3),repeat=7):
        d=[sum(T[s-1] for s in range(1,8) if s>>i&1) for i in range(3)]
        if d==[1,1,2] and T[4]+T[6]==1:data.append(T)
    assert len(data)==3
    print('P4 exceptional data',data)
    exceptional({(0,1),(1,2),(2,3)},data)

if __name__=='__main__':p4_finite();p4_exception()
